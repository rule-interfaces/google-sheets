import Google_Sheets
import Google_Sheets_Test_Support
import Testing

@Suite struct `Google.Sheets.API.Laws Tests` {}

extension `Google.Sheets.API.Laws Tests` {
    static let calls: [(call: Google.Sheets.API.Call, method: HTTP.Method, target: String)] = [
        (.spreadsheets(.get(.init(spreadsheetId: "s", .init()))), .get, "/v4/spreadsheets/s"),
        (.spreadsheets(.batchUpdate(.init(spreadsheetId: "s", .init(), .init(requests: [])))), .post, "/v4/spreadsheets/s:batchUpdate"),
        (.spreadsheets(.values(.get(.init(spreadsheetId: "s", range: "A1:B2", .init())))), .get, "/v4/spreadsheets/s/values/A1:B2"),
        (.spreadsheets(.values(.append(.init(spreadsheetId: "s", range: "A1:B2", .init(), .init())))), .post, "/v4/spreadsheets/s/values/A1:B2:append"),
        (.spreadsheets(.values(.clear(.init(spreadsheetId: "s", range: "A1", .init(), .object([]))))), .post, "/v4/spreadsheets/s/values/A1:clear"),
        (.spreadsheets(.values(.batchGet(.init(spreadsheetId: "s", .init(ranges: ["A1", "B2"]))))), .get, "/v4/spreadsheets/s/values:batchGet?ranges=A1&ranges=B2"),
        (.spreadsheets(.sheets(.copyTo(.init(spreadsheetId: "s", sheetId: 7, .init(), .init(destinationSpreadsheetId: "t"))))), .post, "/v4/spreadsheets/s/sheets/7:copyTo"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.Sheets.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.Sheets.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.Sheets.API.Laws.reads(call))
    }
}

extension `Google.Sheets.API.Laws Tests` {
    @Test
    func `a call of each nested interface is read back by its own router`() throws {
        #expect(try Google.Sheets.API.Spreadsheets.Laws.reads(.values(.get(.init(spreadsheetId: "s", range: "A1", .init())))))
        #expect(try Google.Sheets.API.Spreadsheets.DeveloperMetadata.Laws.reads(.get(.init(spreadsheetId: "s", metadataId: 1, .init()))))
        #expect(try Google.Sheets.API.Spreadsheets.Sheets.Laws.reads(.copyTo(.init(spreadsheetId: "s", sheetId: 7, .init(), .init(destinationSpreadsheetId: "t")))))
        #expect(try Google.Sheets.API.Spreadsheets.Values.Laws.reads(.get(.init(spreadsheetId: "s", range: "A1", .init()))))
    }
}
