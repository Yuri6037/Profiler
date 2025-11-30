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

import CoreData
import Foundation
import Protocol

class NetworkHandler {
    private var evIndex = 0
    private var tree = SpanTree()

    func handleProject(adaptor: NetworkAdaptor, message: MsgProject) {
        tree = SpanTree()
        evIndex = 0
        adaptor.execDb { ctx, _ in
            let p = Project1(context: ctx)
            p.timestamp = Date()
            p.appName = message.appName
            p.name = message.name
            p.version = message.version
            p.commandLine = message.cmdLine
            let request: NSFetchRequest<Target1> = NSFetchRequest(entityName: "Target1")
            request.predicate = NSPredicate(format: "os = %@ AND family = %@ AND arch = %@", message.target.os, message.target.family, message.target.arch)
            var retrieved = try ctx.fetch(request).first
            if retrieved == nil {
                retrieved = Target1(context: ctx)
                retrieved?.os = message.target.os
                retrieved?.family = message.target.family
                retrieved?.arch = message.target.arch
            }
            p.target = retrieved
            if let cpu = message.cpu {
                let request: NSFetchRequest<Cpu1> = NSFetchRequest(entityName: "Cpu1")
                request.predicate = NSPredicate(format: "name = %@ AND coreCount = %d", cpu.name, cpu.coreCount)
                var retrieved = try ctx.fetch(request).first
                if retrieved == nil {
                    retrieved = Cpu1(context: ctx)
                    retrieved?.name = cpu.name
                    retrieved?.coreCount = Int32(cpu.coreCount)
                }
                p.cpu = retrieved
            }
            try ctx.save()
            adaptor.setProject(p.objectID)
        }
    }

    func handleMemoryInfo(adaptor: NetworkAdaptor, message: MsgMemoryInfo) {
        adaptor.execDb { ctx, p in
            let mem = MemoryInfo1(context: ctx);
            mem.allocBytes = Int64(bitPattern: message.allocBytes)
            mem.deallocBytes = Int64(bitPattern: message.deallocBytes)
            mem.allocCount = Int64(bitPattern: message.allocCount)
            mem.deallocCount = Int64(bitPattern: message.deallocCount)
            NSLog("Received new memory info (new alloc count: %ld)", message.allocCount)
            if p?.startMem == nil {
                mem.projectStart = p
                p?.startMem = mem
            }
            else if p?.endMem == nil {
                mem.projectEnd = p
                p?.endMem = mem
            }
            try ctx.save()
        }
    }

    private func extractTargetModule(_ baseString: String) -> (String, String) {
        var target = baseString;
        var module: String? = nil;
        if let r = baseString
            .range(of: "::") {
            target = String(baseString[..<r.lowerBound])
            module = String(baseString[r.upperBound...])
        }
        return (target, module ?? "main")
    }

    func handleProfilerSectionRegister(adaptor: NetworkAdaptor, message: MsgProfilerSection) {
        tree.addNode(Span(name: message.name, id: message.header.id))
        if !tree.relocateNode(message.header.id, newParent: message.header.parent) {
            NSLog("Failed to apply parent information for node with id \(message.header.id)")
        }
        let path = tree.getPath(message.header.id)
        adaptor.execDb { ctx, p in
            let node = ProfilerSection1(context: ctx)
            node.project = p
            node.order = Int32(bitPattern: message.header.id)
            node.level = Int16(message.header.bin.level)
            let metadata = Metadata1(context: ctx)
            metadata.file = message.location.file
            let (target, module) = self.extractTargetModule(message.location.modulePath)
            metadata.modulePath = module
            metadata.target = target
            metadata.line = Int32(message.location.line)
            metadata.name = message.name
            node.metadata = metadata
            node.path = path
            try ctx.save()
        }
    }

    func handleEvent(adaptor: NetworkAdaptor, message: MsgEventLog) {
        adaptor.execDb { ctx, p in
            let e = Event1(context: ctx)
            e.project = p
            e.level = Int16(message.header.bin.level)
            e.message = nil
            e.timestamp = Date(timeIntervalSince1970: Double(message.header.timestamp) / 1000000.0)
            let (target, module) = self.extractTargetModule(message.location.modulePath)
            let mt = Metadata1(context: ctx)
            mt.file = message.location.file
            mt.line = Int32(bitPattern: message.location.line)
            mt.target = target
            mt.modulePath = module
            e.metadata = mt;
            e.order = Int64(self.evIndex)
            self.evIndex += 1
            for vv in try message.fields.toArray() {
                if vv.name == "message" {
                    e.message = vv.value.toString()
                } else {
                    let v = Variable1(context: ctx)
                    v.event = e
                    v.data = vv.toString()
                }
            }
            NSLog("Event from server [%@::%@] %@ at %ld", mt.target!, mt.modulePath!, e.message!, message.header.timestamp);
            try ctx.save()
        }
    }

