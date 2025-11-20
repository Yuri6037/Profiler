import Foundation;
import BP3DProto;

public enum CommonValue<B: BP3DProto.Buffer> {
    case null;
    case string(ValueString<B>);
    case int8(ValueInt8<B>);
    case int16(ValueInt16<B>);
    case int32(ValueInt32<B>);
    case int64(ValueInt64<B>);
    case uInt8(ValueUInt8<B>);
    case uInt16(ValueUInt16<B>);
    case uInt32(ValueUInt32<B>);
    case uInt64(ValueUInt64<B>);
    case float(ValueFloat<B>);
    case double(ValueDouble<B>);
    case bool(ValueBool<B>);

}
extension CommonValue {
    public static func from(bytes: B, header: ValueHeader<B>) throws -> BP3DProto.Message<Self> {
        let discriminant = header.raw.type;
        switch discriminant {
            case 0:
                return BP3DProto.Message(size: 0, data: Self.null);
            case 1:
                let msg = try ValueString.from(bytes: bytes);
                return msg.map({ v in Self.string(v) });
            case 2:
                let msg = try ValueInt8.from(bytes: bytes);
                return msg.map({ v in Self.int8(v) });
            case 3:
                let msg = try ValueInt16.from(bytes: bytes);
                return msg.map({ v in Self.int16(v) });
            case 4:
                let msg = try ValueInt32.from(bytes: bytes);
                return msg.map({ v in Self.int32(v) });
            case 5:
                let msg = try ValueInt64.from(bytes: bytes);
                return msg.map({ v in Self.int64(v) });
            case 6:
                let msg = try ValueUInt8.from(bytes: bytes);
                return msg.map({ v in Self.uInt8(v) });
            case 7:
                let msg = try ValueUInt16.from(bytes: bytes);
                return msg.map({ v in Self.uInt16(v) });
            case 8:
                let msg = try ValueUInt32.from(bytes: bytes);
                return msg.map({ v in Self.uInt32(v) });
            case 9:
                let msg = try ValueUInt64.from(bytes: bytes);
                return msg.map({ v in Self.uInt64(v) });
            case 10:
                let msg = try ValueFloat.from(bytes: bytes);
                return msg.map({ v in Self.float(v) });
            case 11:
                let msg = try ValueDouble.from(bytes: bytes);
                return msg.map({ v in Self.double(v) });
            case 12:
                let msg = try ValueBool.from(bytes: bytes);
                return msg.map({ v in Self.bool(v) });

            default:
                throw BP3DProto.Error.invalidUnionDiscriminant(UInt(discriminant));
        }
    }

}
extension CommonValue {
    public static func write<B1: WritableBuffer>(input: Self, header: ValueHeader<B>, to out: inout B1) throws {
        switch input {
            case Self.string(let v):
                try ValueString.write(input: v, to: &out);
                break;
            case Self.int8(let v):
                try ValueInt8.write(input: v, to: &out);
                break;
            case Self.int16(let v):
                try ValueInt16.write(input: v, to: &out);
                break;
            case Self.int32(let v):
                try ValueInt32.write(input: v, to: &out);
                break;
            case Self.int64(let v):
                try ValueInt64.write(input: v, to: &out);
                break;
            case Self.uInt8(let v):
                try ValueUInt8.write(input: v, to: &out);
                break;
            case Self.uInt16(let v):
                try ValueUInt16.write(input: v, to: &out);
                break;
            case Self.uInt32(let v):
                try ValueUInt32.write(input: v, to: &out);
                break;
            case Self.uInt64(let v):
                try ValueUInt64.write(input: v, to: &out);
                break;
            case Self.float(let v):
                try ValueFloat.write(input: v, to: &out);
                break;
            case Self.double(let v):
                try ValueDouble.write(input: v, to: &out);
                break;
            case Self.bool(let v):
                try ValueBool.write(input: v, to: &out);
                break;

            default:
                break;
        }
    }

}
extension CommonValue {
    public func setDiscriminant<B1: BP3DProto.WritableBuffer>(_ header: ValueHeader<B1>) where B1: BP3DProto.Buffer {
        var discriminantValue: UInt8 = 0;
        switch self {
            case Self.null:
                discriminantValue = 0;
                break;
            case Self.string:
                discriminantValue = 1;
                break;
            case Self.int8:
                discriminantValue = 2;
                break;
            case Self.int16:
                discriminantValue = 3;
                break;
            case Self.int32:
                discriminantValue = 4;
                break;
            case Self.int64:
                discriminantValue = 5;
                break;
            case Self.uInt8:
                discriminantValue = 6;
                break;
            case Self.uInt16:
                discriminantValue = 7;
                break;
            case Self.uInt32:
                discriminantValue = 8;
                break;
            case Self.uInt64:
                discriminantValue = 9;
                break;
            case Self.float:
                discriminantValue = 10;
                break;
            case Self.double:
                discriminantValue = 11;
                break;
            case Self.bool:
                discriminantValue = 12;
                break;

        };
        header.raw.setType(discriminantValue);
    }
}
extension CommonValue {
    public func isNull() -> Bool {
        switch self {
            case Self.null:
                return true;
            default:
                return false;
        }
    }
    public func asString() -> ValueString<B>? {
        switch self {
            case Self.string(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asInt8() -> ValueInt8<B>? {
        switch self {
            case Self.int8(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asInt16() -> ValueInt16<B>? {
        switch self {
            case Self.int16(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asInt32() -> ValueInt32<B>? {
        switch self {
            case Self.int32(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asInt64() -> ValueInt64<B>? {
        switch self {
            case Self.int64(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asUInt8() -> ValueUInt8<B>? {
        switch self {
            case Self.uInt8(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asUInt16() -> ValueUInt16<B>? {
        switch self {
            case Self.uInt16(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asUInt32() -> ValueUInt32<B>? {
        switch self {
            case Self.uInt32(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asUInt64() -> ValueUInt64<B>? {
        switch self {
            case Self.uInt64(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asFloat() -> ValueFloat<B>? {
        switch self {
            case Self.float(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asDouble() -> ValueDouble<B>? {
        switch self {
            case Self.double(let v):
                return v;
            default:
                return nil;
        }
    }
    public func asBool() -> ValueBool<B>? {
        switch self {
            case Self.bool(let v):
                return v;
            default:
                return nil;
        }
    }

}
