extension NL.BTWID {
    public enum Eleven {}
}

extension NL.BTWID.Eleven {
    @inlinable
    public static func isSatisfied(by digits: some Swift.Collection<UInt8>) -> Bool {
        guard digits.count >= 2, digits.allSatisfy({ $0 <= 9 }) else {
            return false
        }
        var last: UInt32 = 0
        var running: UInt32 = 0
        var weighted: UInt32 = 0
        for digit in digits {
            last = UInt32(digit)
            running = (running &+ last) % 11
            weighted = (weighted &+ running) % 11
        }
        return weighted == 2 &* last % 11
    }
}
