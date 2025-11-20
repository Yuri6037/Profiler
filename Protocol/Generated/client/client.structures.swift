import Foundation;
import BP3DProto;

public struct ClientRecord<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ClientRawRecord<T>
    public static var size: Int { 5 }
    public init(_ data: T) {
        self._raw = ClientRawRecord(bin: ClientBinRecord(data: data));
    }
    public var raw: ClientRawRecord<T> {
        return _raw;
    }
    public var bin: ClientBinRecord<T> {
        return _raw.bin;
    }
}
extension ClientRecord<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ClientRawRecord(bin: ClientBinRecord(data: BP3DProto.DataBuffer(size: 5)));
    }
}
public let SIZE_CLIENT_RECORD: Int = 5;
extension ClientRecord: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ClientRecord;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...5].toData());
    }
}
extension ClientRecord: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ClientRecord;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 5 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 5, data: ClientRecord(bytes[...5]));
    }
}
extension ClientRecord where T: BP3DProto.Buffer {
    public var maxRows: UInt32 {
        self._raw.maxRows
    }
    public var enable: Bool {
        self._raw.enable
    }

}
extension ClientRecord where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setMaxRows(_ value: UInt32) -> Self {
        self._raw.setMaxRows(value);
        return self;
    }
    @discardableResult
    public func setEnable(_ value: Bool) -> Self {
        self._raw.setEnable(value);
        return self;
    }

}
/// Definition of the bits layout for Record structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ClientBinRecord<T> {
    var data: T
}
extension ClientBinRecord where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var maxRows: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field enable: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public var enable: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[4...5])

    }

}
extension ClientBinRecord where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setMaxRows(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field enable: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public func setEnable(_ value: UInt8) {
        var buffer = self.data[4...5];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Record structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ClientRawRecord<T> {
    var bin: ClientBinRecord<T>
}
extension ClientRawRecord where T: BP3DProto.Buffer {
    /// Raw field accessor for max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var maxRows: UInt32 {
        self.bin.maxRows

    }
    /// Raw field accessor for enable: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public var enable: Bool {
        if self.bin.enable != 0 {
            return true;
        } else {
            return false;
        }

    }

}
extension ClientRawRecord where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for max_rows: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setMaxRows(_ value: UInt32) {
        self.bin.setMaxRows(value);

    }
    /// Raw field setter for enable: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public func setEnable(_ value: Bool) {
        if value {
            self.bin.setEnable(1);
        } else {
            self.bin.setEnable(0);
        }

    }

}

