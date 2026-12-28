#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Sheets
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Get.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Get.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Search.route", expected: 3) {
                Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Search.route)
            }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Sheets.CopyTo.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Sheets.CopyTo.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.Append.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.Append.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.BatchClear.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.BatchClear.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.BatchClearByDataFilter.route", expected: 3) {
                Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.BatchClearByDataFilter.route)
            }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.BatchGet.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.BatchGet.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.BatchGetByDataFilter.route", expected: 3) {
                Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.BatchGetByDataFilter.route)
            }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.BatchUpdate.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.BatchUpdate.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.BatchUpdateByDataFilter.route", expected: 3) {
                Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.BatchUpdateByDataFilter.route)
            }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.Clear.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.Clear.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.Get.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.Get.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Values.Replace.route", expected: 3) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Values.Replace.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.BatchUpdate.route", expected: 2) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.BatchUpdate.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Create.route", expected: 2) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Create.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.Get.route", expected: 2) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.Get.route) }
            Self.record("GoogleSheetsContracts.API.Spreadsheets.GetByDataFilter.route", expected: 2) { Benchmark.consume(GoogleSheetsContracts.API.Spreadsheets.GetByDataFilter.route) }
        }
    }
#endif
