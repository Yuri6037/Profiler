import Foundation;
import BP3DProto;

public struct ProfilerRecord<B: BP3DProto.Buffer> {
    public let header: ProfilerRecordHeader<B>;
    public let fields: ProfilerRecordFields<B>;

    public init(header: ProfilerRecordHeader<B>, fields: ProfilerRecordFields<B>) {
        self.header = header;
        self.fields = fields;

    }

}

public typealias ProfilerRecordFields<B: BP3DProto.Buffer> = BP3DProto.List<B, BP3DProto.ValueLE<B, UInt8>, CommonField<B>>;

public struct ProfilerDataset<B: BP3DProto.Buffer> {
    public let records: ProfilerDatasetRecords<B>;

    public init(records: ProfilerDatasetRecords<B>) {
        self.records = records;

    }

}

public typealias ProfilerDatasetRecords<B: BP3DProto.Buffer> = BP3DProto.List<B, BP3DProto.ValueLE<B, UInt32>, ProfilerRecord<B>>;

public struct ProfilerSection<B: BP3DProto.Buffer> {
    public let name: String;
    public let location: CommonLocation<B>;
    public let header: ProfilerSectionHeader<B>;

    public init(name: String, location: CommonLocation<B>, header: ProfilerSectionHeader<B>) {
        self.name = name;
        self.location = location;
        self.header = header;

    }

}

