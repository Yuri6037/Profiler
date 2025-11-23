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

import Foundation
import NIO
import BP3DProto

enum MessageRegistry {
    private static var map: [MessageType: MsgFactory.Type] = [
        MessageType.project: MsgWrapper<MsgProject>.self,
        MessageType.profilerSectionRegister: MsgWrapper<MsgProfilerSection>.self,
        MessageType.event: MsgWrapper<MsgEventLog>.self,
        MessageType.profilerSectionUpdate: MsgWrapper<MsgProfilerSectionUpdate>.self,
        MessageType.profilerDataset: MsgWrapper<MsgProfilerDataset>.self,
        MessageType.serverConfig: MsgWrapper<MsgServerConfig>.self,
        MessageType.spanCallsiteRegister: MsgWrapper<MsgSpanCallsite>.self,
        MessageType.spanEnter: MsgWrapper<MsgSpanEnter>.self,
        MessageType.spanExit: MsgWrapper<MsgSpanExit>.self,
        MessageType.spanRecord: MsgWrapper<MsgSpanRecord>.self,
        MessageType.memoryInfo: MsgWrapper<MsgMemoryInfo>.self
    ]

    public static func read(type: MessageType, buffer: inout ByteBuffer) throws -> Message? {
        guard let ty = map[type] else { return nil }
        let msg = try ty.fromBytes(buffer);
        return msg.data.toMessage()
    }
}
