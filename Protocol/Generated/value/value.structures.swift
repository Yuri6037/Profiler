import Foundation;
import BP3DProto;

public struct ValueInt8<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawInt8<T>
    public static var size: Int { 1 }
    public init(_ data: T) {
        self._raw = ValueRawInt8(bin: ValueBinInt8(data: data));
    }
    public var raw: ValueRawInt8<T> {
        return _raw;
    }
    public var bin: ValueBinInt8<T> {
        return _raw.bin;
    }
}
extension ValueInt8<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawInt8(bin: ValueBinInt8(data: BP3DProto.DataBuffer(size: 1)));
    }
}
public let SIZE_VALUE_INT8: Int = 1;
extension ValueInt8: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueInt8;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...1].toData());
    }
}
extension ValueInt8: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueInt8;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 1 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 1, data: ValueInt8(bytes[...1]));
    }
}
extension ValueInt8 where T: BP3DProto.Buffer {
    public var data: Int8 {
        self._raw.data
    }

}
extension ValueInt8 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: Int8) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for Int8 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinInt8<T> {
    var data: T
}
extension ValueBinInt8 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var data: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[0...1])

    }

}
extension ValueBinInt8 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setData(_ value: UInt8) {
        var buffer = self.data[0...1];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Int8 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawInt8<T> {
    var bin: ValueBinInt8<T>
}
extension ValueRawInt8 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var data: Int8 {
        BP3DProto.transmute(self.bin.data)

    }

}
extension ValueRawInt8 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setData(_ value: Int8) {
        self.bin.setData(BP3DProto.transmute(value));

    }

}

public struct ValueInt16<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawInt16<T>
    public static var size: Int { 2 }
    public init(_ data: T) {
        self._raw = ValueRawInt16(bin: ValueBinInt16(data: data));
    }
    public var raw: ValueRawInt16<T> {
        return _raw;
    }
    public var bin: ValueBinInt16<T> {
        return _raw.bin;
    }
}
extension ValueInt16<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawInt16(bin: ValueBinInt16(data: BP3DProto.DataBuffer(size: 2)));
    }
}
public let SIZE_VALUE_INT16: Int = 2;
extension ValueInt16: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueInt16;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...2].toData());
    }
}
extension ValueInt16: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueInt16;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 2 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 2, data: ValueInt16(bytes[...2]));
    }
}
extension ValueInt16 where T: BP3DProto.Buffer {
    public var data: Int16 {
        self._raw.data
    }

}
extension ValueInt16 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: Int16) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for Int16 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinInt16<T> {
    var data: T
}
extension ValueBinInt16 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public var data: UInt16 {
        BP3DProto.ByteCodecLE.readAligned(UInt16.self, self.data[0...2])

    }

}
extension ValueBinInt16 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public func setData(_ value: UInt16) {
        var buffer = self.data[0...2];
        BP3DProto.ByteCodecLE.writeAligned(UInt16.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Int16 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawInt16<T> {
    var bin: ValueBinInt16<T>
}
extension ValueRawInt16 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public var data: Int16 {
        BP3DProto.transmute(self.bin.data)

    }

}
extension ValueRawInt16 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public func setData(_ value: Int16) {
        self.bin.setData(BP3DProto.transmute(value));

    }

}

public struct ValueInt32<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawInt32<T>
    public static var size: Int { 4 }
    public init(_ data: T) {
        self._raw = ValueRawInt32(bin: ValueBinInt32(data: data));
    }
    public var raw: ValueRawInt32<T> {
        return _raw;
    }
    public var bin: ValueBinInt32<T> {
        return _raw.bin;
    }
}
extension ValueInt32<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawInt32(bin: ValueBinInt32(data: BP3DProto.DataBuffer(size: 4)));
    }
}
public let SIZE_VALUE_INT32: Int = 4;
extension ValueInt32: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueInt32;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...4].toData());
    }
}
extension ValueInt32: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueInt32;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 4 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 4, data: ValueInt32(bytes[...4]));
    }
}
extension ValueInt32 where T: BP3DProto.Buffer {
    public var data: Int32 {
        self._raw.data
    }

}
extension ValueInt32 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: Int32) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for Int32 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinInt32<T> {
    var data: T
}
extension ValueBinInt32 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var data: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }

}
extension ValueBinInt32 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setData(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Int32 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawInt32<T> {
    var bin: ValueBinInt32<T>
}
extension ValueRawInt32 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var data: Int32 {
        BP3DProto.transmute(self.bin.data)

    }

}
extension ValueRawInt32 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setData(_ value: Int32) {
        self.bin.setData(BP3DProto.transmute(value));

    }

}

