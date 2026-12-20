extension NL.BTWID {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalidLength(Int)
        case invalidFormat
        case invalidChecksum
    }
}
