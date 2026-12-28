import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chip: Hashable, Sendable, JSON.Coded {
        @Named("personProperties")
        public var personProperties: Google.Sheets.PersonProperties?
        @Named("richLinkProperties")
        public var richLinkProperties: Google.Sheets.RichLinkProperties?

        public init(personProperties: Google.Sheets.PersonProperties? = nil, richLinkProperties: Google.Sheets.RichLinkProperties? = nil) {
            self.personProperties = personProperties
            self.richLinkProperties = richLinkProperties
        }
    }
}
