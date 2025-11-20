import Foundation;
import BP3DProto;

public struct ServerConfig<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ServerRawConfig<T>
    public static var size: Int { 6 }
    public init(_ data: T) {
        self._raw = ServerRawConfig(bin: ServerBinConfig(data: data));
    }
    public var raw: ServerRawConfig<T> {
        return _raw;
    }
    public var bin: ServerBinConfig<T> {
        return _raw.bin;
    }
}
extension ServerConfig<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ServerRawConfig(bin: ServerBinConfig(data: BP3DProto.DataBuffer(size: 6)));
    }
}
public let SIZE_SERVER_CONFIG: Int = 6;
extension ServerConfig: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ServerConfig;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...6].toData());
    }
}
extension ServerConfig: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ServerConfig;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 6 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 6, data: ServerConfig(bytes[...6]));
    }
}
extension ServerConfig where T: BP3DProto.Buffer {
    public var maxRows: UInt32 {
        self._raw.maxRows
    }
    public var minPeriod: UInt16 {
        self._raw.minPeriod
    }

}
extension ServerConfig where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setMaxRows(_ value: UInt32) -> Self {
        self._raw.setMaxRows(value);
        return self;
    }
    @discardableResult
    public func setMinPeriod(_ value: UInt16) -> Self {
        self._raw.setMinPeriod(value);
        return self;
    }

}
/// Definition of the bits layout for Config structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ServerBinConfig<T> {
    var data: T
}
extension ServerBinConfig where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var maxRows: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field min_period: UInt16, little endian (bytes 4..6, bits 0..16).
    ///
    /// 
    public var minPeriod: UInt16 {
        BP3DProto.ByteCodecLE.readAligned(UInt16.self, self.data[4...6])

    }

}
extension ServerBinConfig where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setMaxRows(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field min_period: UInt16, little endian (bytes 4..6, bits 0..16).
    ///
    /// 
    public func setMinPeriod(_ value: UInt16) {
        var buffer = self.data[4...6];
        BP3DProto.ByteCodecLE.writeAligned(UInt16.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Config structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ServerRawConfig<T> {
    var bin: ServerBinConfig<T>
}
extension ServerRawConfig where T: BP3DProto.Buffer {
    /// Raw field accessor for max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var maxRows: UInt32 {
        self.bin.maxRows

    }
    /// Raw field accessor for min_period: UInt16, little endian (bytes 4..6, bits 0..16).
    ///
    /// 
    public var minPeriod: UInt16 {
        self.bin.minPeriod

    }

}
extension ServerRawConfig where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setMaxRows(_ value: UInt32) {
        self.bin.setMaxRows(value);

    }
    /// Raw field setter for min_period: UInt16, little endian (bytes 4..6, bits 0..16).
    ///
    /// 
    public func setMinPeriod(_ value: UInt16) {
        self.bin.setMinPeriod(value);

    }

}
