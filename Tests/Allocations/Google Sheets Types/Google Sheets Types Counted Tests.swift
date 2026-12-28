#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Google_Sheets_Types
    import JSON
    import Testing

    extension Allocations {
        static func parse(_ text: [Byte], with codec: Google.Sheets.Indirect<Google.Sheets.CellData>.Codec) {
            let span = text.span
            var stream = JSON.Span.Stream(span)
            do throws(JSON.Error) {
                Benchmark.consume(try codec.parse(&stream))
            } catch {}
        }

        @Test
        func `The box of a type that contains itself`() {
            Self.record("Google.Sheets.Indirect.init(_:)", expected: 1) {
                Benchmark.consume(Google.Sheets.Indirect(Google.Sheets.CellData()))
            }
        }

        @Test
        func `The codec of the box of a type that contains itself`() {
            let text = [Byte](utf8: "{}")
            let codec = Google.Sheets.Indirect<Google.Sheets.CellData>.Codec()
            Self.record("Google.Sheets.Indirect.Codec.parse(_:)", expected: 1) {
                Self.parse(text, with: codec)
            }
        }
    }
#endif
