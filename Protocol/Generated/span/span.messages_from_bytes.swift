import Foundation;
import BP3DProto;

extension SpanCallsite: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let idMsg = try BP3DProto.ValueLE<B, UInt32>.from(bytes: bytes[byteOffset...]);
        byteOffset += idMsg.size;
        let id = idMsg.data;
        let nameMsg = try BP3DProto.NullTerminatedString<B>.from(bytes: bytes[byteOffset...]);
        byteOffset += nameMsg.size;
        let name = nameMsg.data;
        let locationMsg = try CommonLocation.from(bytes: bytes[byteOffset...]);
        byteOffset += locationMsg.size;
        let location = locationMsg.data;

        let _data = SpanCallsite(
            id: id,
            name: name,
            location: location
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}

extension SpanEnter: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let idMsg = try CommonSpanId.from(bytes: bytes[byteOffset...]);
        byteOffset += idMsg.size;
        let id = idMsg.data;
        let memMsg = try CommonMemoryInfo.from(bytes: bytes[byteOffset...]);
        byteOffset += memMsg.size;
        let mem = memMsg.data;
        let startMsg = try BP3DProto.ValueLE<B, UInt64>.from(bytes: bytes[byteOffset...]);
        byteOffset += startMsg.size;
        let start = startMsg.data;
        let fieldsMsg = try BP3DProto.UnsizedList<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>.from(bytes: bytes[byteOffset...]);
        byteOffset += fieldsMsg.size;
        let fields = fieldsMsg.data;

        let _data = SpanEnter(
            id: id,
            mem: mem,
            start: start,
            fields: fields
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}

extension SpanRecord: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let idMsg = try CommonSpanId.from(bytes: bytes[byteOffset...]);
        byteOffset += idMsg.size;
        let id = idMsg.data;
        let fieldsMsg = try BP3DProto.UnsizedList<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>.from(bytes: bytes[byteOffset...]);
        byteOffset += fieldsMsg.size;
        let fields = fieldsMsg.data;

        let _data = SpanRecord(
            id: id,
            fields: fields
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}
