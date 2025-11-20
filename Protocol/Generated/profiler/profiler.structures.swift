import Foundation;
import BP3DProto;

public struct ProfilerSectionHeader<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ProfilerRawSectionHeader<T>
    public static var size: Int { 9 }
    public init(_ data: T) {
        self._raw = ProfilerRawSectionHeader(bin: ProfilerBinSectionHeader(data: data));
    }
    public var raw: ProfilerRawSectionHeader<T> {
        return _raw;
    }
    public var bin: ProfilerBinSectionHeader<T> {
        return _raw.bin;
    }
}
extension ProfilerSectionHeader<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ProfilerRawSectionHeader(bin: ProfilerBinSectionHeader(data: BP3DProto.DataBuffer(size: 9)));
    }
}
public let SIZE_PROFILER_SECTION_HEADER: Int = 9;
extension ProfilerSectionHeader: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ProfilerSectionHeader;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...9].toData());
    }
}
extension ProfilerSectionHeader: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ProfilerSectionHeader;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 9 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 9, data: ProfilerSectionHeader(bytes[...9]));
    }
}
extension ProfilerSectionHeader where T: BP3DProto.Buffer {
    public var level: ProfilerLevel? {
        let rawValue = self._raw.level;
        return ProfilerLevel(rawValue: UInt8(rawValue));
    }
    public var parent: UInt32 {
        self._raw.parent
    }
    public var id: UInt32 {
        self._raw.id
    }

}
extension ProfilerSectionHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setLevel(_ value: ProfilerLevel) -> Self {
        self._raw.setLevel(UInt8(value.rawValue));
        return self;
    }
    @discardableResult
    public func setParent(_ value: UInt32) -> Self {
        self._raw.setParent(value);
        return self;
    }
    @discardableResult
    public func setId(_ value: UInt32) -> Self {
        self._raw.setId(value);
        return self;
    }

}
/// Definition of the bits layout for SectionHeader structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ProfilerBinSectionHeader<T> {
    var data: T
}
extension ProfilerBinSectionHeader where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field level: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var level: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[0...1])

    }
    /// Bit pattern accessor for field parent: UInt32, little endian (bytes 1..5, bits 0..32).
    ///
    /// 
    public var parent: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[1...5])

    }
    /// Bit pattern accessor for field id: UInt32, little endian (bytes 5..9, bits 0..32).
    ///
    /// 
    public var id: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[5...9])

    }

}
extension ProfilerBinSectionHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field level: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setLevel(_ value: UInt8) {
        var buffer = self.data[0...1];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }
    /// Bit pattern setter for field parent: UInt32, little endian (bytes 1..5, bits 0..32).
    ///
    /// 
    public func setParent(_ value: UInt32) {
        var buffer = self.data[1...5];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field id: UInt32, little endian (bytes 5..9, bits 0..32).
    ///
    /// 
    public func setId(_ value: UInt32) {
        var buffer = self.data[5...9];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for SectionHeader structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ProfilerRawSectionHeader<T> {
    var bin: ProfilerBinSectionHeader<T>
}
extension ProfilerRawSectionHeader where T: BP3DProto.Buffer {
    /// Raw field accessor for level: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public var level: UInt8 {
        self.bin.level

    }
    /// Raw field accessor for parent: UInt32, little endian (bytes 1..5, bits 0..32).
    ///
    /// 
    public var parent: UInt32 {
        self.bin.parent

    }
    /// Raw field accessor for id: UInt32, little endian (bytes 5..9, bits 0..32).
    ///
    /// 
    public var id: UInt32 {
        self.bin.id

    }

}
extension ProfilerRawSectionHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for level: UInt8, little endian (bytes 0..1, bits 0..8).
    ///
    /// 
    public func setLevel(_ value: UInt8) {
        self.bin.setLevel(value);

    }
    /// Raw field setter for parent: UInt32, little endian (bytes 1..5, bits 0..32).
    ///
    /// 
    public func setParent(_ value: UInt32) {
        self.bin.setParent(value);

    }
    /// Raw field setter for id: UInt32, little endian (bytes 5..9, bits 0..32).
    ///
    /// 
    public func setId(_ value: UInt32) {
        self.bin.setId(value);

    }

}

