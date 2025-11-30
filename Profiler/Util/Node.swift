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

import Foundation

class Node: Identifiable, Hashable, Equatable {
    let id: UUID = UUID()

    var name: String { "" }
    var icon: String { "document.on.document" }

    var children: [Node]? { nil }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    static func == (lhs: Node, rhs: Node) -> Bool {
        lhs.id == rhs.id
    }

    static func fromProject(_ project: Project1) -> [Node] {
        [PorfilerGroupNode(project: project), TracerGroupNode(project: project)]
    }
}

class PorfilerGroupNode: Node {
    override var name: String { "Profiler" }
    override var children: [Node]? { _children as NSArray as? [Node] }
    override var icon: String { "folder" }

    private var _children: NSMutableArray = []

    init(project: Project1) {
        for v in project.wSections {
            let items = v.wPath.split("/")
            var children: NSMutableArray? = _children
            for i in 0..<items.count-1 {
                if let node = children?.first(where: { ($0 as! Node).name == items[i] }) {
                    let node = (node as! ProfilerNode)
                    if node._children == nil {
                        node._children = NSMutableArray()
                    }
                    children = node._children
                }
            }
            assert(children != nil)
            children?.add(ProfilerNode(section: v))
        }
    }
}

class TracerGroupNode: Node {
    override var name: String { "Tracer" }
    override var children: [Node] { _children }
    override var icon: String { "folder" }

    private var _children: [Node] = []

    init(project: Project1) {
    }
}

class ProfilerNode: Node {
    let section: ProfilerSection1
    override var children: [Node]? { _children as? [Node] }
    override var icon: String { _children == nil ? "document.on.document" : "folder" }

    var _children: NSMutableArray? = nil

    init(section: ProfilerSection1) {
        self.section = section
    }

    override var name: String {
        section.wPath.split("/").last!
    }
}
