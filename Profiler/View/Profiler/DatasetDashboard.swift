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

struct DatasetDashboard: View {
    let dataset: DisplayDataset
    let onChecked: () -> Void
    let onUnchecked: () -> Void
    let checked: Bool
    let isLarge: Bool
    @State private var showInfoSheet = false;

    var body: some View {
        if isLarge {
            GroupBox(label: Label(dataset.name + " - " + dataset.timestamp, systemImage: checked ? "checkmark.circle.fill" : "checkmark.circle")) {
                VStack {
                    ForEach(dataset.nodes) { item in
                        if item.id != dataset.nodes.first?.id {
                            Divider()
                        }
                        HStack {
                            Text("Path").bold()
                            Spacer()
                            Text(item.path)
                        }
                        HStack {
                            VStack {
                                HStack {
                                    Text("Average Time").bold()
                                    Spacer()
                                    Text(item.average)
                                }
                                HStack {
                                    Text("Median Time").bold()
                                    Spacer()
                                    Text(item.median)
                                }
                            }
                            VStack {
                                HStack {
                                    Text("Min Time").bold()
                                    Spacer()
                                    Text(item.min)
                                }
                                HStack {
                                    Text("Max Time").bold()
                                    Spacer()
                                    Text(item.max)
                                }
                            }
                        }
                    }
                    .presentationDetents([.fraction(0.4)])
                }
                .padding()
            }
            .onTapGesture {
                if checked {
                    onUnchecked()
                } else {
                    onChecked()
                }
            }
        } else {
            HStack {
                Label(dataset.name + " - " + dataset.timestamp, systemImage: checked ? "checkmark.circle.fill" : "checkmark.circle")
                Button(action: { showInfoSheet = true }) {
                    ToolButton(icon: "viewfinder", text: "More", value: 0)
                    Text("More")
                }
                .popover(isPresented: $showInfoSheet) {
                    ForEach(dataset.nodes) { item in
                        if item.id != dataset.nodes.first?.id {
                            Divider()
                        }
                        HStack {
                            Text("Path").bold()
                            Spacer()
                            Text(item.path)
                        }
                        HStack {
                            VStack {
                                HStack {
                                    Text("Average Time").bold()
                                    Spacer()
                                    Text(item.average)
                                }
                                HStack {
                                    Text("Median Time").bold()
                                    Spacer()
                                    Text(item.median)
                                }
                            }
                            VStack {
                                HStack {
                                    Text("Min Time").bold()
                                    Spacer()
                                    Text(item.min)
                                }
                                HStack {
                                    Text("Max Time").bold()
                                    Spacer()
                                    Text(item.max)
                                }
                            }
                        }
                    }
                    .padding()
                    .presentationDetents([.fraction(0.4)])
                }
            }
            .onTapGesture {
                if checked {
                    onUnchecked()
                } else {
                    onChecked()
                }
            }
        }
    }
}

struct DatasetDashboard_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            DatasetDashboard(dataset: DisplayDataset(fromModel: Store.preview.newSample()), onChecked: {}, onUnchecked: {}, checked: false, isLarge: false)
            
            DatasetDashboard(dataset: DisplayDataset(fromModel: Store.preview.newSample()), onChecked: {}, onUnchecked: {}, checked: false, isLarge: true).frame(width: 350, height: 500)
        }
    }
}
