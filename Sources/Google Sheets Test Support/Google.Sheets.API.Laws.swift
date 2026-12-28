public import Google_Sheets

extension Google.Sheets.API {
    public enum Laws {}
}

extension Google.Sheets.API.Laws {
    public static func reads(_ call: Google.Sheets.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.Sheets.API.router)
    }
}
