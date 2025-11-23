public enum MessageType: UInt8 {
    case project = 0;
    case profilerSectionRegister = 1;
    case event = 4;
    case profilerSectionUpdate = 5;
    case profilerDataset = 6;
    case serverConfig = 7;
    case spanCallsiteRegister = 8;
    case spanEnter = 9;
    case spanExit = 10;
    case spanRecord = 11;
    case memoryInfo = 12;

}
