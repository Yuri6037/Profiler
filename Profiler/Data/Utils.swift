// Copyright 2023 Yuri6037
//
// Permission is hereby granted, free of charge, to any person obtaining a 
// copy
// of this software and associated documentation files (the "Software"),
// to deal in the Software without restriction, including without limitation
// the rights to use, copy, modify, merge, publish, distribute, sublicense,
// and/or sell copies of the Software, and to permit persons to whom the
// Software is furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in
// all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL 
// THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
// FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER 
// DEALINGS
// IN THE SOFTWARE.

import Foundation
import CoreData
import BPXEdit

struct ObjectTracker {
    var objects: [NSManagedObject: UInt] = [:];
    var curId: UInt = 0;

    mutating func insert(_ obj: NSManagedObject) -> UInt {
        let id = curId;
        curId += 1;
        objects[obj] = id;
        return id;
    }

    func getId(_ obj: NSManagedObject) -> UInt? {
        objects[obj]
    }

    func contains(_ obj: NSManagedObject) -> Bool {
        getId(obj) != nil
    }
}

struct ObjectLoader {
    var objects: [UInt: NSManagedObject] = [:];

    mutating func insert(_ obj: NSManagedObject, _ id: UInt) {
        objects[id] = obj
    }

    func getObj(_ id: UInt) -> NSManagedObject? {
        objects[id]
    }
}

struct Container {
    let inner: BPXContainer
    var objects: [[String: Any]] = []

    mutating func add(_ obj: [String: Any]) throws {
        objects.append(obj)
        if objects.count >= StoreUtils.rowsPerUpdate {
            let section = inner.createSection(withType: 1, options: [ .checkCRC32, .compressXZ ], compressionThreshold: 200000)
            let data = try JSONSerialization.data(withJSONObject: objects as Any)
            try section.write(data)
            objects.removeAll()
        }
    }

    mutating func finish() throws {
        let section = inner.createSection(withType: 1, options: [ .checkCRC32, .compressXZ ], compressionThreshold: 200000)
        let data = try JSONSerialization.data(withJSONObject: objects as Any)
        try section.write(data)
        objects.removeAll()
        try inner.save()
    }
}

struct StoreUtils {
    // The number of rows to submit at once to the database.
    public static let rowsPerUpdate: Int = 100000;

    private let container: NSPersistentContainer

    init(container: NSPersistentContainer) {
        self.container = container
    }

    private func fillDictionary(_ c: inout Container, _ obj: NSManagedObject, _ done: inout ObjectTracker, _ progressList: ProgressList) throws {
        if done.contains(obj) {
            return
        }
        let id = done.insert(obj)
        var dic: [String: Any] = [:]
        dic["__typename"] = String(describing: type(of: obj))
        dic["__id"] = id
        for key in obj.entity.attributeKeys {
            let val = obj.value(forKey: key)
            if obj.entity.attributesByName[key]?.attributeType == .dateAttributeType {
                dic[key] = (val as! Date).toTimestamp()
            } else {
                dic[key] = val
            }
        }
        for key in obj.entity.toOneRelationshipKeys {
            let val = obj.value(forKey: key) as? NSManagedObject
            if let val {
                try fillDictionary(&c, val, &done, progressList)
                if let id = done.getId(val) {
                    dic[key] = id
                }
            }
        }
        try c.add(dic)
        for key in obj.entity.toManyRelationshipKeys {
            var val = ((obj.value(forKey: key) as? NSSet)?.allObjects) as? [NSManagedObject]
            if val == nil {
                val = ((obj.value(forKey: key) as! NSOrderedSet).array) as? [NSManagedObject]
            }
            if let val {
                let progress = val.count > 3 ? progressList.begin(
                    text: "Exporting linked objects...",
                    total: UInt(val.count)
                ) : nil
                for v in val {
                    if String(describing: type(of: v)) == "Project1" {
                        continue
                    }
                    try fillDictionary(&c, v, &done, progressList);
                    progress?.advance(count: 1)
                }
                if let progress {
                    progressList.end(progress)
                }
            }
        }
    }

    private func findProject(_ params: [String: Any], _ ctx: NSManagedObjectContext) throws -> Bool {
        if params["__typename"] as? String != "Project1" {
            return false
        }
        let date: Date? = params["timestamp"] as? UInt64 != nil ? Date(fromTimestamp: params["timestamp"] as! UInt64) : nil;
        let req = Project1.fetchRequest();
        req.fetchLimit = 1;
        req.predicate = NSPredicate(format: "appName=%@ AND name=%@ AND commandLine=%@ AND timestamp=%@ AND version=%@", params["appName"] as? String ?? NSNull(), params["name"] as? String ?? NSNull(), params["commandLine"] as? String ?? NSNull(), date as? NSDate ?? NSNull(), params["version"] as? String ?? NSNull());
        let obj = try ctx.fetch(req);
        return !obj.isEmpty;
    }

    private func createObjectSimple(_ params: [String: Any], _ ctx: NSManagedObjectContext, _ loaded: inout ObjectLoader) throws {
        guard let typename = params["__typename"] as? String else { return }
        guard let entity = NSEntityDescription.entity(forEntityName: typename, in: ctx) else { return }
        let obj = NSManagedObject(entity: entity, insertInto: ctx)
        loaded.insert(obj, params["__id"] as! UInt);
        for key in obj.entity.attributeKeys {
            if obj.entity.attributesByName[key]?.attributeType == .dateAttributeType {
                guard let val = params[key] as? UInt64 else { continue }
                let date = Date(fromTimestamp: val)
                obj.setValue(date, forKey: key)
            } else {
                obj.setValue(params[key], forKey: key)
            }
        }
        for key in obj.entity.toOneRelationshipKeys {
            if let id = params[key] as? UInt {
                guard let obj2 = loaded.getObj(id) else { continue };
                obj.setValue(obj2, forKey: key)
            }
        }
    }

