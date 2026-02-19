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

import SwiftUI

struct MemoryStatsView: View {
    let title: String
    @ObservedObject var memoryInfo: MemoryInfo1

    var body: some View {
        VStack {
            Text(title).bold()
            VStack(alignment: .leading) {
                HStack {
                    Text("Alloc(s)").bold()
                    Text(memoryInfo.wAllocCount.formatted())
                }
                HStack {
                    Text("Free(s)").bold()
                    Text(memoryInfo.wDeallocCount.formatted())
                }
                HStack {
                    Text("Byte(s) allocated").bold()
                    Text(memoryInfo.wAllocBytes.formatted())
                }
                HStack {
                    Text("Byte(s) freed").bold()
                    Text(memoryInfo.wDeallocBytes.formatted())
                }
                HStack {
                    Text("Byte(s) leaked").bold()
                    Text(memoryInfo.wLeakedBytes.formatted())
                }
            }
        }
        .padding()
    }
}

struct GlobalStatsView: View {
    @ObservedObject var project: Project1

    var body: some View {
        VStack {
            Text("Global stats").bold()
            HStack {
                Text("Used memory").bold()
                Text(self.project.wUsedMem.formatted())
            }
            HStack {
                Text("Leaked memory").bold()
                Text(self.project.wLeakedBytes.formatted())
            }
            HStack {
                Text("Allocations performed").bold()
                Text(self.project.wAllocs.formatted())
            }
            HStack {
                Text("Allocations leaked").bold()
                Text(self.project.wLeaked.formatted())
            }
        }
        .padding()
    }
}

struct MemoryStats: View {
    @ObservedObject var project: Project1

    var body: some View {
        GeometryReader { g in
            if g.size.width < 600 {
                VStack {
                    if let info = self.project.wStartMem {
                        MemoryStatsView(title: "Start memory", memoryInfo: info)
                    }
                    if let info = self.project.wEndMem {
                        MemoryStatsView(title: "End memory", memoryInfo: info)
                    }
                    GlobalStatsView(project: project)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
            } else {
                HStack {
                    if let info = self.project.wStartMem {
                        MemoryStatsView(title: "Start memory", memoryInfo: info)
                    }
                    if let info = self.project.wEndMem {
                        MemoryStatsView(title: "End memory", memoryInfo: info)
                    }
                    GlobalStatsView(project: project)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
            }
        }
    }
}

#Preview {
    MemoryStats(project: Store.preview.newSample())
}
