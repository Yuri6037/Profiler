import Foundation;
import BP3DProto;

public struct SpanCallsite<B: BP3DProto.Buffer> {
    public let id: UInt32;
    public let name: String;
    public let location: CommonLocation<B>;

    public init(id: UInt32, name: String, location: CommonLocation<B>) {
        self.id = id;
        self.name = name;
        self.location = location;

    }

}


public struct SpanEnter<B: BP3DProto.Buffer> {
    public let id: CommonSpanId<B>;
    public let mem: CommonMemoryInfo<B>;
    public let start: UInt64;
    public let fields: SpanEnterFields<B>;

    public init(id: CommonSpanId<B>, mem: CommonMemoryInfo<B>, start: UInt64, fields: SpanEnterFields<B>) {
        self.id = id;
        self.mem = mem;
        self.start = start;
        self.fields = fields;

    }

}

public typealias SpanEnterFields<B: BP3DProto.Buffer> = BP3DProto.List<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>;

public struct SpanRecord<B: BP3DProto.Buffer> {
    public let id: CommonSpanId<B>;
    public let fields: SpanRecordFields<B>;

    public init(id: CommonSpanId<B>, fields: SpanRecordFields<B>) {
        self.id = id;
        self.fields = fields;

    }

}

public typealias SpanRecordFields<B: BP3DProto.Buffer> = BP3DProto.List<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>;
