import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendedValue: Hashable, Sendable, JSON.Coded {
        @Named("boolValue")
        public var boolValue: Bool?
        @Named("errorValue")
        public var errorValue: Google.Sheets.ErrorValue?
        @Named("formulaValue")
        public var formulaValue: String?
        @Named("numberValue")
        public var numberValue: Double?
        @Named("stringValue")
        public var stringValue: String?

        public init(boolValue: Bool? = nil, errorValue: Google.Sheets.ErrorValue? = nil, formulaValue: String? = nil, numberValue: Double? = nil, stringValue: String? = nil) {
            self.boolValue = boolValue
            self.errorValue = errorValue
            self.formulaValue = formulaValue
            self.numberValue = numberValue
            self.stringValue = stringValue
        }
    }
}
