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

import SwiftUI

struct SpanNodeInfo: View {
    @ObservedObject var section: ProfilerSection1

    var body: some View {
        VStack {
            Text("Node Information").bold()
            VStack(alignment: .leading) {
                if let metadata = section.wMetadata {
                    HStack {
                        Text("Name").bold()
                        Text(metadata.wName)
                    }
                    HStack {
                        Text("Target").bold()
                        Text(metadata.wTarget)
                    }
                    HStack {
                        Text("File").bold()
                        Text(metadata.wFile ?? "Unknown")
                        if let line = metadata.wLine {
                            Text("(\(line.formatted()))")
                        }
                    }
                    HStack {
                        Text("Module Path").bold()
                        Text(metadata.wModulePath ?? "Unknown")
                    }
                } else {
                    Text("No metadata for this node").bold()
                }
                HStack {
                    Text("Level").bold()
                    Text(section.wLevel.name).foregroundColor(section.wLevel.color).bold()
                }
                HStack {
                    Text("Record count").bold()
                    Text((section.wRecordsCount).formatted())
                }
                HStack {
                    Text("Min time").bold()
                    Text(section.wMinTime.formatted())
                }
                HStack {
                    Text("Max time").bold()
                    Text(section.wMaxTime.formatted())
                }
                HStack {
                    Text("Average time").bold()
                    Text(section.wAverageTime.formatted())
                }
            }
        }
    }
}

struct SpanNodeInfo_Previews: PreviewProvider {
    static var previews: some View {
        SpanNodeInfo(section: Store.preview.newSample())
    }
}
