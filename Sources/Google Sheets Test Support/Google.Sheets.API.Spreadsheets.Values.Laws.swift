public import Google_Sheets

extension Google.Sheets.API.Spreadsheets.Values {
    public enum Laws {}
}

extension Google.Sheets.API.Spreadsheets.Values.Laws {
    public static func reads(_ call: Google.Sheets.API.Spreadsheets.Values.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Sheets.API.Spreadsheets.Values.router)
    }
}
