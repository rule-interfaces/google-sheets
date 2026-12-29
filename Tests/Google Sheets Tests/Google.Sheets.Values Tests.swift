import Byte
import Google_Sheets
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import JSON
import Testing

@Suite struct `Google.Sheets.Values Tests` {}

extension `Google.Sheets.Values Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Sheets.Path {
        Google.Sheets.Path(
            Google.Sheets.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a read range gives numbers, texts, truth values and empty cells in one list`() async throws {
        let sheets = Self.answering(
            .ok,
            """
            {"range": "Sheet1!A1:C2", "majorDimension": "ROWS",
             "values": [["Total", 12.5, true], ["", -3, false]]}
            """
        )
        let reply = try await sheets.spreadsheet("s").range("Sheet1!A1:C2").get()
        #expect(reply.range == "Sheet1!A1:C2")
        #expect(reply.majorDimension == .rows)
        let values = try #require(reply.values)
        #expect(values.count == 2)
        #expect(values.first == ["Total", 12.5, true])
        #expect(values.last == ["", -3, false])
    }

    @Test
    func `the values that the description gives as its example are read, written and read again`() throws {
        let range = try Google.Sheets.ValueRange(jsonString: #"{"range":"A1:B2","values":[[1,2],[3,4]]}"#)
        #expect(range.values == [[1, 2], [3, 4]])
        let again = try Google.Sheets.ValueRange.coder.parse(json: try Google.Sheets.ValueRange.coder.json(range))
        #expect(again == range)
    }

    @Test
    func `a mask of two paths is made and sent with the package's one import`() throws {
        let mask = try #require(Google.ProtocolBuffers.FieldMask(jsonPaths: ["title", "gridProperties"]))
        let fields = try Coder.Text(mask)
        #expect(fields.text == "title,gridProperties")
        let update = Google.Sheets.UpdateNamedRangeRequest(fields: fields)
        let again = try Google.Sheets.UpdateNamedRangeRequest.coder.parse(json: try Google.Sheets.UpdateNamedRangeRequest.coder.json(update))
        #expect(again.fields?.value == mask)
    }
}
