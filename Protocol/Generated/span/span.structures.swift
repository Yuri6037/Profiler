import Foundation;
import BP3DProto;

public struct SpanExit<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: SpanRawExit<T>
    public static var size: Int { 48 }
    public init(_ data: T) {
        self._raw = SpanRawExit(bin: SpanBinExit(data: data));
    }
    public var raw: SpanRawExit<T> {
        return _raw;
    }
    public var bin: SpanBinExit<T> {
        return _raw.bin;
    }
}
extension SpanExit<BP3DProto.DataBuffer> {
    public init() {
        self._raw = SpanRawExit(bin: SpanBinExit(data: BP3DProto.DataBuffer(size: 48)));
    }
}
public let SIZE_SPAN_EXIT: Int = 48;
extension SpanExit: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = SpanExit;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...48].toData());
    }
}
extension SpanExit: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = SpanExit;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 48 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 48, data: SpanExit(bytes[...48]));
    }
}
extension SpanExit where T: BP3DProto.Buffer {
    public var id: CommonSpanId<T> {
        CommonSpanId(self._raw.bin.data[0...8])
    }
    public var mem: CommonMemoryInfo<T> {
        CommonMemoryInfo(self._raw.bin.data[8...40])
    }
    public var end: UInt64 {
        self._raw.end
    }

}
extension SpanExit where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setEnd(_ value: UInt64) -> Self {
        self._raw.setEnd(value);
        return self;
    }

}
/// Definition of the bits layout for Exit structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct SpanBinExit<T> {
    var data: T
}
extension SpanBinExit where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field end: UInt64, little endian (bytes 40..48, bits 0..64).
    ///
    /// 
    public var end: UInt64 {
        BP3DProto.ByteCodecLE.readAligned(UInt64.self, self.data[40...48])

    }

}
extension SpanBinExit where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field end: UInt64, little endian (bytes 40..48, bits 0..64).
    ///
    /// 
    public func setEnd(_ value: UInt64) {
        var buffer = self.data[40...48];
        BP3DProto.ByteCodecLE.writeAligned(UInt64.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Exit structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct SpanRawExit<T> {
    var bin: SpanBinExit<T>
}
extension SpanRawExit where T: BP3DProto.Buffer {
    /// Raw field accessor for end: UInt64, little endian (bytes 40..48, bits 0..64).
    ///
    /// 
    public var end: UInt64 {
        self.bin.end

    }

}
extension SpanRawExit where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for end: UInt64, little endian (bytes 40..48, bits 0..64).
    ///
    /// 
    public func setEnd(_ value: UInt64) {
        self.bin.setEnd(value);

    }

}
