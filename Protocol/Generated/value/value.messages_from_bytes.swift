import Foundation;
import BP3DProto;

extension ValueString: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let dataMsg = try BP3DProto.NullTerminatedString<B>.from(bytes: bytes[byteOffset...]);
        byteOffset += dataMsg.size;
        let data = dataMsg.data;

        let _data = ValueString(
            data: data
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}
