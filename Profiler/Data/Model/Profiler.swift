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

extension ProfilerLevel {
    init(code: Int16) {
        self.init(rawValue: UInt8(code))!
    }

    var name: String {
        switch self {
        case .none:
            return "None"
        case .disabled:
            return "Disabled"
        case .critical:
            return "Critical"
        case .periodic:
            return "Periodic"
        case .event:
            return "Event"
        }
    }
}

extension ProfilerRecord1 {
    var wOrder: UInt { UInt(order) }
    var wVariables: [Variable1] { (variables?.allObjects ?? []) as! [Variable1] }
    var wMessage: String? { message }
    var wTime: Duration { Duration(nanoseconds: UInt64(bitPattern: time)) }
    var wTimeU: UInt64 { UInt64(bitPattern: time) }
    var wStart: UInt64 { UInt64(bitPattern: start) }
    var wEnd: UInt64 { UInt64(bitPattern: end) }
}

extension ProfilerSection1 {
    var wNodes: [ProfilerNode1] { (nodes?.allObjects ?? []) as! [ProfilerNode1] }
    var wOrder: UInt32 { UInt32(order) }
    var wPath: String { path! }
    var wMetadata: Metadata1? { metadata }
    var wLevel: ProfilerLevel { ProfilerLevel(code: level) }
    var wRecordsCount: Int {
        var res = 0
        for v in wNodes {
            res += v.records?.count ?? 0
        }
        return res
    }

    var wAverageTime: Duration { Duration(nanoseconds: UInt64(bitPattern: averageTime)) }
    var wMinTime: Duration { Duration(nanoseconds: UInt64(bitPattern: minTime)) }
    var wMaxTime: Duration { Duration(nanoseconds: UInt64(bitPattern: maxTime)) }
}

extension ProfilerNode1 {
    var wSection: ProfilerSection1 { section! }
    var wDataset: ProfilerDataset1 { dataset! }
    var wRecordsCount: Int {
        records?.count ?? 0
    }

    var wPath: String {
        wSection.wPath
    }

    var wAverageTime: Duration { Duration(nanoseconds: UInt64(bitPattern: averageTime)) }
    var wMinTime: Duration { Duration(nanoseconds: UInt64(bitPattern: minTime)) }
    var wMaxTime: Duration { Duration(nanoseconds: UInt64(bitPattern: maxTime)) }
    var wMedianTime: Duration { Duration(nanoseconds: UInt64(bitPattern: medianTime)) }
}

extension ProfilerSection1: SampleData {
    static func newSample(context: NSManagedObjectContext) -> Self {
        let node = ProfilerSection1(context: context)
        node.project = Project1.newSample(context: context)
        node.path = "root"
        node.metadata = Metadata1.newSample(context: context)
        node.level = Int16(ProfilerLevel.critical.rawValue)
        return node as! Self
    }
}

extension ProfilerNode1: SampleData {
    static func newSample(context: NSManagedObjectContext) -> Self {
        let node = ProfilerNode1(context: context)
        node.dataset = ProfilerDataset1.newSample(context: context)
        node.section = ProfilerSection1.newSample(context: context)
        return node as! Self
    }
}

extension ProfilerDataset1 {
    var wDesc: String {
        self.wName + " - " + self.wTimestamp.formatted() + " (" + self.wDuration.formatted() + ")"
    }
    var wTimestamp: Date { timestamp! }
    var wRecordsCount: Int {
        records?.count ?? 0
    }
    var wName: String { name ?? "Default" }
    var wNodes: [ProfilerNode1] { (nodes?.array ?? []) as! [ProfilerNode1] }
    var wDuration: Duration {
        var max = Duration(nanoseconds: 0);
        for node in wNodes {
            if node.wMaxTime.nanoseconds > max.nanoseconds {
                max = node.wMaxTime
            }
        }
        return max
    }
}

extension ProfilerDataset1: SampleData {
    static func newSample(context: NSManagedObjectContext) -> Self {
        let dataset = ProfilerDataset1(context: context)
        dataset.timestamp = Date()
        dataset.name = "Default"
        let node = ProfilerNode1(context: context)
        node.dataset = dataset
        node.section = ProfilerSection1.newSample(context: context)
        return dataset as! Self // WTF!?
    }
}
