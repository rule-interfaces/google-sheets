public import Google_Sheets

extension Google.Sheets.API.Spreadsheets.DeveloperMetadata {
    public enum Laws {}
}

extension Google.Sheets.API.Spreadsheets.DeveloperMetadata.Laws {
    public static func reads(_ call: Google.Sheets.API.Spreadsheets.DeveloperMetadata.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Sheets.API.Spreadsheets.DeveloperMetadata.router)
    }
}
