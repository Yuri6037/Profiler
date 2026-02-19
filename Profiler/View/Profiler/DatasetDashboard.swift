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

struct RenameDatasetView: View {
    @ObservedObject var dataset: ProfilerDataset1
    @Binding var showRenameSheet: Bool
    @State private var newName: String
    @Environment(\.persistentContainer) private var container;
    @EnvironmentObject private var errorHandler: ErrorHandler

    init(dataset: ProfilerDataset1, showRenameSheet: Binding<Bool>) {
        self.dataset = dataset
        _newName = .init(initialValue: dataset.wName)
        _showRenameSheet = showRenameSheet
    }

    private func renameDataset() {
        StoreUtils(container: container).renameDataset(dataset, newName: newName, onFinish: { error in
            if let error {
                errorHandler.pushError(AppError(fromNSError: error))
            }
            showRenameSheet = false
        })
    }

    var body: some View {
        VStack {
            Text("Rename Dataset")
            TextField("<new dataset name>", text: $newName)
            Button(action: { renameDataset() }) {
                ToolButton(icon: "square.and.arrow.down", text: "Save", value: 0)
                Text("Save")
            }
        }
        .padding()
    }
}

struct DatasetDashboard: View {
    @ObservedObject var dataset: ProfilerDataset1
    let onChecked: () -> Void
    let onUnchecked: () -> Void
    let checked: Bool
    let isLarge: Bool
    @State private var showInfoSheet = false
    @State private var showRenameSheet = false

    var body: some View {
        if isLarge {
            GroupBox(label: Label(dataset.wDesc, systemImage: checked ? "checkmark.circle.fill" : "checkmark.circle")) {
                VStack {
                    ForEach(dataset.wNodes) { item in
                        if item.id != dataset.wNodes.first?.id {
                            Divider()
                        }
                        HStack {
                            Text("Path").bold()
                            Spacer()
                            Text(item.wPath)
                        }
                        HStack {
                            VStack {
                                HStack {
                                    Text("Average Time").bold()
                                    Spacer()
                                    Text(item.wAverageTime.formatted())
                                }
                                HStack {
                                    Text("Median Time").bold()
                                    Spacer()
                                    Text(item.wMedianTime.formatted())
                                }
                            }
                            VStack {
                                HStack {
                                    Text("Min Time").bold()
                                    Spacer()
                                    Text(item.wMinTime.formatted())
                                }
                                HStack {
                                    Text("Max Time").bold()
                                    Spacer()
                                    Text(item.wMaxTime.formatted())
                                }
                            }
                        }
                    }
                    .presentationDetents([.fraction(0.4)])
                }
                .padding()
            }
            .sheet(isPresented: $showRenameSheet) {
                RenameDatasetView(dataset: dataset, showRenameSheet: $showRenameSheet)
            }
            .onTapGesture(count: 2) {
                showRenameSheet = true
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
                Label(dataset.wDesc, systemImage: checked ? "checkmark.circle.fill" : "checkmark.circle")
                .onTapGesture {
                    if checked {
                        onUnchecked()
                    } else {
                        onChecked()
                    }
                }
                Button(action: { showRenameSheet = true }) {
                    ToolButton(icon: "pencil", text: "Rename", value: 0)
                }
                .popover(isPresented: $showRenameSheet) {
                    RenameDatasetView(dataset: dataset, showRenameSheet: $showRenameSheet)
                        .presentationDetents([.fraction(0.4)])
                }
                .padding()
                Button(action: { showInfoSheet = true }) {
                    ToolButton(icon: "viewfinder", text: "More", value: 0)
                }
                .popover(isPresented: $showInfoSheet) {
                    ScrollView {
                        ForEach(dataset.wNodes) { item in
                            if item.id != dataset.wNodes.first?.id {
                                Divider()
                            }
                            HStack {
                                Text("Path").bold()
                                Spacer()
                                Text(item.wPath)
                            }
                            VStack {
                                HStack {
                                    Text("Average Time").bold()
                                    Spacer()
                                    Text(item.wAverageTime.formatted())
                                }
                                HStack {
                                    Text("Median Time").bold()
                                    Spacer()
                                    Text(item.wMedianTime.formatted())
                                }
                                HStack {
                                    Text("Min Time").bold()
                                    Spacer()
                                    Text(item.wMinTime.formatted())
                                }
                                HStack {
                                    Text("Max Time").bold()
                                    Spacer()
                                    Text(item.wMaxTime.formatted())
                                }
                            }
                        }
                    }
                    .padding()
                    .presentationDetents([.fraction(0.4)])
                }
            }
            .padding()
        }
    }
}

#Preview {
    VStack {
        DatasetDashboard(dataset: Store.preview.newSample(), onChecked: {}, onUnchecked: {}, checked: false, isLarge: false)

        Divider()

        DatasetDashboard(dataset: Store.preview.newSample(), onChecked: {}, onUnchecked: {}, checked: false, isLarge: true)

        Divider()

        RenameDatasetView(dataset: Store.preview.newSample(), showRenameSheet: .constant(true))
            .environment(\.persistentContainer, Store.preview.container)
            .environmentObject(ErrorHandler())
    }
}
