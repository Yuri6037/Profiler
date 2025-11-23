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

public typealias MsgProject = MessageProject<ByteBuffer>;
public typealias MsgProfilerSection = ProfilerSection<ByteBuffer>;
public typealias MsgEventLog = EventLog<ByteBuffer>;
public typealias MsgProfilerSectionUpdate = ProfilerSectionUpdate<ByteBuffer>;
public typealias MsgProfilerDataset = ProfilerDataset<ByteBuffer>;
public typealias MsgServerConfig = ServerConfig<ByteBuffer>;
public typealias MsgSpanCallsite = SpanCallsite<ByteBuffer>;
public typealias MsgSpanEnter = SpanEnter<ByteBuffer>;
public typealias MsgSpanExit = SpanExit<ByteBuffer>;
public typealias MsgSpanRecord = SpanRecord<ByteBuffer>;
public typealias MsgClientRecord = ClientRecord<BP3DProto.DataBuffer>;
public typealias MsgClientConfig = ClientConfig<BP3DProto.DataBuffer>;
public typealias MsgMemoryInfo = CommonMemoryInfo<ByteBuffer>;

public enum Message {
    case project(MsgProject)
    case profilerSectionRegister(MsgProfilerSection)
    case event(MsgEventLog)
    case profilerSectionUpdate(MsgProfilerSectionUpdate)
    case profilerDataset(MsgProfilerDataset)
    case serverConfig(MsgServerConfig)
    case spanCallsiteRegister(MsgSpanCallsite)
    case spanEnter(MsgSpanEnter)
    case spanExit(MsgSpanExit)
    case spanRecord(MsgSpanRecord)
    case memoryInfo(MsgMemoryInfo)
}

protocol MsgFactory {
    static func fromBytes(_ bytes: ByteBuffer) throws -> BP3DProto.Message<any ToMessage>
}

struct MsgWrapper<M: ToMessage>: MsgFactory where M: BP3DProto.FromBytes, M.Buffer == ByteBuffer, M.Output == M {
    public static func fromBytes(_ bytes: ByteBuffer) throws -> BP3DProto.Message<any ToMessage> {
        let data = try M.from(bytes: bytes)
        return .init(size: data.size, data: data.data)
    }
}

public protocol ToMessage {
    func toMessage() -> Message;
}

extension MsgProject: ToMessage {
    public func toMessage() -> Message {
        .project(self)
    }
}

extension MsgProfilerSection: ToMessage {
    public func toMessage() -> Message {
        .profilerSectionRegister(self)
    }
}

extension MsgEventLog: ToMessage {
    public func toMessage() -> Message {
        .event(self)
    }
}

extension MsgProfilerSectionUpdate: ToMessage {
    public func toMessage() -> Message {
        .profilerSectionUpdate(self)
    }
}

extension MsgProfilerDataset: ToMessage {
    public func toMessage() -> Message {
        .profilerDataset(self)
    }
}

extension MsgServerConfig: ToMessage {
    public func toMessage() -> Message {
        .serverConfig(self)
    }
}

extension MsgSpanCallsite: ToMessage {
    public func toMessage() -> Message {
        .spanCallsiteRegister(self)
    }
}

extension MsgSpanEnter: ToMessage {
    public func toMessage() -> Message {
        .spanEnter(self)
    }
}

extension MsgSpanExit: ToMessage {
    public func toMessage() -> Message {
        .spanExit(self)
    }
}

extension MsgSpanRecord: ToMessage {
    public func toMessage() -> Message {
        .spanRecord(self)
    }
}

extension MsgMemoryInfo: ToMessage {
    public func toMessage() -> Message {
        .memoryInfo(self)
    }
}

protocol Writable {
    func write(buffer: inout ByteBuffer) throws
}

extension MsgClientRecord : Writable {
    public func write(buffer: inout ByteBuffer) throws {
        var buf = BP3DProto.DataBuffer(size: SIZE_CLIENT_RECORD);
        try ClientRecord.write(input: self, to: &buf);
        buffer.writeBytes(buf.toData());
    }
}

extension MsgClientConfig : Writable {
    public func write(buffer: inout ByteBuffer) throws {
        var buf = BP3DProto.DataBuffer(size: SIZE_CLIENT_RECORD);
        try ClientConfig.write(input: self, to: &buf);
        buffer.writeBytes(buf.toData());
    }
}

extension CommonField {
    public func toString() -> String {
        "\(self.name)=\(self.value.toString())"
    }
}

extension CommonValue {
    public func toString() -> String {
        switch self {
        case .null:
            return "null"
        case .string(let v):
            return v.data
        case .int8(let v):
            return v.data.formatted()
        case .int16(let v):
            return v.data.formatted()
        case .int32(let v):
            return v.data.formatted()
        case .int64(let v):
            return v.data.formatted()
        case .uInt8(let v):
            return v.data.formatted()
        case .uInt16(let v):
            return v.data.formatted()
        case .uInt32(let v):
            return v.data.formatted()
        case .uInt64(let v):
            return v.data.formatted()
        case .float(let v):
            return v.data.formatted()
        case .double(let v):
            return v.data.formatted()
        case .bool(let v):
            return v.data ? "true" : "false"
        }
    }
}
