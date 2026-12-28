#if HTTPClient
    import Byte
    import Google_Sheets
    import Google_Sheets_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import JSON
    import Synchronization
    import Testing

    @Suite struct `Google.Sheets Client Tests` {}

    extension `Google.Sheets Client Tests` {
        @Test(
            arguments: [
                (origin: nil, address: "https://sheets.googleapis.com"),
                (origin: "https://sheets.example.com", address: "https://sheets.example.com"),
            ] as [(origin: String?, address: String)]
        )
        func `writing a range is one request with its method, address, token and body`(origin: String?, address: String) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"updatedCells":3}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client =
                if let origin {
                    try Google.Sheets.client(access: access, origin: IETF.RFC.`3986`.URI(origin), over: network)
                } else {
                    try Google.Sheets.client(access: access, over: network)
                }

            let reply = try await Google.Sheets.Path(Google.Sheets.API(over: client)).spreadsheet("s").range("A1:C1")
                .replace(
                    .init(valueInputOption: .raw),
                    .init(values: [["Total", 12.5, true]])
                )

            #expect(reply.updatedCells == 3)
            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .put)
            #expect(request.target.reference == address + "/v4/spreadsheets/s/values/A1:C1?valueInputOption=RAW")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"values":[["Total",12.5,true]]}"#
            )
        }
    }
#endif
