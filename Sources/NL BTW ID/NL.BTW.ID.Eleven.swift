extension NL.BTW.ID {
    @frozen public enum Eleven {}
}

extension NL.BTW.ID.Eleven {
    @inlinable
    public static func isSatisfied(by digits: some Swift.Collection<UInt8>) -> Bool {
        guard digits.count >= 2, digits.allSatisfy({ $0 <= 9 }) else {
            return false
        }
        var weight = digits.count
        var sum = 0
        for digit in digits {
            sum += Int(digit) * (weight == 1 ? -1 : weight)
            weight -= 1
        }
        return sum % 11 == 0
    }
}
