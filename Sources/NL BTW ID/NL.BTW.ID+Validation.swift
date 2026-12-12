internal import ISO_7064

extension NL.BTW.ID {
    public init(_ text: some StringProtocol) throws(NL.BTW.ID.Error) {
        let bytes = text.utf8
        let count = bytes.count
        guard count == 14 else {
            throw .invalidLength(count)
        }
        let digit = UInt8(ascii: "0")...UInt8(ascii: "9")
        for (offset, byte) in bytes.enumerated() {
            let valid =
                switch offset {
                case 0: byte == UInt8(ascii: "N")
                case 1: byte == UInt8(ascii: "L")
                case 11: byte == UInt8(ascii: "B")
                default: digit.contains(byte)
                }
            guard valid else {
                throw .invalidFormat
            }
        }
        let fiscal = bytes.dropFirst(2).prefix(9).lazy.map { $0 - UInt8(ascii: "0") }
        guard fiscal.contains(where: { $0 != 0 }) else {
            throw .invalidChecksum
        }
        let value = String(text)
        guard NL.BTW.ID.Eleven.isSatisfied(by: fiscal) || ISO.`7064`.MOD_97_10.isValid(value) else {
            throw .invalidChecksum
        }
        self.value = value
    }
}

extension NL.BTW.ID: CustomStringConvertible {
    public var description: String { value }
}
