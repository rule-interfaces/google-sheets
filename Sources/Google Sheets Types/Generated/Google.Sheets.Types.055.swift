import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CutPasteRequest: Hashable, Sendable, JSON.Coded {
        public var destination: Google.Sheets.GridCoordinate?
        @Named("pasteType")
        public var pasteType: Google.Sheets.CutPasteRequest.PasteType?
        public var source: Google.Sheets.GridRange?

        public init(destination: Google.Sheets.GridCoordinate? = nil, pasteType: Google.Sheets.CutPasteRequest.PasteType? = nil, source: Google.Sheets.GridRange? = nil) {
            self.destination = destination
            self.pasteType = pasteType
            self.source = source
        }
    }
}

extension Google.Sheets.CutPasteRequest.PasteType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASTE_NORMAL": .pasteNormal
            case "PASTE_VALUES": .pasteValues
            case "PASTE_FORMAT": .pasteFormat
            case "PASTE_NO_BORDERS": .pasteNoBorders
            case "PASTE_FORMULA": .pasteFormula
            case "PASTE_DATA_VALIDATION": .pasteDataValidation
            case "PASTE_CONDITIONAL_FORMATTING": .pasteConditionalFormatting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pasteNormal: "PASTE_NORMAL"
        case .pasteValues: "PASTE_VALUES"
        case .pasteFormat: "PASTE_FORMAT"
        case .pasteNoBorders: "PASTE_NO_BORDERS"
        case .pasteFormula: "PASTE_FORMULA"
        case .pasteDataValidation: "PASTE_DATA_VALIDATION"
        case .pasteConditionalFormatting: "PASTE_CONDITIONAL_FORMATTING"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.CutPasteRequest {
    public enum PasteType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pasteNormal
        case pasteValues
        case pasteFormat
        case pasteNoBorders
        case pasteFormula
        case pasteDataValidation
        case pasteConditionalFormatting
        case other(String)
    }
}
