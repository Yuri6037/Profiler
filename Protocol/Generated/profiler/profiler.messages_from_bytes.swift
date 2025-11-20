import Foundation;
import BP3DProto;

extension ProfilerRecord: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let headerMsg = try ProfilerRecordHeader.from(bytes: bytes[byteOffset...]);
        byteOffset += headerMsg.size;
        let header = headerMsg.data;
        let fieldsMsg = try BP3DProto.SizedList<B, BP3DProto.ValueLE<B, UInt8>, BP3DProto.ValueLE<B, UInt16>, CommonField<B>>.from(bytes: bytes[byteOffset...]);
        byteOffset += fieldsMsg.size;
        let fields = fieldsMsg.data;

        let _data = ProfilerRecord(
            header: header,
            fields: fields
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}

extension ProfilerDataset: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let recordsMsg = try BP3DProto.UnsizedList<B, BP3DProto.ValueLE<B, UInt32>, ProfilerRecord<B>>.from(bytes: bytes[byteOffset...]);
        byteOffset += recordsMsg.size;
        let records = recordsMsg.data;

        let _data = ProfilerDataset(
            records: records
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}

extension ProfilerSection: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let nameMsg = try BP3DProto.NullTerminatedString<B>.from(bytes: bytes[byteOffset...]);
        byteOffset += nameMsg.size;
        let name = nameMsg.data;
        let locationMsg = try CommonLocation.from(bytes: bytes[byteOffset...]);
        byteOffset += locationMsg.size;
        let location = locationMsg.data;
        let headerMsg = try ProfilerSectionHeader.from(bytes: bytes[byteOffset...]);
        byteOffset += headerMsg.size;
        let header = headerMsg.data;

        let _data = ProfilerSection(
            name: name,
            location: location,
            header: header
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}
