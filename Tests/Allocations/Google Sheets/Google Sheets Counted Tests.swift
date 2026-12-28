#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Sheets
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failures and the refusal coder`() {
            let refusal = Google.Sheets.Failure.Refusal()
            let refused = HTTP.Router.Response(status: .notFound, headers: [], content: nil)
            Self.record("Google.Sheets.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Google.Sheets.Failure.unreachable(Google.Sheets.Failure.unreadable))
            }
            Self.record("Google.Sheets.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Google.Sheets.Failure.unreadable(HTTP.Router.Error.mismatch))
            }
            Self.record("Google.Sheets.Failure.Refusal.parse(_:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    Benchmark.consume(try refusal.parse(&response))
                } catch {}
            }
            Self.record("Google.Sheets.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    try refusal.serialize(.refused(.notFound, nil), into: &response)
                } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
