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

import Protocol
import SwiftUI

struct GeneralSettingsView: View {
    @AppStorage("general.autoNegociate") private var autoNegociate = false
    @AppStorage("general.useMeanInGraph") private var useMeanInGraph = true
    @AppStorage("general.defaultDatasetName") private var defaultDatasetName = "Default"

    var body: some View {
        VStack {
            Toggle("Automatically negociate client config", isOn: $autoNegociate)
            Toggle("Use a mean filter in the overview graph", isOn: $useMeanInGraph)
            HStack {
                Text("Default dataset name")
                Spacer()
                TextField("", text: $defaultDatasetName)
            }
        }
        .padding(20)
    }
}

struct EventLevelChooser: View {
    @Binding var level: Int
    
    var body: some View {
        HStack {
            Text("Max event level:")
            Spacer()
            Picker("", selection: $level) {
                Text(EventLevel.disabled.name)
                    .foregroundColor(EventLevel.disabled.color)
                    .tag(Int(EventLevel.disabled.rawValue))
                Text(EventLevel.none.name)
                    .foregroundColor(EventLevel.none.color)
                    .tag(Int(EventLevel.none.rawValue))
                Text(EventLevel.trace.name)
                    .foregroundColor(EventLevel.trace.color)
                    .tag(Int(EventLevel.trace.rawValue))
                Text(EventLevel.debug.name)
                    .foregroundColor(EventLevel.debug.color)
                    .tag(Int(EventLevel.debug.rawValue))
                Text(EventLevel.info.name)
                    .foregroundColor(EventLevel.info.color)
                    .tag(Int(EventLevel.info.rawValue))
                Text(EventLevel.warn.name)
                    .foregroundColor(EventLevel.warn.color)
                    .tag(Int(EventLevel.warn.rawValue))
                Text(EventLevel.error.name)
                    .foregroundColor(EventLevel.error.color)
                    .tag(Int(EventLevel.error.rawValue))
            }
            .frame(width: 128)
        }
    }
}

struct ProfilerLevelChooser: View {
    @Binding var level: Int
    
    var body: some View {
        HStack {
            Text("Max profiler level:")
            Spacer()
            Picker("", selection: $level) {
                Text(ProfilerLevel.disabled.name)
                    .foregroundColor(ProfilerLevel.disabled.color)
                    .tag(Int(ProfilerLevel.disabled.rawValue))
                Text(ProfilerLevel.none.name)
                    .foregroundColor(ProfilerLevel.none.color)
                    .tag(Int(ProfilerLevel.none.rawValue))
                Text(ProfilerLevel.critical.name)
                    .foregroundColor(ProfilerLevel.critical.color)
                    .tag(Int(ProfilerLevel.critical.rawValue))
                Text(ProfilerLevel.periodic.name)
                    .foregroundColor(ProfilerLevel.periodic.color)
                    .tag(Int(ProfilerLevel.periodic.rawValue))
                Text(ProfilerLevel.event.name)
                    .foregroundColor(ProfilerLevel.event.color)
                    .tag(Int(ProfilerLevel.event.rawValue))
            }
            .frame(width: 128)
        }
    }
}

struct NetworkSettingsView: View {
    @AppStorage("network.maxPointsAverage") private var averagePoints = 100
    @AppStorage("network.period") private var period = 200
    @AppStorage("network.maxEventLevel") private var maxEventLevel = Int(EventLevel.debug.rawValue)
    @AppStorage("network.maxProfilerLevel") private var maxProfilerLevel = Int(ProfilerLevel.critical.rawValue)
    @AppStorage("network.rows") private var rows = 0
    @AppStorage("network.rowsIsDebugServer") private var rowsIsDebugServer = true
    @AppStorage("network.periodIsDebugServer") private var periodIsDebugServer = true
    @AppStorage("network.enableRecording") private var enableRecording = true

    var body: some View {
        VStack {
            Text("Default settings to use to automatically fill the ClientConfig prompt.")
                .fixedSize(horizontal: false, vertical: true)
            Group {
                Text("Main configuration").bold()
                Toggle("Use the server's minimum period", isOn: $periodIsDebugServer)
                HStack {
                    Text("Number of points for average:")
                    Spacer()
                    IntPicker(min: 1, max: Int(UInt32.max), value: $averagePoints)
                }
                HStack {
                    Text("Period (ms):")
                    Spacer()
                    IntPicker(min: Int(1), max: 1000, value: $period)
                }
                EventLevelChooser(level: $maxEventLevel)
                ProfilerLevelChooser(level: $maxProfilerLevel)
            }
            Divider()
            Group {
                Text("Recording configuration").bold()
                Toggle("Start enabled", isOn: $enableRecording)
                Toggle("Use the server's maximum number of rows", isOn: $rowsIsDebugServer)
                HStack {
                    Text("Rows:")
                    Spacer()
                    IntPicker(min: 0, max: Int.max, value: $rows)
                }
            }
        }
        .padding()
    }
}

struct SettingsView: View {
    private enum Tabs: Hashable {
        case general, network
    }

    var body: some View {
        TabView {
            GeneralSettingsView()
                .tabItem {
                    Label("General", systemImage: "gear")
                }
                .tag(Tabs.general)
            NetworkSettingsView()
                .tabItem {
                    Label("Network", systemImage: "app.connected.to.app.below.fill")
                }
                .tag(Tabs.network)
        }
        .padding(20)
        .frame(width: 400, height: 450)
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        NetworkSettingsView()
    }
}
