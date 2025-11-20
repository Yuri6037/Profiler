import Foundation;
import BP3DProto;

extension CommonLocation: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let modulePathMsg = try BP3DProto.NullTerminatedString<B>.from(bytes: bytes[byteOffset...]);
        byteOffset += modulePathMsg.size;
        let modulePath = modulePathMsg.data;
        let fileMsg = try BP3DProto.NullTerminatedString<B>.from(bytes: bytes[byteOffset...]);
        byteOffset += fileMsg.size;
        let file = fileMsg.data;
        let lineMsg = try BP3DProto.ValueLE<B, UInt32>.from(bytes: bytes[byteOffset...]);
        byteOffset += lineMsg.size;
        let line = lineMsg.data;

        let _data = CommonLocation(
            modulePath: modulePath,
            file: file,
            line: line
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}

extension CommonField: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let nameMsg = try BP3DProto.NullTerminatedString<B>.from(bytes: bytes[byteOffset...]);
        byteOffset += nameMsg.size;
        let name = nameMsg.data;
        let headerMsg = try ValueHeader.from(bytes: bytes[byteOffset...]);
        byteOffset += headerMsg.size;
        let header = headerMsg.data;
        let valueMsg = try CommonValue.from(bytes: bytes[byteOffset...], header: header);
        byteOffset += valueMsg.size;
        let value = valueMsg.data;

        let _data = CommonField(
            name: name,
            header: header,
            value: value
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}
