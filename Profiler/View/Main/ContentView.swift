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

import CoreData
import Protocol
import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var adaptor: NetworkAdaptor
    @EnvironmentObject private var errorHandler: ErrorHandler
    @Environment(\.managedObjectContext) private var viewContext;
    @Environment(\.persistentContainer) private var container;

    @Binding var projectSelection: Project1?
    @State private var sectionSelection: ProfilerSection1?
    @State private var datasetsSelection: Set<ProfilerDataset1> = []
    @State private var columnVisibility = NavigationSplitViewVisibility.all
    @State private var deleteMode: Bool = false
    @State private var address = ""

    var body: some View {
        NavigationSplitView(
            columnVisibility: $columnVisibility,
            sidebar: { SidebarView(projectSelection: $projectSelection, sectionSelection: $sectionSelection, deleteMode: $deleteMode, deleteItem: deleteItem) },
            content: {
                if let project = projectSelection {
                    ProjectDetails(project: project, section: $sectionSelection, datasets: $datasetsSelection)
                } else {
                    Text("Select an item")
                }
            },
            detail: {
                DetailsView(projectSelection: $projectSelection, sectionSelection: $sectionSelection, datasetsSelection: $datasetsSelection)
            }
        )
        #if os(macOS)
        .onDeleteCommand(perform: deleteItem)
        #endif
        .alert(isPresented: $errorHandler.showError, error: errorHandler.currentError) {
            Button("OK") {
                errorHandler.popError()
            }
        }
        .onAppear {
            columnVisibility = .all
        }
        .sheet(isPresented: $adaptor.showConnectSheet) {
            VStack {
                ClientConfig(maxRows: adaptor.config?.maxRows ?? 0, minPeriod: adaptor.config?.minPeriod ?? 0)
                    .padding()
            }
        }
    }

    private func deleteItem() {
        if let selection = projectSelection {
            projectSelection = nil
            sectionSelection = nil
            deleteMode = true
            withAnimation {
                StoreUtils(container: container).deleteProject(selection) { error in
                    if let error {
                        errorHandler.pushError(AppError(fromNSError: error))
                    }
                    deleteMode = false
                }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView(projectSelection: .constant(nil))
            .environment(\.persistentContainer, Store.preview.container)
            .environment(\.managedObjectContext, Store.preview.container.viewContext)
            .environmentObject(ErrorHandler())
            .environmentObject(NetworkAdaptor(errorHandler: ErrorHandler(), container: Store.preview.container, progressList: ProgressList()))
    }
}
