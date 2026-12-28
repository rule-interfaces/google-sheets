import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClearBasicFilterRequest: Hashable, Sendable, JSON.Coded {
        @Named("sheetId")
        public var sheetId: Int32?

        public init(sheetId: Int32? = nil) {
            self.sheetId = sheetId
        }
    }
}