    private func createObjects(_ ctx: NSManagedObjectContext,_ list: [[String: Any]], _ progressList: ProgressList, _ loaded: inout ObjectLoader) throws -> Bool {
        let progress = progressList.begin(text: "Creating objects...", total: UInt(list.count));
        for obj in list {
            if try findProject(obj, ctx) {
                return false
            }
            try createObjectSimple(obj, ctx, &loaded);
            progress.advance(count: 1)
        }
        progressList.end(progress)
        return true
    }

    func import1(_ c: BPXContainer, progressList: ProgressList, onFinish: @escaping (Bool, NSError?) -> Void) {
        container.performBackgroundTask { ctx in
            do {
                var loaded = ObjectLoader();
                let progress = progressList.begin(text: "Loading batches...", total: UInt(c.sections.count))
                for section in c.sections {
                    let data = try section.read(section.size);
                    if let list = try JSONSerialization.jsonObject(with: data) as? [[String: Any]] {
                        let flag = try createObjects(ctx, list, progressList, &loaded)
                        if !flag {
                            onFinish(false, nil)
                            return
                        }
                        try ctx.save()
                    }
                    progress.advance(count: 1)
                }
                progressList.end(progress)
                onFinish(true, nil)
            } catch {
                onFinish(false, error as NSError)
            }
        }
    }

    func export1(_ proj: Project1, container c: BPXContainer, progressList: ProgressList, onFinish: @escaping (NSError?) -> Void) {
        let projId = proj.objectID
        container.performBackgroundTask { ctx in
            var ct = Container(inner: c)
            let proj = ctx.object(with: projId)
            var set = ObjectTracker()
            do {
                try fillDictionary(&ct, proj, &set, progressList)
                try ct.finish()
                onFinish(nil)
            } catch {
                onFinish(error as NSError)
            }
        }
    }

    func deleteProject(_ proj: Project1, onFinish: @escaping (NSError?) -> Void) {
        let targetId = proj.target?.projects?.count ?? 0 == 1 ? proj.target?.objectID : nil
        let cpuId = proj.cpu?.projects?.count ?? 0 == 1 ? proj.cpu?.objectID : nil
        let projId = proj.objectID
        container.performBackgroundTask { ctx in
            ctx.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
            let proj = ctx.object(with: projId)
            let fvariables = NSFetchRequest<NSFetchRequestResult>(entityName: String(describing: Variable1.self))
            fvariables.predicate = NSPredicate(format: "record.dataset.project = %@ OR event.project = %@", proj, proj)
            let frecords = NSFetchRequest<NSFetchRequestResult>(entityName: String(describing: ProfilerRecord1.self))
            frecords.predicate = NSPredicate(format: "dataset.project = %@", proj)
            let fevents = NSFetchRequest<NSFetchRequestResult>(entityName: String(describing: Event1.self))
            fevents.predicate = NSPredicate(format: "project = %@", proj)
            let fdatasets = NSFetchRequest<NSFetchRequestResult>(entityName: String(describing: ProfilerDataset1.self))
            fdatasets.predicate = NSPredicate(format: "project = %@", proj)
            let fnodes = NSFetchRequest<NSFetchRequestResult>(entityName: String(describing: ProfilerNode1.self))
            fnodes.predicate = NSPredicate(format: "dataset.project = %@", proj)
            let fsections = NSFetchRequest<NSFetchRequestResult>(entityName: String(describing: ProfilerSection1.self))
            fsections.predicate = NSPredicate(format: "project = %@", proj)
            do {
                let dv = NSBatchDeleteRequest(fetchRequest: fvariables)
                let dr = NSBatchDeleteRequest(fetchRequest: frecords)
                let de = NSBatchDeleteRequest(fetchRequest: fevents)
                let dd = NSBatchDeleteRequest(fetchRequest: fdatasets)
                let dn = NSBatchDeleteRequest(fetchRequest: fnodes)
                let ds = NSBatchDeleteRequest(fetchRequest: fsections)
                try ctx.execute(dv)
                try ctx.save()
                try ctx.execute(dr)
                try ctx.save()
                try ctx.execute(de)
                try ctx.save()
                try ctx.execute(dd)
                try ctx.save()
                try ctx.execute(dn)
                try ctx.save()
                try ctx.execute(ds)
                try ctx.save()
                ctx.delete(proj)
                if let targetId {
                    ctx.delete(ctx.object(with: targetId))
                }
                if let cpuId {
                    ctx.delete(ctx.object(with: cpuId))
                }
                try ctx.save()
                DispatchQueue.main.async {
                    onFinish(nil)
                }
            } catch {
                DispatchQueue.main.async {
                    onFinish(error as NSError)
                }
            }
        }
    }

    func renameDataset(_ dataset: ProfilerDataset1, newName: String, onFinish: @escaping (NSError?) -> Void) {
        dataset.name = newName
        let projId = dataset.objectID
        container.performBackgroundTask { ctx in
            do {
                let proj = ctx.object(with: projId)
                proj.setValue(newName, forKey: "name")
                try ctx.save();
                DispatchQueue.main.async {
                    onFinish(nil)
                }
            } catch {
                DispatchQueue.main.async {
                    onFinish(error as NSError)
                }
            }
        }
    }
}
