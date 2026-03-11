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

let MAX_UI_ROWS = 20000

struct TimeInfoView: View {
    @Binding var timeInfo: DisplayTimeInfo
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text("Record count").bold()
                Spacer()
                Text(timeInfo.count)
            }
            HStack {
                Text("Min time").bold()
                Spacer()
                Text(timeInfo.minTime)
            }
            HStack {
                Text("Max time").bold()
                Spacer()
                Text(timeInfo.maxTime)
            }
            HStack {
                Text("Average time").bold()
                Spacer()
                Text(timeInfo.averageTime)
            }
            HStack {
                Text("Median time").bold()
                Spacer()
                Text(timeInfo.medianTime)
            }
            HStack {
                Text("Variance").bold()
                Spacer()
                Text(timeInfo.variance)
            }
            HStack {
                Text("Standard deviation").bold()
                Spacer()
                Text(timeInfo.stdDev)
            }
        }
        .padding()
    }
}

struct ProfilerDetailsLargeView: View {
    @EnvironmentObject var filters: NodeFilters
    @Binding var points: [Double]?
    @Binding var records: [DisplayProfilerRecord]?
    @Binding var timeInfo: DisplayTimeInfo
    @Binding var showTimeInfo: Bool
    let computeTimeInfo: () -> Void

