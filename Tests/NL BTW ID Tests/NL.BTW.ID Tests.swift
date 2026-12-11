import NL_BTW_ID
import Testing

enum `NL.BTW.ID Tests` {}

extension `NL.BTW.ID Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.BTW.ID Tests`.Test.Unit {

    @Test
    func `the Belastingdienst's sole-proprietor example passes MOD 97-10`() throws {
        #expect(try NL.BTW.ID("NL000099998B57").value == "NL000099998B57")
    }

    @Test(arguments: ["NL123456782B01", "NL111222333B01"])
    func `numbers whose fiscal number passes the eleven test are accepted`(text: String) throws {
        #expect(try NL.BTW.ID(text).value == text)
    }

    @Test(arguments: 0...99)
    func `under the eleven test the last two digits are not checked`(suffix: Int) throws {
        let text = "NL123456782B" + (suffix < 10 ? "0" : "") + String(suffix)
        #expect(try NL.BTW.ID(text).value == text)
    }

    @Test(arguments: ["NL123456789B01", "NL000099998B58"])
    func `numbers passing neither check are refused`(text: String) {
        #expect(throws: NL.BTW.ID.Error.invalidChecksum) {
            try NL.BTW.ID(text)
        }
    }
}

extension `NL.BTW.ID Tests`.Test.`Edge Case` {

    @Test
    func `the fiscal number alone is refused`() {
        #expect(throws: NL.BTW.ID.Error.invalidLength(9)) {
            try NL.BTW.ID("123456782")
        }
    }

    @Test(arguments: ["BE123456782B01", "nl123456782B01", "NL123456782b01", "NL12345678XB01", "NL123456782B0X"])
    func `text outside NL, nine digits, B, two digits is refused`(text: String) {
        #expect(throws: NL.BTW.ID.Error.invalidFormat) {
            try NL.BTW.ID(text)
        }
    }

    @Test
    func `spaces are refused`() {
        #expect(throws: NL.BTW.ID.Error.invalidLength(16)) {
            try NL.BTW.ID("NL 123456782 B01")
        }
    }

    @Test(arguments: ["NL000000000B00", "NL000000000B73"])
    func `nine zero digits are refused even where MOD 97-10 holds`(text: String) {
        #expect(throws: NL.BTW.ID.Error.invalidChecksum) {
            try NL.BTW.ID(text)
        }
    }
}
