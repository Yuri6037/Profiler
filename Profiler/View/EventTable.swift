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

struct EventVariableTable : View {
    @Environment(\.horizontalSizeClass) var sizeClass;
    var variables: [DisplayVariable]

    var body: some View {
        if sizeClass == .regular {
            Table(variables) {
                TableColumn("Name", value: \.name)
                    .width(100)
                TableColumn("Value", value: \.value)
            }
        } else {
            List(variables) { item in
                VStack {
                    HStack {
                        Text("Name").bold()
                        Text(item.name)
                    }
                    HStack {
                        Text("Value").bold()
                        Text(item.value)
                    }
                }
            }
        }
    }
}

struct EventMetadata: View {
    var metadata: DisplayMetadata?

    var body: some View {
        if let metadata = metadata {
            VStack(alignment: .leading) {
                HStack {
                    Text("Target").bold()
                    Text(metadata.target)
                }
                HStack {
                    Text("File").bold()
                    Text(metadata.file ?? "Unknown")
                    if let line = metadata.line {
                        Text("(\(line.formatted()))")
                    }
                }
                HStack {
                    Text("Module Path").bold()
                    Text(metadata.modulePath ?? "Unknown")
                }
            }
        } else {
            Text("No metadata for this node").bold()
        }
    }
}

struct EventTable: View {
    @Environment(\.horizontalSizeClass) var sizeClass;
    var events: [DisplaySpanEvent]
    @State var selection: UUID?

    var body: some View {
        VStack {
            if sizeClass == .regular {
                Table(events, selection: $selection) {
                    TableColumn("Timestamp", value: \.timestamp)
                        .width(130)
                    TableColumn("Level") { v in
                        HStack {
                            Image(systemName: v.systemImage)
                            Text(v.level)
                        }.foregroundColor(v.color)
                    }
                    .width(70)
                    TableColumn("Message", value: \.message)
                }
            } else {
                List(events) { item in
                    GroupBox(label: Label(item.metadata?.target ?? "", systemImage: item.systemImage).foregroundColor(item.color)) {
                        HStack {
                            Text("Level").bold()
                            Spacer()
                            Text(item.level).foregroundColor(item.color)
                        }
                        HStack {
                            Text("Timestamp").bold()
                            Spacer()
                            Text(item.timestamp)
                        }
                        HStack {
                            Text("Message").bold()
                            Spacer()
                            Text(item.message)
                        }
                    }.background(content: {
                        if selection == item.id {
                            return Color.accentColor
                        }
                        return Color.primary
                    })
                    .onTapGesture {
                        selection = item.id
                    }
                }.listStyle(.plain)
            }
            if let selection {
                HStack {
                    EventMetadata(metadata: events.first(where: { $0.id == selection })?.metadata)
                        .padding()
                    EventVariableTable(variables: events.first(where: { $0.id == selection })?.variables ?? [])
                }
            }
        }
    }
}

struct SpanEventTable_Previews: PreviewProvider {
    static var previews: some View {
        EventTable(events: [DisplaySpanEvent(fromModel: Store.preview.newSample())])
    }
}
