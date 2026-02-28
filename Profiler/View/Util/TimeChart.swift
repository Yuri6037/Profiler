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

struct TimeChartElement {
    let name: String
    let start: UInt64 // Start time
    let end: UInt64 // End time
    let slot: Int // Y slot

    var duration: UInt64 {
        end - start
    }
}

struct TimeChart: View {
    let width: CGFloat
    let height: CGFloat
    let barHeight: CGFloat
    let data: [TimeChartElement]

    var body: some View {
        Canvas { ctx, _ in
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
            let maxEnd = Double(maxEnd1 - minStart)
            for elem in data1 {
                let posx = Double(elem.start) / maxEnd;
                let posy = Double(elem.slot) * barHeight;
                let width1 = Double(elem.duration) / maxEnd;
                let rect = Path(roundedRect: CGRect(x: posx * width, y: posy, width: width1 * width, height: barHeight), cornerRadius: 8)
                ctx.fill(rect, with: .color(.blue));
            }
        }
        .frame(width: width, height: height)
        .border(Color.yellow)
    }
}

#Preview {
    TimeChart(width: 400, height: 128, barHeight: 20, data: [
        TimeChartElement(name: "A", start: 0, end: 10, slot: 0),
        TimeChartElement(name: "B", start: 10, end: 20, slot: 1),
        TimeChartElement(name: "C", start: 0, end: 20, slot: 2)
    ])
}
