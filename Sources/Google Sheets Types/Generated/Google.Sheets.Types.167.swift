public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateSheetResponse: Hashable, Sendable, JSON.Coded {
        public var properties: Google.Sheets.SheetProperties?

        public init(properties: Google.Sheets.SheetProperties? = nil) {
            self.properties = properties
        }
    }
}
