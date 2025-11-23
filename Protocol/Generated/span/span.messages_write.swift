import Foundation;
import BP3DProto;

extension SpanCallsite: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.ValueLE<B, UInt32>.write(input: input.id, to: &out);
        try BP3DProto.NullTerminatedString<B>.write(input: input.name, to: &out);
        try CommonLocation.write(input: input.location, to: &out);

    }
}

extension SpanEnter: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try CommonSpanId.write(input: input.id, to: &out);
        try CommonMemoryInfo.write(input: input.mem, to: &out);
        try BP3DProto.ValueLE<B, UInt64>.write(input: input.start, to: &out);
        try BP3DProto.List<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>.write(input: input.fields, to: &out);

    }
}

extension SpanRecord: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try CommonSpanId.write(input: input.id, to: &out);
        try BP3DProto.List<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>.write(input: input.fields, to: &out);

    }
}