public struct ValueInt64<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawInt64<T>
    public static var size: Int { 8 }
    public init(_ data: T) {
        self._raw = ValueRawInt64(bin: ValueBinInt64(data: data));
    }
    public var raw: ValueRawInt64<T> {
        return _raw;
    }
    public var bin: ValueBinInt64<T> {
        return _raw.bin;
    }
}
extension ValueInt64<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawInt64(bin: ValueBinInt64(data: BP3DProto.DataBuffer(size: 8)));
    }
}
public let SIZE_VALUE_INT64: Int = 8;
extension ValueInt64: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueInt64;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...8].toData());
    }
}
extension ValueInt64: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueInt64;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 8 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 8, data: ValueInt64(bytes[...8]));
    }
}
extension ValueInt64 where T: BP3DProto.Buffer {
    public var data: Int64 {
        self._raw.data
    }

}
extension ValueInt64 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: Int64) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for Int64 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinInt64<T> {
    var data: T
}
extension ValueBinInt64 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var data: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[0...8])

    }

}
extension ValueBinInt64 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setData(_ value: UInt64) {
        var buffer = self.data[0...8];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Int64 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawInt64<T> {
    var bin: ValueBinInt64<T>
}
extension ValueRawInt64 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var data: Int64 {
        BP3DProto.transmute(self.bin.data)

    }

}
extension ValueRawInt64 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setData(_ value: Int64) {
        self.bin.setData(BP3DProto.transmute(value));

    }

}

public struct ValueUInt8<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawUInt8<T>
    public static var size: Int { 1 }
    public init(_ data: T) {
        self._raw = ValueRawUInt8(bin: ValueBinUInt8(data: data));
    }
    public var raw: ValueRawUInt8<T> {
        return _raw;
    }
    public var bin: ValueBinUInt8<T> {
        return _raw.bin;
    }
}
extension ValueUInt8<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawUInt8(bin: ValueBinUInt8(data: BP3DProto.DataBuffer(size: 1)));
    }
}
public let SIZE_VALUE_U_INT8: Int = 1;
extension ValueUInt8: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueUInt8;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...1].toData());
    }
}
extension ValueUInt8: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueUInt8;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 1 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 1, data: ValueUInt8(bytes[...1]));
    }
}
extension ValueUInt8 where T: BP3DProto.Buffer {
    public var data: UInt8 {
        self._raw.data
    }

}
extension ValueUInt8 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: UInt8) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for UInt8 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinUInt8<T> {
    var data: T
}
extension ValueBinUInt8 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var data: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[0...1])

    }

}
extension ValueBinUInt8 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setData(_ value: UInt8) {
        var buffer = self.data[0...1];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for UInt8 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawUInt8<T> {
    var bin: ValueBinUInt8<T>
}
extension ValueRawUInt8 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var data: UInt8 {
        self.bin.data

    }

}
extension ValueRawUInt8 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setData(_ value: UInt8) {
        self.bin.setData(value);

    }

}

public struct ValueUInt16<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawUInt16<T>
    public static var size: Int { 2 }
    public init(_ data: T) {
        self._raw = ValueRawUInt16(bin: ValueBinUInt16(data: data));
    }
    public var raw: ValueRawUInt16<T> {
        return _raw;
    }
    public var bin: ValueBinUInt16<T> {
        return _raw.bin;
    }
}
extension ValueUInt16<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawUInt16(bin: ValueBinUInt16(data: BP3DProto.DataBuffer(size: 2)));
    }
}
public let SIZE_VALUE_U_INT16: Int = 2;
extension ValueUInt16: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueUInt16;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...2].toData());
    }
}
extension ValueUInt16: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueUInt16;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 2 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 2, data: ValueUInt16(bytes[...2]));
    }
}
extension ValueUInt16 where T: BP3DProto.Buffer {
    public var data: UInt16 {
        self._raw.data
    }

}
extension ValueUInt16 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: UInt16) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for UInt16 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinUInt16<T> {
    var data: T
}
extension ValueBinUInt16 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public var data: UInt16 {
        BP3DProto.ByteCodecLE.readAligned(UInt16.self, self.data[0...2])

    }

}
extension ValueBinUInt16 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public func setData(_ value: UInt16) {
        var buffer = self.data[0...2];
        BP3DProto.ByteCodecLE.writeAligned(UInt16.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for UInt16 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawUInt16<T> {
    var bin: ValueBinUInt16<T>
}
extension ValueRawUInt16 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public var data: UInt16 {
        self.bin.data

    }

}
extension ValueRawUInt16 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt16, little endian (bytes 0..2, bits 0..16).
    ///
    /// 
    public func setData(_ value: UInt16) {
        self.bin.setData(value);

    }

}

