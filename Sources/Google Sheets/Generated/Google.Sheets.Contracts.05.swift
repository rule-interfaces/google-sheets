public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleSheetsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var spreadsheets: GoogleSheetsContracts.API.Spreadsheets { get }
        }
    }
}

extension GoogleSheetsContracts.API: HTTP.Interface {}
