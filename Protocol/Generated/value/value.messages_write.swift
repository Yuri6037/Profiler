import Foundation;
import BP3DProto;

extension ValueString: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.NullTerminatedString<B>.write(input: input.data, to: &out);

    }
}
