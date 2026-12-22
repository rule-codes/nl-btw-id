import NL_BTW_ID
import Testing

enum `NL.BTWID Tests` {}

extension `NL.BTWID Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `NL.BTWID Tests`.Test.Unit {

    @Test
    func `the Belastingdienst's sole-proprietor example passes MOD 97-10`() throws {
        #expect(try NL.BTWID("NL000099998B57").value == "NL000099998B57")
    }

    @Test(arguments: ["NL123456782B01", "NL111222333B01"])
    func `numbers whose fiscal number passes the eleven test are accepted`(text: String) throws {
        #expect(try NL.BTWID(text).value == text)
    }

    @Test(arguments: 0...99)
    func `under the eleven test the last two digits are not checked`(suffix: Int) throws {
        let text = "NL123456782B" + (suffix < 10 ? "0" : "") + String(suffix)
        #expect(try NL.BTWID(text).value == text)
    }

    @Test(arguments: ["NL123456789B01", "NL000099998B58"])
    func `numbers passing neither check are refused`(text: String) {
        #expect(throws: NL.BTWID.Error.invalidChecksum) {
            try NL.BTWID(text)
        }
    }

    @Test(arguments: ["NL000099998B57", "NL123456782B01"])
    func `the description is the number itself, which reads back`(text: String) throws {
        let value = try NL.BTWID(text)
        #expect(String(describing: value) == text)
        #expect(try NL.BTWID(String(describing: value)) == value)
    }
}

extension `NL.BTWID Tests`.Test.`Edge Case` {

    @Test
    func `the fiscal number alone is refused`() {
        #expect(throws: NL.BTWID.Error.invalidLength(9)) {
            try NL.BTWID("123456782")
        }
    }

    @Test(arguments: ["BE123456782B01", "nl123456782B01", "NL123456782b01", "NL12345678XB01", "NL123456782B0X"])
    func `text outside NL, nine digits, B, two digits is refused`(text: String) {
        #expect(throws: NL.BTWID.Error.invalidFormat) {
            try NL.BTWID(text)
        }
    }

    @Test
    func `spaces are refused`() {
        #expect(throws: NL.BTWID.Error.invalidLength(16)) {
            try NL.BTWID("NL 123456782 B01")
        }
    }

    @Test(arguments: ["NL000000000B00", "NL000000000B73"])
    func `nine zero digits are refused even where MOD 97-10 holds`(text: String) {
        #expect(throws: NL.BTWID.Error.invalidChecksum) {
            try NL.BTWID(text)
        }
    }
}
