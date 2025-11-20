import Foundation;
import BP3DProto;

public struct CommonLocation<B: BP3DProto.Buffer> {
    public let modulePath: String;
    public let file: String;
    public let line: UInt32;

    public init(modulePath: String, file: String, line: UInt32) {
        self.modulePath = modulePath;
        self.file = file;
        self.line = line;

    }

}


public struct CommonField<B: BP3DProto.Buffer> {
    public let name: String;
    public let header: ValueHeader<B>;
    public let value: CommonValue<B>;

    public init(name: String, header: ValueHeader<B>, value: CommonValue<B>) {
        self.name = name;
        self.header = header;
        self.value = value;

    }

}

