import Foundation;
import BP3DProto;

extension EventLog: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let headerMsg = try EventHeader.from(bytes: bytes[byteOffset...]);
        byteOffset += headerMsg.size;
        let header = headerMsg.data;
        let locationMsg = try CommonLocation.from(bytes: bytes[byteOffset...]);
        byteOffset += locationMsg.size;
        let location = locationMsg.data;
        let fieldsMsg = try BP3DProto.SizedList<B, BP3DProto.ValueLE<B, UInt8>, BP3DProto.ValueLE<B, UInt16>, CommonField<B>>.from(bytes: bytes[byteOffset...]);
        byteOffset += fieldsMsg.size;
        let fields = fieldsMsg.data;

        let _data = EventLog(
            header: header,
            location: location,
            fields: fields
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}
