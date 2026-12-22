extension NL.BTWID {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidLength(Int)
        case invalidFormat
        case invalidChecksum
    }
}

extension NL.BTWID.Error: Swift.Hashable {}
