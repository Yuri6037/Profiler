import Foundation;
import BP3DProto;

public struct MessageTarget<B: BP3DProto.Buffer> {
    public let arch: String;
    public let family: String;
    public let os: String;

    public init(arch: String, family: String, os: String) {
        self.arch = arch;
        self.family = family;
        self.os = os;

    }

}


public struct MessageCpu<B: BP3DProto.Buffer> {
    public let name: String;
    public let coreCount: UInt32;

    public init(name: String, coreCount: UInt32) {
        self.name = name;
        self.coreCount = coreCount;

    }

}


public struct MessageProject<B: BP3DProto.Buffer> {
    public let appName: String;
    public let name: String;
    public let version: String;
    public let target: MessageTarget<B>;
    public let cpu: MessageCpu<B>?;
    public let cmdLine: String;

    public init(appName: String, name: String, version: String, target: MessageTarget<B>, cpu: MessageCpu<B>?, cmdLine: String) {
        self.appName = appName;
        self.name = name;
        self.version = version;
        self.target = target;
        self.cpu = cpu;
        self.cmdLine = cmdLine;

    }

}

