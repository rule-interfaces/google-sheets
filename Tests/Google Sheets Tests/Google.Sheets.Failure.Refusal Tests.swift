import Byte
import Google_Sheets
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.Sheets.Failure.Refusal Tests` {}

extension `Google.Sheets.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.Sheets.Path {
        Google.Sheets.Path(
            Google.Sheets.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: [Byte](utf8: body))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, status, words and details`() async {
        let sheets = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "Resource not found (resource=s).", "status": "NOT_FOUND",
                       "details": [{"@type": "type.googleapis.com/google.rpc.ErrorInfo"}]}}
            """
        )
        await #expect {
            _ = try await sheets.spreadsheet("s").range("A1").get()
        } throws: { error in
            guard case Google.Sheets.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.status == "NOT_FOUND"
                && explanation.message == "Resource not found (resource=s)." && explanation.details?.count == 1
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.Sheets.Failure.refused(.badGateway, nil)) {
            _ = try await Self.answering(.badGateway, "<html>").spreadsheet("s").range("A1").get()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.Sheets.Failure.Refusal()
        let failure = Google.Sheets.Failure.refused(.conflict, .init(code: 409, message: "Exists.", status: "ALREADY_EXISTS"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}

extension `Google.Sheets.Failure.Refusal Tests` {

    @Test
    func `a refusal inside a list keeps Google's explanation`() throws {
        var response = HTTP.Router.Response(
            status: .badRequest,
            headers: [],
            content: [Byte](utf8: #"[{"error": {"code": 400, "message": "Bad query.", "status": "INVALID_ARGUMENT"}}]"#)
        )
        let failure = try Google.Sheets.Failure.Refusal().parse(&response)
        #expect(failure == .refused(.badRequest, .init(code: 400, message: "Bad query.", status: "INVALID_ARGUMENT")))
    }
}
