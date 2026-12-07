import NL_BTW_ID
import Testing

enum `NL.BTW.ID.Eleven Tests` {}

extension `NL.BTW.ID.Eleven Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.BTW.ID.Eleven Tests`.Test.Unit {

    @Test(arguments: [[1, 1, 1, 2, 2, 2, 3, 3, 3], [1, 2, 3, 4, 5, 6, 7, 8, 2], [9, 9, 9, 9, 9, 9, 9, 9, 0]] as [[UInt8]])
    func `digits whose weighted sum is a multiple of 11 pass`(digits: [UInt8]) {
        #expect(NL.BTW.ID.Eleven.isSatisfied(by: digits))
    }

    @Test(arguments: [[1, 2, 3, 4, 5, 6, 7, 8, 9], [1, 1, 1, 2, 2, 2, 3, 3, 4], [1, 2, 3, 4, 5, 6, 7, 2, 8]] as [[UInt8]])
    func `digits whose weighted sum is not a multiple of 11 fail`(digits: [UInt8]) {
        #expect(!NL.BTW.ID.Eleven.isSatisfied(by: digits))
    }

    @Test
    func `a leading zero does not change the result`() {
        let eight: [UInt8] = [1, 0, 0, 0, 0, 0, 2, 1]
        #expect(NL.BTW.ID.Eleven.isSatisfied(by: eight))
        #expect(NL.BTW.ID.Eleven.isSatisfied(by: [0] + eight))
    }
}

extension `NL.BTW.ID.Eleven Tests`.Test.`Edge Case` {

    @Test
    func `a weighted sum of zero is a multiple of 11`() {
        #expect(NL.BTW.ID.Eleven.isSatisfied(by: [0, 0, 0, 0, 0, 0, 0, 1, 2] as [UInt8]))
        #expect(NL.BTW.ID.Eleven.isSatisfied(by: [0, 0, 0, 0, 0, 0, 0, 0, 0] as [UInt8]))
    }

    @Test
    func `fewer than two digits fail`() {
        #expect(!NL.BTW.ID.Eleven.isSatisfied(by: [] as [UInt8]))
        #expect(!NL.BTW.ID.Eleven.isSatisfied(by: [0] as [UInt8]))
    }

    @Test
    func `a value above 9 fails`() {
        #expect(!NL.BTW.ID.Eleven.isSatisfied(by: [1, 1, 1, 2, 2, 2, 3, 3, 14] as [UInt8]))
    }
}
