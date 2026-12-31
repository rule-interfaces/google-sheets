#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Google_Sheets_Types
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Google.Sheets.Indirect.init(_:)", expected: 1) { Benchmark.consume(Google.Sheets.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Google.Sheets.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Google.Sheets.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Google.Sheets.Indirect<Swift.Int64>.coder
                let value = Google.Sheets.Indirect<Swift.Int64>(1)
                var buffer = Google.Sheets.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Google.Sheets.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
