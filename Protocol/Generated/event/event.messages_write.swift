import Foundation;
import BP3DProto;

extension EventLog: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try EventHeader.write(input: input.header, to: &out);
        try CommonLocation.write(input: input.location, to: &out);
        try BP3DProto.SizedList<B, BP3DProto.ValueLE<B, UInt8>, BP3DProto.ValueLE<B, UInt16>, CommonField<B>>.write(input: input.fields, to: &out);

    }
}
