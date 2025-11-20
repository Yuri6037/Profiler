import Foundation;
import BP3DProto;

extension MessageTarget: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let archMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += archMsg.size;
        let arch = archMsg.data;
        let familyMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += familyMsg.size;
        let family = familyMsg.data;
        let osMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += osMsg.size;
        let os = osMsg.data;

        let _data = MessageTarget(
            arch: arch,
            family: family,
            os: os
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}

extension MessageCpu: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let nameMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += nameMsg.size;
        let name = nameMsg.data;
        let coreCountMsg = try BP3DProto.ValueLE<B, UInt32>.from(bytes: bytes[byteOffset...]);
        byteOffset += coreCountMsg.size;
        let coreCount = coreCountMsg.data;

        let _data = MessageCpu(
            name: name,
            coreCount: coreCount
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}

extension MessageProject: BP3DProto.FromBytes  {
    public typealias Buffer = B;
    public typealias Output = Self;
    public static func from(bytes: B) throws -> BP3DProto.Message<Self> {
        var byteOffset = 0;
        let appNameMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += appNameMsg.size;
        let appName = appNameMsg.data;
        let nameMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += nameMsg.size;
        let name = nameMsg.data;
        let versionMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += versionMsg.size;
        let version = versionMsg.data;
        let targetMsg = try MessageTarget.from(bytes: bytes[byteOffset...]);
        byteOffset += targetMsg.size;
        let target = targetMsg.data;
        let cpuMsg = try BP3DProto.Optional<B, MessageCpu>.from(bytes: bytes[byteOffset...]);
        byteOffset += cpuMsg.size;
        let cpu = cpuMsg.data;
        let cmdLineMsg = try BP3DProto.VarcharString<B, BP3DProto.ValueLE<B, UInt8>>.from(bytes: bytes[byteOffset...]);
        byteOffset += cmdLineMsg.size;
        let cmdLine = cmdLineMsg.data;

        let _data = MessageProject(
            appName: appName,
            name: name,
            version: version,
            target: target,
            cpu: cpu,
            cmdLine: cmdLine
        );
        return BP3DProto.Message(size: byteOffset, data: _data);
    }
}
