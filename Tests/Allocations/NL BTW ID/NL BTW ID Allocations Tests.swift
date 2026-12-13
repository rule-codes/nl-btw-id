#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import NL_BTW_ID
    import Testing

    extension Allocations {
        @Test
        func `NL.BTW.ID.init(_:)`() {
            Self.record("NL.BTW.ID.init(_:)", expected: 0) {
                do { Benchmark.consume(try NL.BTW.ID("NL123456782B01")) } catch {}
            }
        }

        @Test
        func `NL.BTW.ID.description`() throws {
            let id = try NL.BTW.ID("NL123456782B01")
            Self.record("NL.BTW.ID.description", expected: 0) { Benchmark.consume(id.description) }
        }

        @Test
        func `NL.BTW.ID.Eleven.isSatisfied(by:)`() {
            let digits: [UInt8] = [1, 2, 3, 4, 5, 6, 7, 8, 2]
            Self.record("NL.BTW.ID.Eleven.isSatisfied(by:)", expected: 0) {
                Benchmark.consume(NL.BTW.ID.Eleven.isSatisfied(by: digits))
            }
        }
    }
#endif
