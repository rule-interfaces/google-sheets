public import Google_Sheets_Types

extension Google.Sheets.Path {
    public struct Spreadsheets: Sendable {
        package let contract: GoogleSheetsContracts.API
    }
}

extension Google.Sheets.Path {
    public var spreadsheets: Google.Sheets.Path.Spreadsheets { .init(contract: contract) }
}

extension Google.Sheets.Path.Spreadsheets {
    public func create(
        fields: String? = nil,
        comments: [Google.Sheets.CommentThread]? = nil,
        commentsViewMode: GoogleSheetsContracts.API.Spreadsheets.Request.Create.CommentsViewMode? = nil,
        dataSourceSchedules: [Google.Sheets.DataSourceRefreshSchedule]? = nil,
        dataSources: [Google.Sheets.DataSource]? = nil,
        developerMetadata: [Google.Sheets.DeveloperMetadata]? = nil,
        namedRanges: [Google.Sheets.NamedRange]? = nil,
        properties: Google.Sheets.SpreadsheetProperties? = nil,
        sheets: [Google.Sheets.Sheet]? = nil,
        spreadsheetId: String? = nil,
        spreadsheetUrl: String? = nil
    ) async throws(Google.Sheets.Failure) -> Google.Sheets.Spreadsheet {
        try await self.contract.spreadsheets.create(
            GoogleSheetsContracts.API.Spreadsheets.Request.CreateQuery(fields: fields),
            GoogleSheetsContracts.API.Spreadsheets.Request.Create(
                comments: comments,
                commentsViewMode: commentsViewMode,
                dataSourceSchedules: dataSourceSchedules,
                dataSources: dataSources,
                developerMetadata: developerMetadata,
                namedRanges: namedRanges,
                properties: properties,
                sheets: sheets,
                spreadsheetId: spreadsheetId,
                spreadsheetUrl: spreadsheetUrl
            )
        )
    }
}
