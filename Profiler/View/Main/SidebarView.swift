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

struct SidebarView: View {
    @EnvironmentObject private var adaptor: NetworkAdaptor
    @EnvironmentObject private var exportManager: ExportManager
    @EnvironmentObject private var progressList: ProgressList
    @EnvironmentObject private var errorHandler: ErrorHandler
    @Environment(\.managedObjectContext) private var viewContext;
    @Binding var projectSelection: Project1?
    @Binding var sectionSelection: ProfilerSection1?
    @Binding var deleteMode: Bool

    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Project1.timestamp, ascending: true)],
        animation: .default
    )
    private var items: FetchedResults<Project1>

    let deleteItem: () -> Void;

    var body: some View {
        VStack {
            if deleteMode {
                ProgressView()
            } else {
                GeometryReader { g in
                    VStack {
                        List(selection: $projectSelection) {
                            ForEach(items) {
                                ProjectLink(project: $0, onDelete: {
                                    deleteItem(project: $0)
                                })
                            }
                            #if os(iOS)
                                .onDelete(perform: { deleteItem(index: $0) })
                            #endif
                        }
                        .toolbar {
                            Menu {
                                Button {
                                    exportManager.importJson();
                                } label: {
                                    Label("Import...", systemImage: "j.square")
                                }
                                Button {
                                    
                                } label: {
                                    Label("Connect to server", systemImage: "app.connected.to.app.below.fill")
                                }
                            } label: {
                                Label("New project", systemImage: "plus")
                            }
                        }
                        if adaptor.isConnected {
                            Divider()
                            ConnectionStatus(width: g.size.width)
                                .padding(.bottom, 5)
                        } else {
                            ForEach(progressList.array) { item in
                                SingleProgressView(progress: item)
                            }
                        }
                    }
                }
            }
        }
        .onChange(of: adaptor.projectId) { pid in
            if let pid {
                projectSelection = viewContext.object(with: pid) as? Project1
            }
        }
    }

    private func deleteItem(index: IndexSet) {
        if let index = index.first {
            let project = items[index]
            projectSelection = project
            deleteItem()
        }
    }

    private func deleteItem(project: Project1) {
        projectSelection = project
        deleteItem()
    }
}

#Preview {
    SidebarView(projectSelection: .constant(nil), sectionSelection: .constant(nil), deleteMode: .constant(false), deleteItem: {})
        .environment(\.managedObjectContext, Store.preview.container.viewContext)
        .environmentObject(ErrorHandler())
        .environmentObject(ProgressList())
        .environmentObject(NetworkAdaptor(errorHandler: ErrorHandler(), container: Store.preview.container, progressList: ProgressList()))
        .environmentObject(ExportManager(container: Store.preview.container, errorHandler: ErrorHandler(), progressList: ProgressList()))
}