    func handleProfilerUpdate(adaptor: NetworkAdaptor, message: MsgProfilerSectionUpdate) {
        adaptor.execDb(node: message.id) { ctx, _, node in
            let av = Duration(seconds: message.averageTime.seconds, nanoseconds: message.averageTime.nanoSeconds)
            let max = Duration(seconds: message.maxTime.seconds, nanoseconds: message.maxTime.nanoSeconds)
            let min = Duration(seconds: message.minTime.seconds, nanoseconds: message.minTime.nanoSeconds)
            node.averageTime = Int64(bitPattern: av.nanoseconds)
            node.maxTime = Int64(bitPattern: max.nanoseconds)
            node.minTime = Int64(bitPattern: min.nanoseconds)
            try ctx.save()
        }
    }

    private class TmpNode {
        let node: ProfilerNode1
        var index: Int = 0
        var maxTime: UInt64 = 0
        var minTime: UInt64 = UInt64.max
        var avgTime: UInt64 = 0
        var timeValues: [UInt64] = []

        init(node: ProfilerNode1) {
            self.node = node
        }
    }

    func handleProfilerDataset(adaptor: NetworkAdaptor, message: MsgProfilerDataset) {
        let total = UInt(message.records.count)
        if total == 0 {
            // Do not attempt to import a 0 entry dataset.
            return
        }
        let datasetName = getDefaultDatasetName()
        NSLog("Received %d records for %@", total, datasetName)
        let progress = adaptor.progressList.begin(text: "Importing dataset...", total: total)
        adaptor.execDb { ctx, p in
            let records = try message.records.toArray();
            let dataset = ProfilerDataset1(context: ctx)
            dataset.timestamp = Date()
            dataset.name = datasetName
            dataset.project = p
            var nodes: [UInt32: TmpNode] = [:]
            for rec in records {
                let node1 = nodes[rec.header.id];
                if node1 == nil {
                    let n = ProfilerNode1(context: ctx)
                    n.section = p?.wSections.first(where: { $0.order == rec.header.id })
                    n.dataset = dataset
                    nodes[rec.header.id] = TmpNode(node: n)
                }
                let node = nodes[rec.header.id]!
                let record = ProfilerRecord1(context: ctx)
                record.dataset = dataset
                record.node = node.node
                record.order = Int64(node.index)
                node.index += 1
                record.start = Int64(bitPattern: rec.header.start)
                record.end = Int64(bitPattern: rec.header.end)
                let time = rec.header.end - rec.header.start
                record.time = Int64(bitPattern: time)
                if time > node.maxTime {
                    node.maxTime = time
                }
                if time < node.minTime {
                    node.minTime = time
                }
                node.avgTime += time
                for vv in try rec.fields.toArray() {
                    if vv.name == "message" {
                        record.message = vv.value.toString()
                    } else {
                        let v = Variable1(context: ctx)
                        v.record = record
                        v.data = vv.toString()
                    }
                }
                node.timeValues.append(time)
                if node.index % StoreUtils.rowsPerUpdate == 0 {
                    try ctx.save()
                }
                progress.advance()
            }
            for (index, _) in nodes {
                let node = nodes[index]!
                let medianHalfIndex = node.index > 1 ? node.index / 2 - 1 : 0
                let medianCount = node.index % 2 == 0 ? 2 : 1
                node.avgTime = node.avgTime / UInt64(node.index)
                node.node.averageTime = Int64(bitPattern: node.avgTime)
                node.node.minTime = Int64(bitPattern: node.minTime)
                node.node.maxTime = Int64(bitPattern: node.maxTime)
                node.timeValues.sort()
                if medianCount == 2 {
                    node.node.medianTime = Int64(bitPattern: (node.timeValues[Int(medianHalfIndex)] + node.timeValues[Int(medianHalfIndex) + 1]) / 2)
                } else {
                    node.node.medianTime = Int64(bitPattern: node.timeValues[Int(medianHalfIndex)])
                }
                if node.minTime < node.node.section!.minTime {
                    node.node.section?.minTime = Int64(bitPattern: node.minTime)
                }
                if node.maxTime > node.node.section!.maxTime {
                    node.node.section?.maxTime = Int64(bitPattern: node.maxTime)
                }
                let averages = node.node.section!.wNodes.map { UInt64(bitPattern: $0.averageTime) }.reduce(0, +);
                node.node.section?.averageTime = Int64(bitPattern: (averages + node.avgTime) / UInt64(node.node.section!.wNodes.count + 1))
            }
            try ctx.save()
            adaptor.progressList.end(progress)
        }
    }
}