public struct ClientConfig<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: ClientRawConfig<T>
    public static var size: Int { 12 }
    public init(_ data: T) {
        self._raw = ClientRawConfig(bin: ClientBinConfig(data: data));
    }
    public var raw: ClientRawConfig<T> {
        return _raw;
    }
    public var bin: ClientBinConfig<T> {
        return _raw.bin;
    }
}
extension ClientConfig<BP3DProto.DataBuffer> {
    public init() {
        self._raw = ClientRawConfig(bin: ClientBinConfig(data: BP3DProto.DataBuffer(size: 12)));
    }
}
public let SIZE_CLIENT_CONFIG: Int = 12;
extension ClientConfig: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = ClientConfig;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...12].toData());
    }
}
extension ClientConfig: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = ClientConfig;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 12 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 12, data: ClientConfig(bytes[...12]));
    }
}
extension ClientConfig where T: BP3DProto.Buffer {
    public var maxAveragePoints: UInt32 {
        self._raw.maxAveragePoints
    }
    public var record: ClientRecord<T> {
        ClientRecord(self._raw.bin.data[4...9])
    }
    public var period: UInt16 {
        self._raw.period
    }
    public var maxEventLevel: EventLevel? {
        let rawValue = self._raw.maxEventLevel;
        return EventLevel(rawValue: UInt8(rawValue));
    }
    public var maxProfilerLevel: ProfilerLevel? {
        let rawValue = self._raw.maxProfilerLevel;
        return ProfilerLevel(rawValue: UInt8(rawValue));
    }

}
extension ClientConfig where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setMaxAveragePoints(_ value: UInt32) -> Self {
        self._raw.setMaxAveragePoints(value);
        return self;
    }
    @discardableResult
    public func setPeriod(_ value: UInt16) -> Self {
        self._raw.setPeriod(value);
        return self;
    }
    @discardableResult
    public func setMaxEventLevel(_ value: EventLevel) -> Self {
        self._raw.setMaxEventLevel(UInt8(value.rawValue));
        return self;
    }
    @discardableResult
    public func setMaxProfilerLevel(_ value: ProfilerLevel) -> Self {
        self._raw.setMaxProfilerLevel(UInt8(value.rawValue));
        return self;
    }

}
/// Definition of the bits layout for Config structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct ClientBinConfig<T> {
    var data: T
}
extension ClientBinConfig where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field max_average_points: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var maxAveragePoints: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field period: UInt16, little endian (bytes 9..11, bits 0..16).
    ///
    /// 
    public var period: UInt16 {
        BP3DProto.ByteCodecLE.readAligned(UInt16.self, self.data[9...11])

    }
    /// Bit pattern accessor for field max_event_level: UInt8, little endian (bytes 11..12, bits 0..4).
    ///
    /// 
    public var maxEventLevel: UInt8 {
        BP3DProto.BitCodecLE.readAligned(UInt8.self, self.data[11...12], bitOffset: 0, bitSize: 4)

    }
    /// Bit pattern accessor for field max_profiler_level: UInt8, little endian (bytes 11..12, bits 4..8).
    ///
    /// 
    public var maxProfilerLevel: UInt8 {
        BP3DProto.BitCodecLE.readAligned(UInt8.self, self.data[11...12], bitOffset: 4, bitSize: 4)

    }

}
extension ClientBinConfig where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field max_average_points: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setMaxAveragePoints(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field period: UInt16, little endian (bytes 9..11, bits 0..16).
    ///
    /// 
    public func setPeriod(_ value: UInt16) {
        var buffer = self.data[9...11];
        BP3DProto.ByteCodecLE.writeAligned(UInt16.self, &buffer, value: value);

    }
    /// Bit pattern setter for field max_event_level: UInt8, little endian (bytes 11..12, bits 0..4).
    ///
    /// 
    public func setMaxEventLevel(_ value: UInt8) {
        var buffer = self.data[11...12];
        BP3DProto.BitCodecLE.writeAligned(UInt8.self, &buffer, bitOffset: 0, bitSize: 4, value: value);

    }
    /// Bit pattern setter for field max_profiler_level: UInt8, little endian (bytes 11..12, bits 4..8).
    ///
    /// 
    public func setMaxProfilerLevel(_ value: UInt8) {
        var buffer = self.data[11...12];
        BP3DProto.BitCodecLE.writeAligned(UInt8.self, &buffer, bitOffset: 4, bitSize: 4, value: value);

    }

}
/// Definition of the raw layout for Config structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct ClientRawConfig<T> {
    var bin: ClientBinConfig<T>
}
extension ClientRawConfig where T: BP3DProto.Buffer {
    /// Raw field accessor for max_average_points: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var maxAveragePoints: UInt32 {
        self.bin.maxAveragePoints

    }
    /// Raw field accessor for period: UInt16, little endian (bytes 9..11, bits 0..16).
    ///
    /// 
    public var period: UInt16 {
        self.bin.period

    }
    /// Raw field accessor for max_event_level: UInt8, little endian (bytes 11..12, bits 0..4).
    ///
    /// 
    public var maxEventLevel: UInt8 {
        self.bin.maxEventLevel

    }
    /// Raw field accessor for max_profiler_level: UInt8, little endian (bytes 11..12, bits 4..8).
    ///
    /// 
    public var maxProfilerLevel: UInt8 {
        self.bin.maxProfilerLevel

    }

}
extension ClientRawConfig where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for max_average_points: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setMaxAveragePoints(_ value: UInt32) {
        self.bin.setMaxAveragePoints(value);

    }
    /// Raw field setter for period: UInt16, little endian (bytes 9..11, bits 0..16).
    ///
    /// 
    public func setPeriod(_ value: UInt16) {
        self.bin.setPeriod(value);

    }
    /// Raw field setter for max_event_level: UInt8, little endian (bytes 11..12, bits 0..4).
    ///
    /// 
    public func setMaxEventLevel(_ value: UInt8) {
        self.bin.setMaxEventLevel(value);

    }
    /// Raw field setter for max_profiler_level: UInt8, little endian (bytes 11..12, bits 4..8).
    ///
    /// 
    public func setMaxProfilerLevel(_ value: UInt8) {
        self.bin.setMaxProfilerLevel(value);

    }

}
