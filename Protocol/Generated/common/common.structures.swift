import Foundation;
import BP3DProto;

public struct CommonSpanId<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: CommonRawSpanId<T>
    public static var size: Int { 8 }
    public init(_ data: T) {
        self._raw = CommonRawSpanId(bin: CommonBinSpanId(data: data));
    }
    public var raw: CommonRawSpanId<T> {
        return _raw;
    }
    public var bin: CommonBinSpanId<T> {
        return _raw.bin;
    }
}
extension CommonSpanId<BP3DProto.DataBuffer> {
    public init() {
        self._raw = CommonRawSpanId(bin: CommonBinSpanId(data: BP3DProto.DataBuffer(size: 8)));
    }
}
public let SIZE_COMMON_SPAN_ID: Int = 8;
extension CommonSpanId: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = CommonSpanId;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...8].toData());
    }
}
extension CommonSpanId: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = CommonSpanId;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 8 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 8, data: CommonSpanId(bytes[...8]));
    }
}
extension CommonSpanId where T: BP3DProto.Buffer {
    public var callsite: UInt32 {
        self._raw.callsite
    }
    public var instance: UInt32 {
        self._raw.instance
    }

}
extension CommonSpanId where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setCallsite(_ value: UInt32) -> Self {
        self._raw.setCallsite(value);
        return self;
    }
    @discardableResult
    public func setInstance(_ value: UInt32) -> Self {
        self._raw.setInstance(value);
        return self;
    }

}
/// Definition of the bits layout for SpanId structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct CommonBinSpanId<T> {
    var data: T
}
extension CommonBinSpanId where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field callsite: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var callsite: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field instance: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public var instance: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[4...8])

    }

}
extension CommonBinSpanId where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field callsite: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setCallsite(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field instance: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public func setInstance(_ value: UInt32) {
        var buffer = self.data[4...8];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for SpanId structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct CommonRawSpanId<T> {
    var bin: CommonBinSpanId<T>
}
extension CommonRawSpanId where T: BP3DProto.Buffer {
    /// Raw field accessor for callsite: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var callsite: UInt32 {
        self.bin.callsite

    }
    /// Raw field accessor for instance: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public var instance: UInt32 {
        self.bin.instance

    }

}
extension CommonRawSpanId where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for callsite: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setCallsite(_ value: UInt32) {
        self.bin.setCallsite(value);

    }
    /// Raw field setter for instance: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public func setInstance(_ value: UInt32) {
        self.bin.setInstance(value);

    }

}

public struct CommonDuration<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: CommonRawDuration<T>
    public static var size: Int { 8 }
    public init(_ data: T) {
        self._raw = CommonRawDuration(bin: CommonBinDuration(data: data));
    }
    public var raw: CommonRawDuration<T> {
        return _raw;
    }
    public var bin: CommonBinDuration<T> {
        return _raw.bin;
    }
}
extension CommonDuration<BP3DProto.DataBuffer> {
    public init() {
        self._raw = CommonRawDuration(bin: CommonBinDuration(data: BP3DProto.DataBuffer(size: 8)));
    }
}
public let SIZE_COMMON_DURATION: Int = 8;
extension CommonDuration: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = CommonDuration;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...8].toData());
    }
}
extension CommonDuration: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = CommonDuration;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 8 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 8, data: CommonDuration(bytes[...8]));
    }
}
extension CommonDuration where T: BP3DProto.Buffer {
    public var seconds: UInt32 {
        self._raw.seconds
    }
    public var nanoSeconds: UInt32 {
        self._raw.nanoSeconds
    }

}
extension CommonDuration where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setSeconds(_ value: UInt32) -> Self {
        self._raw.setSeconds(value);
        return self;
    }
    @discardableResult
    public func setNanoSeconds(_ value: UInt32) -> Self {
        self._raw.setNanoSeconds(value);
        return self;
    }

}
/// Definition of the bits layout for Duration structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct CommonBinDuration<T> {
    var data: T
}
extension CommonBinDuration where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field seconds: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var seconds: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field nano_seconds: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public var nanoSeconds: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[4...8])

    }

}
extension CommonBinDuration where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field seconds: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setSeconds(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field nano_seconds: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public func setNanoSeconds(_ value: UInt32) {
        var buffer = self.data[4...8];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Duration structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct CommonRawDuration<T> {
    var bin: CommonBinDuration<T>
}
extension CommonRawDuration where T: BP3DProto.Buffer {
    /// Raw field accessor for seconds: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var seconds: UInt32 {
        self.bin.seconds

    }
    /// Raw field accessor for nano_seconds: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public var nanoSeconds: UInt32 {
        self.bin.nanoSeconds

    }

}
extension CommonRawDuration where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for seconds: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setSeconds(_ value: UInt32) {
        self.bin.setSeconds(value);

    }
    /// Raw field setter for nano_seconds: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public func setNanoSeconds(_ value: UInt32) {
        self.bin.setNanoSeconds(value);

    }

}

