import Foundation;
import BP3DProto;

public struct ValueString<B: BP3DProto.Buffer> {
    public let data: String;

    public init(data: String) {
        self.data = data;

    }

}

