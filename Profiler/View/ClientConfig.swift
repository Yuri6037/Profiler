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

struct ClientConfig: View {
    let maxRows: UInt32
    let minPeriod: UInt16
    @EnvironmentObject var adaptor: NetworkAdaptor
    @State var rows: Int
    @State var period: Int
    @State var averagePoints: Int
    @State var enableRecording: Bool
    @State var maxEventLevel: EventLevel

    init(maxRows: UInt32, minPeriod: UInt16) {
        self.minPeriod = minPeriod
        self.maxRows = maxRows
        let defaults = ClientConfigDefaults()
        if defaults.rowsIsDebugServer {
            _rows = .init(initialValue: Int(maxRows))
        } else {
            _rows = .init(initialValue: Int(defaults.rows > maxRows ? Int(maxRows) : defaults.rows))
        }
        if defaults.periodIsDebugServer {
            _period = .init(initialValue: Int(minPeriod))
        } else {
            _period = .init(initialValue: Int(defaults.period < minPeriod ? Int(minPeriod) : defaults.period))
        }
        _enableRecording = .init(initialValue: defaults.enableRecording)
        _averagePoints = .init(initialValue: defaults.averagePoints)
        _maxEventLevel = .init(initialValue: defaults.maxEventLevel)
    }

    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text("Main configuration").bold()
                HStack {
                    Text("Number of points for average:")
                    Spacer()
                    IntPicker(min: 1, max: Int(UInt32.max), value: $averagePoints)
                }
                HStack {
                    Text("Min period (ms):")
                    Spacer()
                    Text(minPeriod.formatted()).bold()
                }
                HStack {
                    Text("Period (ms):")
                    Spacer()
                    IntPicker(min: Int(minPeriod), max: 1000, value: $period)
                }
                HStack {
                    Text("Max level:")
                    Spacer()
                    Picker("", selection: $maxEventLevel) {
                        Text(EventLevel.trace.name).foregroundColor(EventLevel.trace.color).tag(EventLevel.trace)
                        Text(EventLevel.debug.name).foregroundColor(EventLevel.debug.color).tag(EventLevel.debug)
                        Text(EventLevel.info.name).foregroundColor(EventLevel.info.color).tag(EventLevel.info)
                        Text(EventLevel.warn.name).foregroundColor(EventLevel.warn.color).tag(EventLevel.warn)
                        Text(EventLevel.error.name).foregroundColor(EventLevel.error.color).tag(EventLevel.error)
                    }.frame(width: 128)
                }
                Divider()
                Text("Recording configuration").bold()
                HStack {
                    Text("Max rows:")
                    Spacer()
                    Text(maxRows.formatted()).bold()
                }
                HStack {
                    Text("Rows:")
                    Spacer()
                    IntPicker(min: 0, max: Int(maxRows), value: $rows)
                }
                Toggle("Start enabled", isOn: $enableRecording)
            }
            HStack {
                Button("Continue") {
                    let config = MsgClientConfig()
                    config.setMaxAveragePoints(UInt32(averagePoints))
                        .setMaxEventLevel(maxEventLevel)
                        .setPeriod(UInt16(period));
                    config.record.setEnable(enableRecording).setMaxRows(UInt32(rows));
                    adaptor.send(config: config)
                }.keyboardShortcut(.defaultAction)
                Button("Cancel", role: .destructive) {
                    adaptor.disconnect()
                }
            }
        }
    }
}

struct ClientConfig_Previews: PreviewProvider {
    static var previews: some View {
        ClientConfig(maxRows: 1_000_000, minPeriod: 200)
            .environmentObject(NetworkAdaptor(errorHandler: ErrorHandler(), container: Store.preview.container, progressList: ProgressList()))
    }
}