public struct ValueUInt32<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawUInt32<T>
    public static var size: Int { 4 }
    public init(_ data: T) {
        self._raw = ValueRawUInt32(bin: ValueBinUInt32(data: data));
    }
    public var raw: ValueRawUInt32<T> {
        return _raw;
    }
    public var bin: ValueBinUInt32<T> {
        return _raw.bin;
    }
}
extension ValueUInt32<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawUInt32(bin: ValueBinUInt32(data: BP3DProto.DataBuffer(size: 4)));
    }
}
public let SIZE_VALUE_U_INT32: Int = 4;
extension ValueUInt32: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueUInt32;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...4].toData());
    }
}
extension ValueUInt32: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueUInt32;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 4 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 4, data: ValueUInt32(bytes[...4]));
    }
}
extension ValueUInt32 where T: BP3DProto.Buffer {
    public var data: UInt32 {
        self._raw.data
    }

}
extension ValueUInt32 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: UInt32) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for UInt32 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinUInt32<T> {
    var data: T
}
extension ValueBinUInt32 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var data: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }

}
extension ValueBinUInt32 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setData(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for UInt32 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawUInt32<T> {
    var bin: ValueBinUInt32<T>
}
extension ValueRawUInt32 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var data: UInt32 {
        self.bin.data

    }

}
extension ValueRawUInt32 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setData(_ value: UInt32) {
        self.bin.setData(value);

    }

}

public struct ValueUInt64<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawUInt64<T>
    public static var size: Int { 8 }
    public init(_ data: T) {
        self._raw = ValueRawUInt64(bin: ValueBinUInt64(data: data));
    }
    public var raw: ValueRawUInt64<T> {
        return _raw;
    }
    public var bin: ValueBinUInt64<T> {
        return _raw.bin;
    }
}
extension ValueUInt64<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawUInt64(bin: ValueBinUInt64(data: BP3DProto.DataBuffer(size: 8)));
    }
}
public let SIZE_VALUE_U_INT64: Int = 8;
extension ValueUInt64: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueUInt64;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...8].toData());
    }
}
extension ValueUInt64: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueUInt64;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 8 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 8, data: ValueUInt64(bytes[...8]));
    }
}
extension ValueUInt64 where T: BP3DProto.Buffer {
    public var data: UInt64 {
        self._raw.data
    }

}
extension ValueUInt64 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: UInt64) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for UInt64 structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinUInt64<T> {
    var data: T
}
extension ValueBinUInt64 where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var data: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[0...8])

    }

}
extension ValueBinUInt64 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setData(_ value: UInt64) {
        var buffer = self.data[0...8];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for UInt64 structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawUInt64<T> {
    var bin: ValueBinUInt64<T>
}
extension ValueRawUInt64 where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var data: UInt64 {
        self.bin.data

    }

}
extension ValueRawUInt64 where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setData(_ value: UInt64) {
        self.bin.setData(value);

    }

}

public struct ValueFloat<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawFloat<T>
    public static var size: Int { 4 }
    public init(_ data: T) {
        self._raw = ValueRawFloat(bin: ValueBinFloat(data: data));
    }
    public var raw: ValueRawFloat<T> {
        return _raw;
    }
    public var bin: ValueBinFloat<T> {
        return _raw.bin;
    }
}
extension ValueFloat<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawFloat(bin: ValueBinFloat(data: BP3DProto.DataBuffer(size: 4)));
    }
}
public let SIZE_VALUE_FLOAT: Int = 4;
extension ValueFloat: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueFloat;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...4].toData());
    }
}
extension ValueFloat: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueFloat;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 4 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 4, data: ValueFloat(bytes[...4]));
    }
}
extension ValueFloat where T: BP3DProto.Buffer {
    public var data: Float32 {
        self._raw.data
    }

}
extension ValueFloat where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: Float32) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for Float structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinFloat<T> {
    var data: T
}
extension ValueBinFloat where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var data: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }

}
extension ValueBinFloat where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setData(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Float structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawFloat<T> {
    var bin: ValueBinFloat<T>
}
extension ValueRawFloat where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var data: Float32 {
        BP3DProto.transmute(self.bin.data)

    }

}
extension ValueRawFloat where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setData(_ value: Float32) {
        self.bin.setData(BP3DProto.transmute(value));

    }

}

