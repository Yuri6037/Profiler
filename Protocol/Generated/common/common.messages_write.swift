import Foundation;
import BP3DProto;

extension CommonLocation: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.NullTerminatedString<B>.write(input: input.modulePath, to: &out);
        try BP3DProto.NullTerminatedString<B>.write(input: input.file, to: &out);
        try BP3DProto.ValueLE<B, UInt32>.write(input: input.line, to: &out);

    }
}

extension CommonField: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.NullTerminatedString<B>.write(input: input.name, to: &out);
        try ValueHeader.write(input: input.header, to: &out);
        try CommonValue.write(input: input.value, header: input.header, to: &out);

    }
}
