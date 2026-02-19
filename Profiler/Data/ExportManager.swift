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

import UniformTypeIdentifiers
import Foundation
import CoreData
import BPXEdit

class ExportManager: ObservableObject {
    private let container: NSPersistentContainer;
    private let errorHandler: ErrorHandler;
    private let progressList: ProgressList;
    @Published var isRunning = false;
    @Published var showExportDialog = false;
    @Published var showImportDialog = false;
    @Published var dialogText = "";
    @Published var url: URL? = nil;
    @Published var fileType: UTType = .json;

    init(container: NSPersistentContainer, errorHandler: ErrorHandler, progressList: ProgressList) {
        self.container = container;
        self.errorHandler = errorHandler;
        self.progressList = progressList;
    }

    private func showDocumentDialog(type: UTType, export: URL? = nil) {
        self.fileType = type;
        if export != nil {
            url = export;
            DispatchQueue.main.async {
                self.showExportDialog = true;
                self.showImportDialog = false;
            }
        } else {
            showImportDialog = true;
            showExportDialog = false;
        }
    }

    private func handleOnFinish<T>(_ data: T?, error: NSError?, callback: (T) throws -> Void) {
        DispatchQueue.main.async {
            self.isRunning = false;
        }
        if let data {
            do {
                if error == nil {
                    try callback(data);
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorHandler.pushError(AppError(fromError: error))
                }
            }
        }
        if let error {
            DispatchQueue.main.async {
                self.errorHandler.pushError(AppError(fromNSError: error))
                self.progressList.array.removeAll()
            }
        }
    }
    
    func saveExport(to: URL) {
#if os(macOS)
        if let url {
            do {
                try FileUtils.copy(from: url, to: to)
            } catch {
                errorHandler.pushError(AppError(fromError: error))
            }
        } else {
            errorHandler.pushError(AppError(description: "Cannot save NULL export"))
        }
#endif
    }

    func exportJson(_ project: Project1? = nil) {
        if let proj = project {
            let name = proj.wName + "_" + proj.wTimestamp.toISO8601().replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: ":", with: "_").replacingOccurrences(of: "-", with: "_") + ".bpx"
            do {
                let path = try FileUtils.getDataDirectory().appendingPathComponent(name)
                if FileUtils.exists(url: path) {
                    //The file already exists so return early...
                    self.showDocumentDialog(type: UTType("com.github.bp3d.profiler.project")!, export: path)
                    return
                }
            } catch {
            }
            dialogText = "Exporting project " + proj.wAppName + " - " + proj.wName + "..."
            isRunning = true;
            StoreUtils(container: container).exportJson(proj, progressList: progressList, onFinish: {
                self.handleOnFinish($0, error: $1) { data in
                    let path = try FileUtils.getDataDirectory().appendingPathComponent(name)
                    var hdr = BPXMainHeader();
                    hdr.version = 2;
                    hdr.type = 0x44; //Stupid broken swift language CChar not able to represent a c character!!
                    withUnsafeMutablePointer(to: &hdr.type_ext, { ptr in
                        let bound = ptr.withMemoryRebound(to: UInt8.self, capacity: 5) { $0 }
                        "BP3DPROF".utf8.enumerated().forEach { (bound + $0.offset).pointee = $0.element }
                    });
                    let container = try BPXStream.init(fromFile: path.path, create: true).create(compressionThreshold: 0, memoryThreshold: 2000000, mainHeader: hdr);
                    let section = container.createSection(withType: 1, options: [ .checkCRC32, .compressXZ ], compressionThreshold: 200000);
                    try section.write(data);
                    try container.save();
                    DispatchQueue.main.async {
                        self.showDocumentDialog(type: UTType("com.github.bp3d.profiler.project")!, export: path)
                    }
                }
            })
        } else {
            errorHandler.pushError(AppError(description: "Please select a project to export"))
        }
    }

    func importJson(url: URL? = nil) {
        if let url {
            dialogText = "Importing project..."
            isRunning = true;
            do {
                let c = try BPXStream.init(fromFile: url.path, create: false).open();
                if c.mainHeader.type != 0x44 {
                    errorHandler.pushError(AppError(description: "Invalid BPX type"))
                    self.url = nil;
                    self.isRunning = false;
                    return;
                }
                let flag = withUnsafePointer(to: c.mainHeader.type_ext, { ptr in
                    var flag = true;
                    let bound = ptr.withMemoryRebound(to: UInt8.self, capacity: 5) { $0 }
                    "BP3DPROF".utf8.enumerated().forEach {
                        if (bound + $0.offset).pointee != $0.element {
                            flag = false;
                        }
                    }
                    return flag;
                });
                if !flag {
                    errorHandler.pushError(AppError(description: "Invalid BPXD signature"))
                    self.url = nil;
                    self.isRunning = false;
                    return;
                }
                if c.sections.count != 1 {
                    errorHandler.pushError(AppError(description: "Invalid section count"))
                    self.url = nil;
                    self.isRunning = false;
                    return;
                }
                let section = c.sections[0];
                let data = try section.read(section.size);
                StoreUtils(container: container).importJson(data, progressList: progressList, onFinish: {
                    self.handleOnFinish($0, error: $1) { flag in
                        DispatchQueue.main.async {
                            self.url = nil;
                        }
                        if !flag {
                            DispatchQueue.main.async {
                                self.errorHandler.pushError(AppError(description: "The project already already exists!"))
                            }
                        }
                    }
                })
            } catch {
                self.url = nil;
                self.isRunning = false;
                errorHandler.pushError(AppError(fromError: error))
            }
        } else {
            showDocumentDialog(type: UTType("com.github.bp3d.profiler.project")!)
        }
    }
}
