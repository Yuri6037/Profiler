import Foundation;
import BP3DProto;

public struct MessageHeader<T>: BP3DProto.FixedSize, FromBuffer {
    public typealias Buffer = T
    private var _raw: MessageRawHeader<T>
    public static var size: Int { 5 }
    public init(_ data: T) {
        self._raw = MessageRawHeader(bin: MessageBinHeader(data: data));
    }
    public var raw: MessageRawHeader<T> {
        return _raw;
    }
    public var bin: MessageBinHeader<T> {
        return _raw.bin;
    }
}
extension MessageHeader<BP3DProto.DataBuffer> {
    public init() {
        self._raw = MessageRawHeader(bin: MessageBinHeader(data: BP3DProto.DataBuffer(size: 5)));
    }
}
public let SIZE_MESSAGE_HEADER: Int = 5;
extension MessageHeader: BP3DProto.WriteTo where T: BP3DProto.Buffer {
    public typealias Input = MessageHeader;
    public static func write<B: BP3DProto.WritableBuffer>(input: Input, to out: inout B) throws {
        out.write(bytes: input._raw.bin.data[...5].toData());
    }
}
extension MessageHeader: BP3DProto.FromBytes where T: BP3DProto.Buffer {
    public typealias Buffer = T;
    public typealias Output = MessageHeader;
    public static func from(bytes: T) throws -> BP3DProto.Message<Output> {
        if bytes.size < 5 {
            throw BP3DProto.Error.truncated;
        }
        return BP3DProto.Message(size: 5, data: MessageHeader(bytes[...5]));
    }
}
extension MessageHeader where T: BP3DProto.Buffer {
    public var size: UInt32 {
        self._raw.size
    }
    public var type: MessageType? {
        let rawValue = self._raw.type;
        return MessageType(rawValue: UInt8(rawValue));
    }

}
extension MessageHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    @discardableResult
    public func setSize(_ value: UInt32) -> Self {
        self._raw.setSize(value);
        return self;
    }
    @discardableResult
    public func setType(_ value: MessageType) -> Self {
        self._raw.setType(UInt8(value.rawValue));
        return self;
    }

}
/// Definition of the bits layout for Header structure.
///
/// The bits layout wraps a byte buffer and offers access
/// to the raw bit patterns of each field in a structure.
public struct MessageBinHeader<T> {
    var data: T
}
extension MessageBinHeader where T: BP3DProto.Buffer {
    /// Bit pattern accessor for field size: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var size: UInt32 {
        BP3DProto.ByteCodecLE.readAligned(UInt32.self, self.data[0...4])

    }
    /// Bit pattern accessor for field type: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public var type: UInt8 {
        BP3DProto.ByteCodecLE.readAligned(UInt8.self, self.data[4...5])

    }

}
extension MessageBinHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Bit pattern setter for field size: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setSize(_ value: UInt32) {
        var buffer = self.data[0...4];
        BP3DProto.ByteCodecLE.writeAligned(UInt32.self, &buffer, value: value);

    }
    /// Bit pattern setter for field type: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public func setType(_ value: UInt8) {
        var buffer = self.data[4...5];
        BP3DProto.ByteCodecLE.writeAligned(UInt8.self, &buffer, value: value);

    }

}
/// Definition of the raw layout for Header structure.
///
/// The raw layout wraps a bits layout and offers access
/// to the raw values (as specified in the model) of
/// each field in a structure.
public struct MessageRawHeader<T> {
    var bin: MessageBinHeader<T>
}
extension MessageRawHeader where T: BP3DProto.Buffer {
    /// Raw field accessor for size: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public var size: UInt32 {
        self.bin.size

    }
    /// Raw field accessor for type: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public var type: UInt8 {
        self.bin.type

    }

}
extension MessageRawHeader where T: BP3DProto.Buffer, T: BP3DProto.WritableBuffer {
    /// Raw field setter for size: UInt32, little endian (bytes 0..4, bits 0..32).
    ///
    /// 
    public func setSize(_ value: UInt32) {
        self.bin.setSize(value);

    }
    /// Raw field setter for type: UInt8, little endian (bytes 4..5, bits 0..8).
    ///
    /// 
    public func setType(_ value: UInt8) {
        self.bin.setType(value);

    }

}
