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

struct DetailsView: View {
    @Binding var projectSelection: Project1?;
    @Binding var sectionSelection: ProfilerSection1?;
    @Binding var datasetsSelection: Set<ProfilerDataset1>
    @StateObject private var filters: NodeFilters = .init()

    var body: some View {
        if let section = sectionSelection {
            ProfilerDetails(section: section, datasets: $datasetsSelection)
                .environmentObject(filters)
                .toolbar {
                    Picker("Order", selection: $filters.order) {
                        // Swift is far too broken to see that the context is the Picker!!
                        ToolButton(icon: "square", text: "Keep items in the order of insertion", value: NodeFilters.Order.insertion)
                        ToolButton(icon: "arrow.up.square", text: "Sort from maximum time to minimum time", value: NodeFilters.Order.maximum)
                        ToolButton(icon: "arrow.down.square", text: "Sort from minimum time to maximum time", value: NodeFilters.Order.minimum)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    Spacer()
                    Picker("Distribution", selection: $filters.distribution) {
                        // Swift is far too broken to see that the context is the Picker!!
                        ToolButton(icon: "square.fill.on.square.fill", text: "Pick N items evenly distributed", value: NodeFilters.Distribution.even)
                        ToolButton(icon: "square.and.arrow.up.fill", text: "Pick the first N items", value: NodeFilters.Distribution.nFirst)
                        ToolButton(icon: "square.and.arrow.down.fill", text: "Pick the last N items", value: NodeFilters.Distribution.nLast)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    Spacer()
                }
                .searchable(text: $filters.text)
        } else if let project = projectSelection {
            ProjectOverview(project: project)
        } else {
            Text("Select an item")
        }
    }
}

#Preview {
    DetailsView(projectSelection: .constant(nil), sectionSelection: .constant(nil), datasetsSelection: .constant([]))
}
