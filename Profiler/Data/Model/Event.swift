// Copyright 2025 Yuri6037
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

extension EventLevel {
    init(code: Int16) {
        self.init(rawValue: UInt8(code))!
    }

    var name: String {
        switch self {
        case .none:
            return "None"
        case .disabled:
            return "Disabled"
        case .trace:
            return "Trace"
        case .debug:
            return "Debug"
        case .info:
            return "Info"
        case .warn:
            return "Warning"
        case .error:
            return "Error"
        }
    }
}

extension Event1 {
    var wOrder: UInt { UInt(order) }
    var wVariables: [Variable1] { (variables?.allObjects ?? []) as! [Variable1] }
    var wMessage: String? { message }
    var wTimestamp: Date { timestamp! }
    var wLevel: EventLevel { EventLevel(code: level) }
    var wTarget: String { target! }
    var wModule: String { module! }
}

extension Event1: SampleData {
    static func newSample(context: NSManagedObjectContext) -> Self {
        let event = Event1(context: context)
        event.module = "test"
        event.target = "test target"
        event.level = Int16(EventLevel.warn.rawValue)
        event.timestamp = Date()
        event.message = "this is a test log message"
        return event as! Self
    }
}
