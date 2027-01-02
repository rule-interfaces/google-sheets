public import Google_Sheets

extension Google.Sheets.API.Spreadsheets.Sheets {
    public enum Laws {}
}

extension Google.Sheets.API.Spreadsheets.Sheets.Laws {
    public static func reads(_ call: Google.Sheets.API.Spreadsheets.Sheets.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Sheets.API.Spreadsheets.Sheets.router)
    }
}
