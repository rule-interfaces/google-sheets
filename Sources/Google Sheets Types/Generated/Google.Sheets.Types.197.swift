import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChipRun: Hashable, Sendable, JSON.Coded {
        public var chip: Google.Sheets.Chip?
        @Named("startIndex")
        public var startIndex: Int32?

        public init(chip: Google.Sheets.Chip? = nil, startIndex: Int32? = nil) {
            self.chip = chip
            self.startIndex = startIndex
        }
    }
}