public struct CommonMemoryInfo<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: CommonRawMemoryInfo<T>
    public static var size: Int { 32 }
    public init(_ data: T) {
        self._raw = CommonRawMemoryInfo(bin: CommonBinMemoryInfo(data: data));
    }
    public var raw: CommonRawMemoryInfo<T> {
        return _raw;
    }
    public var bin: CommonBinMemoryInfo<T> {
        return _raw.bin;
    }
}
extension CommonMemoryInfo<BP3DProto.DataBuffer> {
    public init() {
        self._raw = CommonRawMemoryInfo(bin: CommonBinMemoryInfo(data: BP3DProto.DataBuffer(size: 32)));
    }
}
public let SIZE_COMMON_MEMORY_INFO: Int = 32;
extension CommonMemoryInfo: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = CommonMemoryInfo;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...32].toData());
    }
}
extension CommonMemoryInfo: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = CommonMemoryInfo;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 32 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 32, data: CommonMemoryInfo(bytes[...32]));
    }
}
extension CommonMemoryInfo where T: BP3DProto.Buffer {
    public var allocCount: UInt64 {
        self._raw.allocCount
    }
    public var deallocCount: UInt64 {
        self._raw.deallocCount
    }
    public var allocBytes: UInt64 {
        self._raw.allocBytes
    }
    public var deallocBytes: UInt64 {
        self._raw.deallocBytes
    }

}
extension CommonMemoryInfo where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setAllocCount(_ value: UInt64) -> Self {
        self._raw.setAllocCount(value);
        return self;
    }
    @discardableResult
    public func setDeallocCount(_ value: UInt64) -> Self {
        self._raw.setDeallocCount(value);
        return self;
    }
    @discardableResult
    public func setAllocBytes(_ value: UInt64) -> Self {
        self._raw.setAllocBytes(value);
        return self;
    }
    @discardableResult
    public func setDeallocBytes(_ value: UInt64) -> Self {
        self._raw.setDeallocBytes(value);
        return self;
    }

}
/// Definition of the bits layout for MemoryInfo structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct CommonBinMemoryInfo<T> {
    var data: T
}
extension CommonBinMemoryInfo where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field alloc_count: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var allocCount: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[0...8])

    }
    /// Bit pattern accessor for field dealloc_count: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// 
    public var deallocCount: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[8...16])

    }
    /// Bit pattern accessor for field alloc_bytes: UInt64, little endian (bytes 16..24, bits 0..64).
    ///
    /// 
    public var allocBytes: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[16...24])

    }
    /// Bit pattern accessor for field dealloc_bytes: UInt64, little endian (bytes 24..32, bits 0..64).
    ///
    /// 
    public var deallocBytes: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[24...32])

    }

}
extension CommonBinMemoryInfo where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field alloc_count: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setAllocCount(_ value: UInt64) {
        var buffer = self.data[0...8];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }
    /// Bit pattern setter for field dealloc_count: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// 
    public func setDeallocCount(_ value: UInt64) {
        var buffer = self.data[8...16];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }
    /// Bit pattern setter for field alloc_bytes: UInt64, little endian (bytes 16..24, bits 0..64).
    ///
    /// 
    public func setAllocBytes(_ value: UInt64) {
        var buffer = self.data[16...24];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }
    /// Bit pattern setter for field dealloc_bytes: UInt64, little endian (bytes 24..32, bits 0..64).
    ///
    /// 
    public func setDeallocBytes(_ value: UInt64) {
        var buffer = self.data[24...32];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for MemoryInfo structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct CommonRawMemoryInfo<T> {
    var bin: CommonBinMemoryInfo<T>
}
extension CommonRawMemoryInfo where T: BP3DProto.Buffer {
    /// Raw field accessor for alloc_count: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var allocCount: UInt64 {
        self.bin.allocCount

    }
    /// Raw field accessor for dealloc_count: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// 
    public var deallocCount: UInt64 {
        self.bin.deallocCount

    }
    /// Raw field accessor for alloc_bytes: UInt64, little endian (bytes 16..24, bits 0..64).
    ///
    /// 
    public var allocBytes: UInt64 {
        self.bin.allocBytes

    }
    /// Raw field accessor for dealloc_bytes: UInt64, little endian (bytes 24..32, bits 0..64).
    ///
    /// 
    public var deallocBytes: UInt64 {
        self.bin.deallocBytes

    }

}
extension CommonRawMemoryInfo where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for alloc_count: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setAllocCount(_ value: UInt64) {
        self.bin.setAllocCount(value);

    }
    /// Raw field setter for dealloc_count: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// 
    public func setDeallocCount(_ value: UInt64) {
        self.bin.setDeallocCount(value);

    }
    /// Raw field setter for alloc_bytes: UInt64, little endian (bytes 16..24, bits 0..64).
    ///
    /// 
    public func setAllocBytes(_ value: UInt64) {
        self.bin.setAllocBytes(value);

    }
    /// Raw field setter for dealloc_bytes: UInt64, little endian (bytes 24..32, bits 0..64).
    ///
    /// 
    public func setDeallocBytes(_ value: UInt64) {
        self.bin.setDeallocBytes(value);

    }

}