public struct ValueDouble<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawDouble<T>
    public static var size: Int { 8 }
    public init(_ data: T) {
        self._raw = ValueRawDouble(bin: ValueBinDouble(data: data));
    }
    public var raw: ValueRawDouble<T> {
        return _raw;
    }
    public var bin: ValueBinDouble<T> {
        return _raw.bin;
    }
}
extension ValueDouble<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawDouble(bin: ValueBinDouble(data: BP3DProto.DataBuffer(size: 8)));
    }
}
public let SIZE_VALUE_DOUBLE: Int = 8;
extension ValueDouble: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueDouble;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...8].toData());
    }
}
extension ValueDouble: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueDouble;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 8 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 8, data: ValueDouble(bytes[...8]));
    }
}
extension ValueDouble where T: BP3DProto.Buffer {
    public var data: Float64 {
        self._raw.data
    }

}
extension ValueDouble where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: Float64) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for Double structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinDouble<T> {
    var data: T
}
extension ValueBinDouble where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var data: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[0...8])

    }

}
extension ValueBinDouble where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setData(_ value: UInt64) {
        var buffer = self.data[0...8];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Double structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawDouble<T> {
    var bin: ValueBinDouble<T>
}
extension ValueRawDouble where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public var data: Float64 {
        BP3DProto.transmute(self.bin.data)

    }

}
extension ValueRawDouble where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt64, little endian (bytes 0..8, bits 0..64).
    ///
    /// 
    public func setData(_ value: Float64) {
        self.bin.setData(BP3DProto.transmute(value));

    }

}

public struct ValueBool<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawBool<T>
    public static var size: Int { 1 }
    public init(_ data: T) {
        self._raw = ValueRawBool(bin: ValueBinBool(data: data));
    }
    public var raw: ValueRawBool<T> {
        return _raw;
    }
    public var bin: ValueBinBool<T> {
        return _raw.bin;
    }
}
extension ValueBool<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawBool(bin: ValueBinBool(data: BP3DProto.DataBuffer(size: 1)));
    }
}
public let SIZE_VALUE_BOOL: Int = 1;
extension ValueBool: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueBool;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...1].toData());
    }
}
extension ValueBool: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueBool;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 1 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 1, data: ValueBool(bytes[...1]));
    }
}
extension ValueBool where T: BP3DProto.Buffer {
    public var data: Bool {
        self._raw.data
    }

}
extension ValueBool where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setData(_ value: Bool) -> Self {
        self._raw.setData(value);
        return self;
    }

}
/// Definition of the bits layout for Bool structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinBool<T> {
    var data: T
}
extension ValueBinBool where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var data: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[0...1])

    }

}
extension ValueBinBool where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setData(_ value: UInt8) {
        var buffer = self.data[0...1];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Bool structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawBool<T> {
    var bin: ValueBinBool<T>
}
extension ValueRawBool where T: BP3DProto.Buffer {
    /// Raw field accessor for data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var data: Bool {
        if self.bin.data != 0 {
            return true;
        } else {
            return false;
        }

    }

}
extension ValueRawBool where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for data: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setData(_ value: Bool) {
        if value {
            self.bin.setData(1);
        } else {
            self.bin.setData(0);
        }

    }

}

public struct ValueHeader<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ValueRawHeader<T>
    public static var size: Int { 1 }
    public init(_ data: T) {
        self._raw = ValueRawHeader(bin: ValueBinHeader(data: data));
    }
    public var raw: ValueRawHeader<T> {
        return _raw;
    }
    public var bin: ValueBinHeader<T> {
        return _raw.bin;
    }
}
extension ValueHeader<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ValueRawHeader(bin: ValueBinHeader(data: BP3DProto.DataBuffer(size: 1)));
    }
}
public let SIZE_VALUE_HEADER: Int = 1;
extension ValueHeader: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ValueHeader;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...1].toData());
    }
}
extension ValueHeader: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ValueHeader;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 1 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 1, data: ValueHeader(bytes[...1]));
    }
}
extension ValueHeader where T: BP3DProto.Buffer {
    public var type: ValueType? {
        let rawValue = self._raw.type;
        return ValueType(rawValue: UInt8(rawValue));
    }

}
extension ValueHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setType(_ value: ValueType) -> Self {
        self._raw.setType(UInt8(value.rawValue));
        return self;
    }

}
/// Definition of the bits layout for Header structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ValueBinHeader<T> {
    var data: T
}
extension ValueBinHeader where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field type: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var type: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[0...1])

    }

}
extension ValueBinHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field type: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setType(_ value: UInt8) {
        var buffer = self.data[0...1];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Header structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ValueRawHeader<T> {
    var bin: ValueBinHeader<T>
}
extension ValueRawHeader where T: BP3DProto.Buffer {
    /// Raw field accessor for type: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var type: UInt8 {
        self.bin.type

    }

}
extension ValueRawHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for type: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setType(_ value: UInt8) {
        self.bin.setType(value);

    }

}
