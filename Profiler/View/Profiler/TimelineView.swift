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

struct TimelineView: View {
    @Binding var datasets: Set<ProfilerDataset1>
    @Environment(\.persistentContainer) var container: NSPersistentContainer
    @EnvironmentObject var errorHandler: ErrorHandler
    @StateObject var filters: NodeFilters = .init()
    @State private var points: [TimeChartElement] = []

    private func loadPoints(section: ProfilerSection1) {
        dbFunc(section: section, fetch: { section, ctx in
            let dataset = ctx.object(with: datasets.first!.objectID);
            let records: NSFetchRequest<ProfilerRecord1> = ProfilerRecord1.fetchRequest()
            records.sortDescriptors = filters.getSortDescriptors()
            records.predicate = filters.getPredicate(section: section, datasets: [dataset])
            let size = try ctx.count(for: records)
            records.fetchLimit = MAX_UI_ROWS
            records.predicate = filters.getPredicate(size: size, maxSize: MAX_UI_ROWS, section: section, datasets: [dataset])
            return records
        }, handle: { records in
            var points: [TimeChartElement] = []
            for rec in records {
                points.append(TimeChartElement(name: rec.node?.wPath ?? "Unknown", start: rec.wStart, end: rec.wEnd, slot: Int(rec.node?.wSection.wOrder ?? 0)))
            }
            DispatchQueue.main.async {
                self.points.append(contentsOf: points)
            }
        })
    }

    private func dbFunc<T>(section: ProfilerSection1, fetch: @escaping (NSManagedObject, NSManagedObjectContext) throws -> NSFetchRequest<T>, handle: @escaping ([T]) -> Void) {
        let nodeId = section.objectID
        container.performBackgroundTask { ctx in
            let node = ctx.object(with: nodeId)
            do {
                let req = try fetch(node, ctx)
                let data = try ctx.fetch(req)
                handle(data)
            } catch {
                DispatchQueue.main.async {
                    errorHandler.pushError(AppError(fromNSError: error as NSError))
                }
            }
        }
    }

    private func loadData() {
        if datasets.isEmpty {
            return
        }
        points = []
        for node in datasets.first!.wNodes {
            self.loadPoints(section: node.wSection)
        }
    }

    var body: some View {
        if datasets.isEmpty {
            Text("Please select a dataset")
        } else {
            VStack {
                Text("Item filters")
                HStack {
                    Text("Order")
                    Picker("", selection: $filters.order) {
                        // Swift is far too broken to see that the context is the Picker!!
                        ToolButton(icon: "square", text: "Keep items in the order of insertion", value: NodeFilters.Order.insertion)
                        ToolButton(icon: "arrow.up.square", text: "Sort from maximum time to minimum time", value: NodeFilters.Order.maximum)
                        ToolButton(icon: "arrow.down.square", text: "Sort from minimum time to maximum time", value: NodeFilters.Order.minimum)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                HStack {
                    Text("Distribution")
                    Picker("", selection: $filters.distribution) {
                        // Swift is far too broken to see that the context is the Picker!!
                        ToolButton(icon: "square.fill.on.square.fill", text: "Pick N items evenly distributed", value: NodeFilters.Distribution.even)
                        ToolButton(icon: "square.and.arrow.up.fill", text: "Pick the first N items", value: NodeFilters.Distribution.nFirst)
                        ToolButton(icon: "square.and.arrow.down.fill", text: "Pick the last N items", value: NodeFilters.Distribution.nLast)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                Text("Variables filter")
                TextField("Variables...", text: $filters.text)
                Divider()
                if !points.isEmpty {
                    ScrollView(.horizontal) {
                        TimeChart(width: 2048, height: 256, barHeight: 20, data: points)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ProgressView()
                }
            }.padding()
            .onChange(of: datasets) { loadData() }
            .onChange(of: filters.distribution) { loadData() }
            .onChange(of: filters.order) { loadData() }
            .onChange(of: filters.text) { filters.updateTextFilter(filters.text) { loadData() } }
            .onAppear() { loadData() }
        }
    }
}
