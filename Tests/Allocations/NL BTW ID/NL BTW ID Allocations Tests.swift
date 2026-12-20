#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import NL_BTW_ID
    import Testing

    extension Allocations {
        @Test
        func `NL.BTWID.init(_:)`() {
            Self.record("NL.BTWID.init(_:)", expected: 0) {
                do { Benchmark.consume(try NL.BTWID("NL123456782B01")) } catch {}
            }
        }

        @Test
        func `NL.BTWID.description`() throws {
            let id = try NL.BTWID("NL123456782B01")
            Self.record("NL.BTWID.description", expected: 0) { Benchmark.consume(id.description) }
        }

        @Test
        func `NL.BTWID.Eleven.isSatisfied(by:)`() {
            let digits: [UInt8] = [1, 2, 3, 4, 5, 6, 7, 8, 2]
            Self.record("NL.BTWID.Eleven.isSatisfied(by:)", expected: 0) {
                Benchmark.consume(NL.BTWID.Eleven.isSatisfied(by: digits))
            }
        }
    }
#endif