public struct ProfilerRecordHeader<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ProfilerRawRecordHeader<T>
    public static var size: Int { 20 }
    public init(_ data: T) {
        self._raw = ProfilerRawRecordHeader(bin: ProfilerBinRecordHeader(data: data));
    }
    public var raw: ProfilerRawRecordHeader<T> {
        return _raw;
    }
    public var bin: ProfilerBinRecordHeader<T> {
        return _raw.bin;
    }
}
extension ProfilerRecordHeader<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ProfilerRawRecordHeader(bin: ProfilerBinRecordHeader(data: BP3DProto.DataBuffer(size: 20)));
    }
}
public let SIZE_PROFILER_RECORD_HEADER: Int = 20;
extension ProfilerRecordHeader: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ProfilerRecordHeader;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...20].toData());
    }
}
extension ProfilerRecordHeader: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ProfilerRecordHeader;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 20 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 20, data: ProfilerRecordHeader(bytes[...20]));
    }
}
extension ProfilerRecordHeader where T: BP3DProto.Buffer {
    public var id: UInt32 {
        self._raw.id
    }
    public var start: UInt64 {
        self._raw.start
    }
    public var end: UInt64 {
        self._raw.end
    }

}
extension ProfilerRecordHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setId(_ value: UInt32) -> Self {
        self._raw.setId(value);
        return self;
    }
    @discardableResult
    public func setStart(_ value: UInt64) -> Self {
        self._raw.setStart(value);
        return self;
    }
    @discardableResult
    public func setEnd(_ value: UInt64) -> Self {
        self._raw.setEnd(value);
        return self;
    }

}
/// Definition of the bits layout for RecordHeader structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ProfilerBinRecordHeader<T> {
    var data: T
}
extension ProfilerBinRecordHeader where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var id: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field start: UInt64, little endian (bytes 4..12, bits 0..64).
    ///
    /// 
    public var start: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[4...12])

    }
    /// Bit pattern accessor for field end: UInt64, little endian (bytes 12..20, bits 0..64).
    ///
    /// 
    public var end: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[12...20])

    }

}
extension ProfilerBinRecordHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setId(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field start: UInt64, little endian (bytes 4..12, bits 0..64).
    ///
    /// 
    public func setStart(_ value: UInt64) {
        var buffer = self.data[4...12];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }
    /// Bit pattern setter for field end: UInt64, little endian (bytes 12..20, bits 0..64).
    ///
    /// 
    public func setEnd(_ value: UInt64) {
        var buffer = self.data[12...20];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for RecordHeader structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ProfilerRawRecordHeader<T> {
    var bin: ProfilerBinRecordHeader<T>
}
extension ProfilerRawRecordHeader where T: BP3DProto.Buffer {
    /// Raw field accessor for id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var id: UInt32 {
        self.bin.id

    }
    /// Raw field accessor for start: UInt64, little endian (bytes 4..12, bits 0..64).
    ///
    /// 
    public var start: UInt64 {
        self.bin.start

    }
    /// Raw field accessor for end: UInt64, little endian (bytes 12..20, bits 0..64).
    ///
    /// 
    public var end: UInt64 {
        self.bin.end

    }

}
extension ProfilerRawRecordHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setId(_ value: UInt32) {
        self.bin.setId(value);

    }
    /// Raw field setter for start: UInt64, little endian (bytes 4..12, bits 0..64).
    ///
    /// 
    public func setStart(_ value: UInt64) {
        self.bin.setStart(value);

    }
    /// Raw field setter for end: UInt64, little endian (bytes 12..20, bits 0..64).
    ///
    /// 
    public func setEnd(_ value: UInt64) {
        self.bin.setEnd(value);

    }

}

public struct ProfilerSectionUpdate<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ProfilerRawSectionUpdate<T>
    public static var size: Int { 32 }
    public init(_ data: T) {
        self._raw = ProfilerRawSectionUpdate(bin: ProfilerBinSectionUpdate(data: data));
    }
    public var raw: ProfilerRawSectionUpdate<T> {
        return _raw;
    }
    public var bin: ProfilerBinSectionUpdate<T> {
        return _raw.bin;
    }
}
extension ProfilerSectionUpdate<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ProfilerRawSectionUpdate(bin: ProfilerBinSectionUpdate(data: BP3DProto.DataBuffer(size: 32)));
    }
}
public let SIZE_PROFILER_SECTION_UPDATE: Int = 32;
extension ProfilerSectionUpdate: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ProfilerSectionUpdate;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...32].toData());
    }
}
extension ProfilerSectionUpdate: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ProfilerSectionUpdate;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 32 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 32, data: ProfilerSectionUpdate(bytes[...32]));
    }
}
extension ProfilerSectionUpdate where T: BP3DProto.Buffer {
    public var id: UInt32 {
        self._raw.id
    }
    public var recordCount: UInt32 {
        self._raw.recordCount
    }
    public var averageTime: CommonDuration<T> {
        CommonDuration(self._raw.bin.data[8...16])
    }
    public var minTime: CommonDuration<T> {
        CommonDuration(self._raw.bin.data[16...24])
    }
    public var maxTime: CommonDuration<T> {
        CommonDuration(self._raw.bin.data[24...32])
    }

}
extension ProfilerSectionUpdate where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setId(_ value: UInt32) -> Self {
        self._raw.setId(value);
        return self;
    }
    @discardableResult
    public func setRecordCount(_ value: UInt32) -> Self {
        self._raw.setRecordCount(value);
        return self;
    }

}
/// Definition of the bits layout for SectionUpdate structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ProfilerBinSectionUpdate<T> {
    var data: T
}
extension ProfilerBinSectionUpdate where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var id: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field record_count: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public var recordCount: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[4...8])

    }

}
extension ProfilerBinSectionUpdate where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setId(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field record_count: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public func setRecordCount(_ value: UInt32) {
        var buffer = self.data[4...8];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for SectionUpdate structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ProfilerRawSectionUpdate<T> {
    var bin: ProfilerBinSectionUpdate<T>
}
extension ProfilerRawSectionUpdate where T: BP3DProto.Buffer {
    /// Raw field accessor for id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var id: UInt32 {
        self.bin.id

    }
    /// Raw field accessor for record_count: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public var recordCount: UInt32 {
        self.bin.recordCount

    }

}
extension ProfilerRawSectionUpdate where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for id: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setId(_ value: UInt32) {
        self.bin.setId(value);

    }
    /// Raw field setter for record_count: UInt32, little endian (bytes 4..8, bits 0..32).
    ///
    /// 
    public func setRecordCount(_ value: UInt32) {
        self.bin.setRecordCount(value);

    }

}
