import Foundation;
import BP3DProto;

public struct EventLog<B: BP3DProto.Buffer> {
    public let header: EventHeader<B>;
    public let location: CommonLocation<B>;
    public let fields: EventLogFields<B>;

    public init(header: EventHeader<B>, location: CommonLocation<B>, fields: EventLogFields<B>) {
        self.header = header;
        self.location = location;
        self.fields = fields;

    }

}

public typealias EventLogFields<B: BP3DProto.Buffer> = BP3DProto.List<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>;
