import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindReplaceResponse: Hashable, Sendable, JSON.Coded {
        @Named("formulasChanged")
        public var formulasChanged: Int32?
        @Named("occurrencesChanged")
        public var occurrencesChanged: Int32?
        @Named("rowsChanged")
        public var rowsChanged: Int32?
        @Named("sheetsChanged")
        public var sheetsChanged: Int32?
        @Named("valuesChanged")
        public var valuesChanged: Int32?

        public init(formulasChanged: Int32? = nil, occurrencesChanged: Int32? = nil, rowsChanged: Int32? = nil, sheetsChanged: Int32? = nil, valuesChanged: Int32? = nil) {
            self.formulasChanged = formulasChanged
            self.occurrencesChanged = occurrencesChanged
            self.rowsChanged = rowsChanged
            self.sheetsChanged = sheetsChanged
            self.valuesChanged = valuesChanged
        }
    }
}
