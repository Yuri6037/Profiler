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
import NIO
import BP3DProto

extension ByteBuffer : BP3DProto.Buffer {
    public subscript(index: ClosedRange<Int>) -> NIOCore.ByteBuffer {
        self.getSlice(at: index.lowerBound, length: index.count - 1)!
    }

    public subscript(index: PartialRangeFrom<Int>) -> NIOCore.ByteBuffer {
        self.getSlice(at: index.lowerBound, length: self.readableBytes - index.lowerBound)!
    }

    public subscript(index: PartialRangeThrough<Int>) -> NIOCore.ByteBuffer {
        self.getSlice(at: self.readerIndex, length: index.upperBound)!
    }

    public subscript(index: Int) -> UInt8 {
        self.withUnsafeReadableBytes { ptr in
            ptr.load(fromByteOffset: index, as: UInt8.self)
        }
    }

    public var size: Int {
        self.readableBytes
    }
    
    public func toData() -> Data {
        self.withUnsafeReadableBytes { ptr in
            Data(ptr)
        }
    }
}