    var body: some View {
        VStack {
            if let records {
                ProfilerRecordTable(records: records)
            } else {
                ProgressView()
            }
            if let points {
                if points.count > 0 {
                    ScrollView(.horizontal) {
                        LineChart(width: 2048, height: 256, points: points)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            } else {
                ProgressView()
            }
        }
        .toolbar {
            Picker("Order", selection: $filters.order) {
                // Swift is far too broken to see that the context is the Picker!!
                ToolButton(icon: "square", text: "Keep items in the order of insertion", value: NodeFilters.Order.insertion)
                ToolButton(icon: "arrow.up.square", text: "Sort from maximum time to minimum time", value: NodeFilters.Order.maximum)
                ToolButton(icon: "arrow.down.square", text: "Sort from minimum time to maximum time", value: NodeFilters.Order.minimum)
            }
            .pickerStyle(SegmentedPickerStyle())
            Picker("Distribution", selection: $filters.distribution) {
                // Swift is far too broken to see that the context is the Picker!!
                ToolButton(icon: "square.fill.on.square.fill", text: "Pick N items evenly distributed", value: NodeFilters.Distribution.even)
                ToolButton(icon: "square.and.arrow.up.fill", text: "Pick the first N items", value: NodeFilters.Distribution.nFirst)
                ToolButton(icon: "square.and.arrow.down.fill", text: "Pick the last N items", value: NodeFilters.Distribution.nLast)
            }
            .pickerStyle(SegmentedPickerStyle())
            // Swift is far too broken to see that the context is the Picker!!
            Button(action: { computeTimeInfo() }) {
                ToolButton(icon: "viewfinder", text: "More", value: 0)
            }
            .popover(isPresented: $showTimeInfo) {
                TimeInfoView(timeInfo: $timeInfo)
                    .presentationDetents([.fraction(0.4)])
            }
        }
        .searchable(text: $filters.text)
    }
}

struct ProfilerDetailsSmallView: View {
    @EnvironmentObject var filters: NodeFilters
    @ObservedObject var section: ProfilerSection1
    @Binding var points: [Double]?
    @Binding var records: [DisplayProfilerRecord]?
    @Binding var timeInfo: DisplayTimeInfo
    @Binding var showTimeInfo: Bool
    let computeTimeInfo: () -> Void

    var body: some View {
        TabView {
            Tab("Table", systemImage: "tablecells") {
                if let records {
                    ProfilerRecordTable(records: records)
                } else {
                    ProgressView()
                }
            }
            Tab("Graph", systemImage: "graph.2d") {
                if let points {
                    if points.count > 0 {
                        ScrollView(.horizontal) {
                            LineChart(width: 2048, height: 256, points: points)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                } else {
                    ProgressView()
                }
            }
            Tab("More", systemImage: "viewfinder") {
                VStack {
                    if showTimeInfo {
                        ProfilerSectionInfo(section: section)
                        VStack {
                            Text("Time info").bold()
                            TimeInfoView(timeInfo: $timeInfo)
                        }.padding(50)
                    } else {
                        HStack {
                            ProgressView()
                            Text("Loading...")
                        }
                    }
                }
                .onAppear {
                    computeTimeInfo()
                }
            }
            Tab("Search", systemImage: "gear", role: .search) {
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
                }.padding()
            }
        }
    }
}

struct ProfilerDetails: View {
    @ObservedObject var section: ProfilerSection1
    @Binding var datasets: Set<ProfilerDataset1>
    @EnvironmentObject var errorHandler: ErrorHandler
    @EnvironmentObject var filters: NodeFilters
    @Environment(\.managedObjectContext) var viewContext;
    @Environment(\.persistentContainer) var container: NSPersistentContainer
    @Environment(\.horizontalSizeClass) var sizeClass;
    @State private var points: [Double]?
    @State private var records: [DisplayProfilerRecord]?
    @State private var timeInfo: DisplayTimeInfo = DisplayTimeInfo(minTime: 0, maxTime: 0, averageTime: 0, medianTime: 0, count: 0, variance: 0)
    @State private var showTimeInfo: Bool = false

    private func computeInfo(section: ProfilerSection1) {
        dbFunc(section: section, fetch: { section, datasets, ctx in
            let records: NSFetchRequest<ProfilerRecord1> = ProfilerRecord1.fetchRequest()
            records.sortDescriptors = [NSSortDescriptor(keyPath: \ProfilerRecord1.time, ascending: true)]
            records.predicate = filters.getPredicate(section: section, datasets: datasets)
            return records
        }, handle: { records in
            if records.isEmpty {
                return
            }
            let id = records.count - 1
            let medianHalfIndex = id > 1 ? id / 2 - 1 : 0
            let medianCount = records.count % 2 == 0 ? 2 : 1
            let medianTime: UInt64
            if medianCount == 2 {
                medianTime = (records[medianHalfIndex].wTimeU + records[medianHalfIndex + 1].wTimeU) / 2
            } else {
                medianTime = records[medianHalfIndex].wTimeU
            }
            var averageTime: UInt64 = 0
            for record in records {
                averageTime += record.wTimeU
            }
            averageTime /= UInt64(records.count)
            var variance: Int64 = 0;
            for record in records {
                variance += (Int64(record.wTimeU) - Int64(averageTime)) * (Int64(record.wTimeU) - Int64(averageTime))
            }
            let variance2 = UInt64(variance) / UInt64(records.count - 1)
            let minTime = records.first!.wTimeU
            let maxTime = records.last!.wTimeU
            let timeInfo = DisplayTimeInfo(minTime: minTime, maxTime: maxTime, averageTime: averageTime, medianTime: medianTime, count: records.count, variance: variance2)
            DispatchQueue.main.async {
                self.timeInfo = timeInfo
                self.showTimeInfo = true
            }
        })
    }

    private func loadRecords(section: ProfilerSection1) {
        records = nil
        dbFunc(section: section, fetch: { section, datasets, ctx in
            let records: NSFetchRequest<ProfilerRecord1> = ProfilerRecord1.fetchRequest()
            records.sortDescriptors = filters.getSortDescriptors()
            records.predicate = filters.getPredicate(section: section, datasets: datasets)
            let size = try ctx.count(for: records)
            records.fetchLimit = MAX_UI_ROWS
            records.predicate = filters.getPredicate(size: size, maxSize: MAX_UI_ROWS, section: section, datasets: datasets)
            return records
        }, handle: { records in
            let records = records.map { DisplayProfilerRecord(fromModel: $0) }
            DispatchQueue.main.async {
                self.records = records
            }
        })
    }

    private func loadPoints(section: ProfilerSection1) {
        if Defaults.bool(forKey: "general.useMeanInGraph") ?? true {
            loadPointsMean(section: section)
        } else {
            loadPointsLowPass(section: section)
        }
    }

    private func loadPointsLowPass(section: ProfilerSection1) {
        points = nil
        dbFunc(section: section, fetch: { section, datasets, ctx in
            let records: NSFetchRequest<ProfilerRecord1> = ProfilerRecord1.fetchRequest()
            records.sortDescriptors = filters.getSortDescriptors()
            records.predicate = filters.getPredicate(section: section, datasets: datasets)
            let size = try ctx.count(for: records)
            records.fetchLimit = 1500
            records.predicate = filters.getPredicate(size: size, maxSize: 1500, section: section, datasets: datasets)
            return records
        }, handle: { records in
            let points = records.map(\.wTime.seconds)
            DispatchQueue.main.async {
                self.points = points
            }
        })
    }

    private func loadPointsMean(section: ProfilerSection1) {
        points = nil
        dbFunc(section: section, fetch: { section, datasets, ctx in
            let records: NSFetchRequest<ProfilerRecord1> = ProfilerRecord1.fetchRequest()
            records.sortDescriptors = filters.getSortDescriptors()
            records.predicate = filters.getPredicate(section: section, datasets: datasets)
            return records
        }, handle: { records in
            if records.count <= 1500 {
                let points = records.map(\.wTime.seconds)
                DispatchQueue.main.async {
                    self.points = points
                }
                return
            }
            let samples = UInt(records.count) / 1500;
            var points: [Float64] = []
            var average = 0.0
            var count = 0
            for v in records {
                count += 1
                average += v.wTime.seconds
                if count >= samples {
                    points.append(average / Float64(count))
                    count = 0;
                    average = 0.0
                }
            }
            if count > 0 {
                points.append(average / Float64(count))
            }
            DispatchQueue.main.async {
                self.points = points
            }
        })
    }

    private func dbFunc<T>(section: ProfilerSection1, fetch: @escaping (NSManagedObject, [NSManagedObject], NSManagedObjectContext) throws -> NSFetchRequest<T>, handle: @escaping ([T]) -> Void) {
        let nodeId = section.objectID
        let datasetIds = datasets.map { v in v.objectID }
        container.performBackgroundTask { ctx in
            let datasets = datasetIds.map { v in ctx.object(with: v) }
            let node = ctx.object(with: nodeId)
            do {
                let req = try fetch(node, datasets, ctx)
                let data = try ctx.fetch(req)
                handle(data)
            } catch {
                DispatchQueue.main.async {
                    errorHandler.pushError(AppError(fromNSError: error as NSError))
                }
            }
        }
    }

    private func loadData(section: ProfilerSection1) {
        loadRecords(section: section)
        loadPoints(section: section)
    }

    var body: some View {
        GeometryReader { g in
            if g.size.width > 600 {
                ProfilerDetailsLargeView(points: $points, records: $records, timeInfo: $timeInfo, showTimeInfo: $showTimeInfo, computeTimeInfo: { computeInfo(section: section) })
            } else {
                ProfilerDetailsSmallView(section: section, points: $points, records: $records, timeInfo: $timeInfo, showTimeInfo: $showTimeInfo, computeTimeInfo: { computeInfo(section: section) })
            }
        }
        .onAppear { loadData(section: section) }
        .onChange(of: section) { loadData(section: section) }
        .onChange(of: datasets) { loadData(section: section) }
        .onChange(of: filters.distribution) { loadData(section: section) }
        .onChange(of: filters.order) { loadData(section: section) }
        .onChange(of: filters.text) { filters.updateTextFilter(filters.text) { loadData(section: section) } }
    }
}

#Preview {
    ProfilerDetails(section: Store.preview.newSample(), datasets: .constant([]))
        .environment(\.persistentContainer, Store.preview.container)
        .environment(\.managedObjectContext, Store.preview.container.viewContext)
        .environmentObject(ErrorHandler())
        .environmentObject(NodeFilters())
        .frame(maxWidth: .infinity, maxHeight: .infinity)
}
