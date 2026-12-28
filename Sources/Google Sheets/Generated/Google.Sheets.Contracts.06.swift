public import Google_Sheets_Types

extension Google.Sheets {
    public struct Path: Sendable {
        package let contract: GoogleSheetsContracts.API

        public init(_ api: GoogleSheetsContracts.API) { contract = api }
    }
}
