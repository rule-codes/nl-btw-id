extension NL.BTW.ID {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalidLength(Int)
        case invalidFormat
        case invalidChecksum
    }
}
