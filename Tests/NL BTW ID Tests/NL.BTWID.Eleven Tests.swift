import NL_BTW_ID
import Testing

enum `NL.BTWID.Eleven Tests` {}

extension `NL.BTWID.Eleven Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.BTWID.Eleven Tests`.Test.Unit {

    @Test(arguments: [[1, 1, 1, 2, 2, 2, 3, 3, 3], [1, 2, 3, 4, 5, 6, 7, 8, 2], [9, 9, 9, 9, 9, 9, 9, 9, 0]] as [[UInt8]])
    func `digits whose weighted sum is a multiple of 11 pass`(digits: [UInt8]) {
        #expect(NL.BTWID.Eleven.isSatisfied(by: digits))
    }

    @Test(arguments: [[1, 2, 3, 4, 5, 6, 7, 8, 9], [1, 1, 1, 2, 2, 2, 3, 3, 4], [1, 2, 3, 4, 5, 6, 7, 2, 8]] as [[UInt8]])
    func `digits whose weighted sum is not a multiple of 11 fail`(digits: [UInt8]) {
        #expect(!NL.BTWID.Eleven.isSatisfied(by: digits))
    }

    @Test
    func `two digits are weighed by 2 and -1`() {
        #expect(NL.BTWID.Eleven.isSatisfied(by: [1, 2] as [UInt8]))
        #expect(NL.BTWID.Eleven.isSatisfied(by: [6, 1] as [UInt8]))
        #expect(!NL.BTWID.Eleven.isSatisfied(by: [2, 1] as [UInt8]))
    }

    @Test(arguments: [2, 9, 10, 11, 12, 13, 1000])
    func `digits of any length pass where their weighted sum is a multiple of 11`(length: Int) {
        for seed in 0..<100 {
            let digits = (0..<length).map { UInt8(($0 * 7 + $0 * $0 * seed + seed) % 10) }
            var sum = -Int(digits[length - 1])
            for (offset, digit) in digits.dropLast().enumerated() { sum += Int(digit) * (length - offset) }
            #expect(NL.BTWID.Eleven.isSatisfied(by: digits) == sum.isMultiple(of: 11))
        }
    }

    @Test
    func `the highest digits pass where their weighted sum is a multiple of 11`() {
        for length in 2...100 {
            let sum = 9 * (length * (length + 1) / 2 - 2)
            #expect(NL.BTWID.Eleven.isSatisfied(by: repeatElement(9, count: length)) == sum.isMultiple(of: 11))
        }
    }

    @Test
    func `a leading zero does not change the result`() {
        let eight: [UInt8] = [1, 0, 0, 0, 0, 0, 2, 1]
        #expect(NL.BTWID.Eleven.isSatisfied(by: eight))
        #expect(NL.BTWID.Eleven.isSatisfied(by: [0] + eight))
    }
}

extension `NL.BTWID.Eleven Tests`.Test.`Edge Case` {

    @Test
    func `a weighted sum of zero is a multiple of 11`() {
        #expect(NL.BTWID.Eleven.isSatisfied(by: [0, 0, 0, 0, 0, 0, 0, 1, 2] as [UInt8]))
        #expect(NL.BTWID.Eleven.isSatisfied(by: [0, 0, 0, 0, 0, 0, 0, 0, 0] as [UInt8]))
    }

    @Test
    func `fewer than two digits fail`() {
        #expect(!NL.BTWID.Eleven.isSatisfied(by: [] as [UInt8]))
        #expect(!NL.BTWID.Eleven.isSatisfied(by: [0] as [UInt8]))
    }

    @Test
    func `a value above 9 fails`() {
        #expect(!NL.BTWID.Eleven.isSatisfied(by: [1, 1, 1, 2, 2, 2, 3, 3, 14] as [UInt8]))
    }
}
