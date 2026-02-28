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
import SwiftUI

struct ProjectDetails: View {
    @ObservedObject var project: Project1

    @Binding var nodeSelection: Node?
    @Binding var datasets: Set<ProfilerDataset1>
    @State private var nodes: [Node]

    @State var showInfoSheet = false

    @FetchRequest var datasetList: FetchedResults<ProfilerDataset1>

    @Environment(\.horizontalSizeClass) var sizeClass;

    init(project: Project1, nodeSelection: Binding<Node?>, datasets: Binding<Set<ProfilerDataset1>>) {
        self.project = project
        _datasets = datasets
        _nodeSelection = nodeSelection
        let datasetReq: NSFetchRequest<ProfilerDataset1> = ProfilerDataset1.fetchRequest()
        datasetReq.sortDescriptors = [NSSortDescriptor(keyPath: \ProfilerDataset1.timestamp, ascending: true)]
        datasetReq.predicate = NSPredicate(format: "project=%@", project)
        datasetReq.fetchLimit = MAX_UI_ROWS
        _datasetList = FetchRequest(fetchRequest: datasetReq)
        nodes = Node.fromProject(project)
    }

    var body: some View {
        GeometryReader { g in
            VStack {
                if g.size.width > 500 && sizeClass == .regular {
                    HStack {
                        ProjectInfo(project: project)
                        if let node = nodeSelection {
                            Spacer()
                            ProjectNodeInfo(node: node)
                        }
                    }.padding(.horizontal).padding(.top)
                } else {
                    VStack {
                        Button(action: { showInfoSheet = true }) {
                            ToolButton(icon: "viewfinder", text: "More", value: 0)
                            Text("More")
                        }
                        .popover(isPresented: $showInfoSheet) {
                            VStack {
                                HStack {
                                    ProjectInfo(project: project)
                                    if let node = nodeSelection {
                                        Spacer()
                                        ProjectNodeInfo(node: node)
                                    }
                                }.padding()
                                Button(action: { showInfoSheet = false }) {
                                    Text("OK")
                                }
                            }.padding()
                                .presentationDetents([.fraction(0.4)])
                        }
                    }.padding(.horizontal).padding(.top)
                }
                if let cmdline = project.wCommandLine {
                    Divider()
                    VStack {
                        Text("Command Line").bold()
                        Text(cmdline)
                    }.padding()
                }
                Divider()
                List(selection: $nodeSelection) {
                    NavigationLink(destination: { ProjectOverview(project: project) }) {
                        ToolButton(icon: "filemenu.and.cursorarrow", text: "Project Overview", value: 0)
                        Text("Project Overview")
                    }
                    NavigationLink(destination: { MemoryStats(project: project) }) {
                        ToolButton(icon: "memorychip", text: "Memory Stats", value: 0)
                        Text("Memory Stats")
                    }
                    NavigationLink(destination: { LogDetails(project: project) }) {
                        ToolButton(icon: "filemenu.and.selection", text: "Logs", value: 0)
                        Text("Logs")
                    }
                    NavigationLink(destination: { TimelineView(datasets: $datasets) }) {
                        ToolButton(icon: "filemenu.and.selection", text: "Timeline", value: 0)
                        Text("Timeline")
                    }
                    OutlineGroup(nodes, children: \.children) { item in
                        NavigationLink(value: item) {
                            ToolButton(icon: item.icon, text: item.name, value: 0)
                            Text(item.name)
                        }
                    }
                }
                GeometryReader { g in
                    ScrollView {
                        ForEach(datasetList.sorted(by: { $1.wTimestamp > $0.wTimestamp })) { item in
                            DatasetDashboard(
                                dataset: item,
                                onChecked: { datasets.insert(item) },
                                onUnchecked: { datasets.remove(item) },
                                checked: datasets.contains(item),
                                isLarge: g.size.width > 500
                            )
                        }
                    }
                }
                .frame(maxHeight: g.size.height / 4.5)
            }
        }
        .onChange(of: project) {
            nodes = Node.fromProject(project)
        }
    }
}

struct ProjectDetails_Previews: PreviewProvider {
    static var previews: some View {
        ProjectDetails(project: Store.preview.newSample(), nodeSelection: .constant(ProfilerNode(section: Store.preview.newSample())), datasets: .constant([]))
    }
}
