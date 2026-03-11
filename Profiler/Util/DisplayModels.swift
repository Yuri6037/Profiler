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
import Protocol
import SwiftUI

struct DisplayProfilerRecord: Identifiable {
    let id: UUID
    let time: String
    let message: String
    let variables: String

    init(fromModel model: ProfilerRecord1) {
        time = model.wTime.formatted()
        message = model.wMessage ?? "<no message>"
        variables = model.wVariables.map { item in item.data ?? "" }.joined(separator: ", ")
        id = UUID()
    }
}

struct DisplayTimeInfo: Equatable, Hashable {
    let minTime: String
    let maxTime: String
    let averageTime: String
    let medianTime: String
    let count: String
    let variance: String
    let stdDev: String

    init(minTime: UInt64, maxTime: UInt64, averageTime: UInt64, medianTime: UInt64, count: Int, variance: UInt64) {
        self.minTime = Duration(nanoseconds: minTime).formatted()
        self.maxTime = Duration(nanoseconds: maxTime).formatted()
        self.averageTime = Duration(nanoseconds: averageTime).formatted()
        self.medianTime = Duration(nanoseconds: medianTime).formatted()
        self.count = count.formatted()
        self.variance = Duration(nanoseconds: variance).formatted() + "^2"
        self.stdDev = Duration(nanoseconds: UInt64(sqrt(Double(variance)))).formatted()
    }
}

struct DisplayVariable: Identifiable {
    let id: UUID
    let name: String
    let value: String

    init(fromModel model: Variable1) {
        id = UUID()
        let data = model.data ?? ""
        if let i = data.range(of: "=") {
            name = String(data[..<i.lowerBound])
            value = String(data[i.upperBound...])
        } else {
            name = "<no name>"
            value = "<no value>"
        }
    }
}

struct DisplayMetadata {
    let modulePath: String?
    let target: String
    let line: Int32?
    let file: String?

    init(fromModel model: Metadata1) {
        modulePath = model.wModulePath
        target = model.wTarget
        line = model.wLine
        file = model.wFile
    }
}

struct DisplaySpanEvent: Identifiable {
    let id: UUID
    let message: String
    let level: String
    let timestamp: String
    let color: Color;
    let systemImage: String;
    let variables: [DisplayVariable]
    let metadata: DisplayMetadata?

    init(fromModel model: Event1) {
        timestamp = model.wTimestamp.formatted()
        message = model.wMessage ?? "<no message>"
        level = model.wLevel.name
        color = model.wLevel.color
        id = UUID()
        variables = model.wVariables.map { DisplayVariable(fromModel: $0) }
        if let mt = model.wMetadata {
            metadata = DisplayMetadata(fromModel: mt)
        } else {
            metadata = nil
        }
        switch (model.wLevel) {
        case .warn:
            systemImage = "exclamationmark.triangle.fill"
            break;
        case .error:
            systemImage = "xmark.circle.fill"
            break;
        default:
            systemImage = "info.circle.fill"
            break;
        }
    }
}

extension EventLevel {
    var color: Color {
        switch self {
        case .trace:
            return .cyan
        case .debug:
            return .accentColor
        case .info:
            return .green
        case .warn:
            return .yellow
        case .error:
            return .red
        default:
            return .black
        }
    }
}

extension ProfilerLevel {
    var color: Color? {
        switch self {
        case .event:
            return .cyan
        case .periodic:
            return .yellow
        case .critical:
            return .red
        default:
            return nil
        }
    }
}

extension Duration {
    func formatted() -> String {
        if Int(seconds) > 0 {
            return seconds.formatted() + "s"
        } else if Int(milliseconds) > 0 {
            return milliseconds.formatted() + "ms"
        } else if Int(microseconds) > 0 {
            return microseconds.formatted() + "µs"
        } else {
            return nanoseconds.formatted() + "ns"
        }
    }
}
