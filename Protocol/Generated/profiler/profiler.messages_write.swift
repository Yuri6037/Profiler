import Foundation;
import BP3DProto;

extension ProfilerRecord: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try ProfilerRecordHeader.write(input: input.header, to: &out);
        try BP3DProto.SizedList<B, BP3DProto.ValueLE<B, UInt8>, BP3DProto.ValueLE<B, UInt16>, CommonField<B>>.write(input: input.fields, to: &out);

    }
}

extension ProfilerDataset: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.List<B, BP3DProto.ValueLE<B, UInt32>, ProfilerRecord<B>>.write(input: input.records, to: &out);

    }
}

extension ProfilerSection: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.NullTerminatedString<B>.write(input: input.name, to: &out);
        try CommonLocation.write(input: input.location, to: &out);
        try ProfilerSectionHeader.write(input: input.header, to: &out);

    }
}
