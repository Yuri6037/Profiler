import Foundation;
import BP3DProto;

public struct EventHeader<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: EventRawHeader<T>
    public static var size: Int { 17 }
    public init(_ data: T) {
        self._raw = EventRawHeader(bin: EventBinHeader(data: data));
    }
    public var raw: EventRawHeader<T> {
        return _raw;
    }
    public var bin: EventBinHeader<T> {
        return _raw.bin;
    }
}
extension EventHeader<BP3DProto.DataBuffer> {
    public init() {
        self._raw = EventRawHeader(bin: EventBinHeader(data: BP3DProto.DataBuffer(size: 17)));
    }
}
public let SIZE_EVENT_HEADER: Int = 17;
extension EventHeader: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = EventHeader;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...17].toData());
    }
}
extension EventHeader: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = EventHeader;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 17 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 17, data: EventHeader(bytes[...17]));
    }
}
extension EventHeader where T: BP3DProto.Buffer {
    public var id: CommonSpanId<T> {
        CommonSpanId(self._raw.bin.data[0...8])
    }
    public var timestamp: Int64 {
        self._raw.timestamp
    }
    public var level: EventLevel? {
        let rawValue = self._raw.level;
        return EventLevel(rawValue: UInt8(rawValue));
    }

}
extension EventHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setTimestamp(_ value: Int64) -> Self {
        self._raw.setTimestamp(value);
        return self;
    }
    @discardableResult
    public func setLevel(_ value: EventLevel) -> Self {
        self._raw.setLevel(UInt8(value.rawValue));
        return self;
    }

}
/// Definition of the bits layout for Header structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct EventBinHeader<T> {
    var data: T
}
extension EventBinHeader where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field timestamp: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// Unix timestamp in microseconds of this event.
    public var timestamp: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[8...16])

    }
    /// Bit pattern accessor for field level: UInt8, little endian (bytes 16..17, bits 0..8).
    ///
    /// Event level.
    public var level: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[16...17])

    }

}
extension EventBinHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field timestamp: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// Unix timestamp in microseconds of this event.
    public func setTimestamp(_ value: UInt64) {
        var buffer = self.data[8...16];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }
    /// Bit pattern setter for field level: UInt8, little endian (bytes 16..17, bits 0..8).
    ///
    /// Event level.
    public func setLevel(_ value: UInt8) {
        var buffer = self.data[16...17];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Header structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct EventRawHeader<T> {
    var bin: EventBinHeader<T>
}
extension EventRawHeader where T: BP3DProto.Buffer {
    /// Raw field accessor for timestamp: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// Unix timestamp in microseconds of this event.
    public var timestamp: Int64 {
        BP3DProto.transmute(self.bin.timestamp)

    }
    /// Raw field accessor for level: UInt8, little endian (bytes 16..17, bits 0..8).
    ///
    /// Event level.
    public var level: UInt8 {
        self.bin.level

    }

}
extension EventRawHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for timestamp: UInt64, little endian (bytes 8..16, bits 0..64).
    ///
    /// Unix timestamp in microseconds of this event.
    public func setTimestamp(_ value: Int64) {
        self.bin.setTimestamp(BP3DProto.transmute(value));

    }
    /// Raw field setter for level: UInt8, little endian (bytes 16..17, bits 0..8).
    ///
    /// Event level.
    public func setLevel(_ value: UInt8) {
        self.bin.setLevel(value);

    }

}
