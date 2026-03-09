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
import Foundation
import SwiftString
import SwiftUI

@MainActor
class NodeFilters: ObservableObject {
    enum Order {
        case insertion
        case minimum
        case maximum
    }
    
    enum Distribution {
        case even
        case nFirst
        case nLast
    }
    
    @Published private var _order: Order = .insertion
    @Published private var _distribution: Distribution = .even
    @Published private var _text: String = ""

    var order: Order {
        get { self._order } set { Task { self._order = newValue } }
    }

    var distribution: Distribution {
        get { self._distribution } set { Task { self._distribution = newValue } }
    }

    var text: String {
        get { self._text } set { Task { self._text = newValue } }
    }

    private var _lastUpdate: Date = .init()
    
    func updateTextFilter(_: String, action: @escaping () -> Void) {
        _lastUpdate = Date()
        DispatchQueue.main.schedule(after: .init(.now().advanced(by: .seconds(2)))) {
            if Date() - self._lastUpdate >= 1 {
                action()
            }
        }
    }
    
    func getSortDescriptors() -> [NSSortDescriptor] {
        switch order {
        case .insertion:
            if distribution == .nLast {
                return [NSSortDescriptor(keyPath: \ProfilerRecord1.order, ascending: false)]
            } else {
                return [NSSortDescriptor(keyPath: \ProfilerRecord1.order, ascending: true)]
            }
        case .minimum:
            if distribution == .nLast {
                return [
                    NSSortDescriptor(keyPath: \ProfilerRecord1.time, ascending: false),
                ]
            } else {
                return [
                    NSSortDescriptor(keyPath: \ProfilerRecord1.time, ascending: true),
                ]
            }
        case .maximum:
            if distribution == .nLast {
                return [
                    NSSortDescriptor(keyPath: \ProfilerRecord1.time, ascending: true),
                ]
            } else {
                return [
                    NSSortDescriptor(keyPath: \ProfilerRecord1.time, ascending: false),
                ]
            }
        }
    }
    
    func parseTextFilter(text: String) -> [NSPredicate] {
        var text = text
        var predicates: [NSPredicate] = []
        if text.count > 1 {
            if text.starts(with: "message") {
                let id = text.index(of: "=")
                if id != -1 {
                    text = text[safe: id + 1 ... 999_999]
                    text.trimPrefix(while: { ch in ch == " " || ch == "\t" })
                    predicates.append(NSPredicate(format: "message CONTAINS[cd] %@", text))
                }
            } else {
                let vars = text.split(",")
                for v in vars {
                    var v = v
                    let id = v.index(of: " = ")
                    if id == -1 {
                        v = v.replacing(" = ", with: "=")
                    }
                    predicates.append(NSPredicate(format: "ANY variables.data =[cd] %@", v))
                }
            }
        }
        return predicates
    }
    
    func getPredicate(section: NSManagedObject, datasets: [NSManagedObject]) -> NSPredicate {
        var predicates = [NSPredicate(format: "node.section=%@", section)]
        if !datasets.isEmpty {
            var predicates1: [NSPredicate] = []
            for dataset in datasets {
                predicates1.append(NSPredicate(format: "dataset=%@", dataset))
            }
            predicates.append(NSCompoundPredicate(orPredicateWithSubpredicates: predicates1))
        }
        predicates.append(contentsOf: parseTextFilter(text: text))
        return NSCompoundPredicate(andPredicateWithSubpredicates: predicates)
    }
    
    func getPredicate(size: Int, maxSize: Int, section: NSManagedObject, datasets: [NSManagedObject]) -> NSPredicate {
        var predicates = [NSPredicate(format: "node.section=%@", section)]
        if !datasets.isEmpty {
            var predicates1: [NSPredicate] = []
            for dataset in datasets {
                predicates1.append(NSPredicate(format: "dataset=%@", dataset))
            }
            predicates.append(NSCompoundPredicate(orPredicateWithSubpredicates: predicates1))
        }
        predicates.append(contentsOf: parseTextFilter(text: text))
        if distribution == .even && size > maxSize {
            // Compute how many times to halve the rows in order to be under 20K
            var halves = size / maxSize // Approach the target.
            if size / halves > maxSize { // If we're one step too far
                halves += 1
            }
            predicates.append(NSPredicate(format: "modulus:by:(order, %d) == 0", halves))
        }
        return NSCompoundPredicate(andPredicateWithSubpredicates: predicates)
    }    
}
