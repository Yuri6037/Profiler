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

import CoreData
import SwiftUI

struct TimelineView: View {
    @Binding var datasets: Set<ProfilerDataset1>
    @Environment(\.persistentContainer) var container: NSPersistentContainer
    @EnvironmentObject var errorHandler: ErrorHandler
    @StateObject var filters: NodeFilters = .init()
    @State private var points: TimeChartData = TimeChartData(data: [], maxEnd: 0)

    private func loadPoints1(_ ctx: NSManagedObjectContext, section: NSManagedObject, builder: inout TimeChartBuilder) {
        let records = dbFunc1(ctx, section: section, fetch: { section, ctx in
            let dataset = ctx.object(with: datasets.first!.objectID);
            let records: NSFetchRequest<ProfilerRecord1> = ProfilerRecord1.fetchRequest()
            records.sortDescriptors = filters.getSortDescriptors()
            records.predicate = filters.getPredicate(section: section, datasets: [dataset])
            let size = try ctx.count(for: records)
            records.fetchLimit = MAX_UI_ROWS
            records.predicate = filters.getPredicate(size: size, maxSize: MAX_UI_ROWS, section: section, datasets: [dataset])
            return records
        });
        for rec in records {
            builder.add(TimeChartElement(name: rec.node?.wPath ?? "Unknown", start: rec.wStart, end: rec.wEnd, slot: Int(rec.node?.wSection.wOrder ?? 0)))
        }
    }

    private func dbFunc1<T>(_ ctx: NSManagedObjectContext, section: NSManagedObject, fetch: @escaping (NSManagedObject, NSManagedObjectContext) throws -> NSFetchRequest<T>) -> [T] {
        do {
            let req = try fetch(section, ctx)
            let data = try ctx.fetch(req)
            return data
        } catch {
            DispatchQueue.main.async {
                errorHandler.pushError(AppError(fromNSError: error as NSError))
            }
        }
        return []
    }

    private func loadData() {
        if datasets.isEmpty {
            return
        }
        let sections = datasets.first!.wNodes.map { $0.wSection.objectID };
        container.performBackgroundTask { ctx in
            var builder = TimeChartBuilder();
            for sectionId in sections {
                self.loadPoints1(ctx, section: ctx.object(with: sectionId), builder: &builder);
            }
            DispatchQueue.main.async {
                points = builder.finish()
            }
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
                if !points.data.isEmpty {
                    TimeChart(width: 2048, height: 256, barHeight: 20, data: points)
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
