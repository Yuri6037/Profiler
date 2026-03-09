// Copyright 2026 Yuri6037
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

import SwiftUI

public struct Duration {
    public let nanoseconds: UInt64
    public var microseconds: Float64 { Float64(nanoseconds) / 1000.0 }
    public var seconds: Float64 { Float64(nanoseconds) / 1_000_000_000.0 }
    public var milliseconds: Float64 { Float64(nanoseconds) / 1_000_000.0 }

    public init(nanoseconds: UInt64) {
        self.nanoseconds = nanoseconds
    }

    public init(seconds: UInt32, milliseconds: UInt32, microseconds: UInt32) {
        nanoseconds = UInt64(seconds) * 1_000_000_000 + UInt64(milliseconds) * 1_000_000 + UInt64(microseconds) * 1000
    }

    public init(seconds: UInt32, nanoseconds: UInt32) {
        self.nanoseconds = UInt64(seconds) * 1_000_000_000 + UInt64(nanoseconds)
    }
}

struct TimeChartElement: Equatable {
    let name: String
    let start: UInt64 // Start time
    let end: UInt64 // End time
    let slot: Int // Y slot

    var duration: UInt64 {
        end - start
    }
}

struct TimeChartData {
    let data: [TimeChartElement]
    let maxEnd: UInt64
}

struct TimeChartBuilder {
    private var data : [TimeChartElement]

    init() {
        data = []
    }

    mutating func add(_ item: TimeChartElement) {
        data.append(item)
    }

    func finish() -> TimeChartData {
        if data.isEmpty {
            return TimeChartData(data: [], maxEnd: 0)
        }
        var minStart = UInt64.max
        var maxEnd1 = UInt64.min
        // Swift min function is 100% broken
        // Swift max function is 100% broken
        for elem in data {
            if elem.start < minStart {
                minStart = elem.start
            }
            if elem.end > maxEnd1 {
                maxEnd1 = elem.end
            }
        }
        let data1 = data.map { TimeChartElement(name: $0.name, start: $0.start - minStart, end: $0.end - minStart, slot: $0.slot) }
        let maxEnd = maxEnd1 - minStart
        return TimeChartData(data: data1, maxEnd: maxEnd)
    }
}

struct TimeChart: View {
    let width: CGFloat
    let height: CGFloat
    let barHeight: CGFloat
    let data: TimeChartData
    @State var hoveredItem: TimeChartElement?
    @State var currentItem: TimeChartElement?

    private func getRect(_ elem: TimeChartElement) -> CGRect {
        let posx = Double(elem.start) / Double(data.maxEnd);
        let posy = Double(elem.slot) * barHeight;
        let width1 = Double(elem.duration) / Double(data.maxEnd);
        return CGRect(x: posx * width, y: posy, width: width1 * width, height: barHeight)
    }

    var body: some View {
        VStack {
            ScrollView(.horizontal) {
                Canvas { ctx, _ in
                    for elem in data.data {
                        let rect = Path(roundedRect: getRect(elem), cornerRadius: 8)
                        ctx.fill(rect, with: .color(.blue));
                        if currentItem == elem {
                            ctx.stroke(rect, with: .color(.yellow), lineWidth: 2)
                        } else if hoveredItem == elem {
                            ctx.stroke(rect, with: .color(.primary), lineWidth: 2)
                        }
                    }
                }
                .onContinuousHover { useless in
                    switch useless {
                    case .active(let pos):
                        for elem in data.data {
                            let rect = getRect(elem)
                            if rect.contains(pos) {
                                hoveredItem = elem
                                break
                            }
                        }
                        break
                    default: break
                    }
                }
                .onTapGesture { pos in
                    if hoveredItem != nil {
                        currentItem = hoveredItem
                    } else {
                        for elem in data.data {
                            let rect = getRect(elem)
                            if rect.contains(pos) {
                                currentItem = elem
                                break
                            }
                        }
                    }
                }
                .frame(width: width, height: height)
                .border(Color.yellow)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            if currentItem != nil {
                Divider()
                HStack {
                    Text("Name")
                        .bold()
                    Text(currentItem!.name)
                }
                HStack {
                    Text("Duration")
                        .bold()
                    Text(Duration(nanoseconds: currentItem!.duration).formatted())
                }
            }
        }
    }
}

#Preview {
    TimeChart(width: 400, height: 128, barHeight: 20, data: TimeChartData(data: [
        TimeChartElement(name: "A", start: 0, end: 10, slot: 0),
        TimeChartElement(name: "B", start: 10, end: 20, slot: 1),
        TimeChartElement(name: "C", start: 0, end: 20, slot: 2)
    ], maxEnd: 20))
}
