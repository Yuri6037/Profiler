import Foundation;
import BP3DProto;

extension MessageTarget: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.arch, to: &out);
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.family, to: &out);
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.os, to: &out);

    }
}

extension MessageCpu: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.name, to: &out);
        try BP3DProto.ValueLE<B, UInt32>.write(input: input.coreCount, to: &out);

    }
}

extension MessageProject: BP3DProto.WriteTo {
    public typealias Input = Self;
    public static func write<B1: BP3DProto.WritableBuffer>(input: Self, to out: inout B1) throws {
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.appName, to: &out);
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.name, to: &out);
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.version, to: &out);
        try MessageTarget.write(input: input.target, to: &out);
        try BP3DProto.Optional<B, MessageCpu>.write(input: input.cpu, to: &out);
        try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.write(input: input.cmdLine, to: &out);

    }
}
