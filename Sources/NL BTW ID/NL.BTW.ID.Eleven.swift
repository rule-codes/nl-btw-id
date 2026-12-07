extension NL.BTW.ID {
    public enum Eleven {}
}

extension NL.BTW.ID.Eleven {
    /// Whether `digits`, given as their values 0 to 9, pass the eleven test.
    ///
    /// The last digit is weighted -1 and the others count down to 2 from the
    /// front, so nine digits are weighted 9, 8, 7, 6, 5, 4, 3, 2 and -1. The
    /// digits pass when their weighted sum is a multiple of 11.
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
