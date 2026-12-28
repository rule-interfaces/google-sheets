public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasteDataRequest: Hashable, Sendable, JSON.Coded {
        public var coordinate: Google.Sheets.GridCoordinate?
        public var data: String?
        public var delimiter: String?
        public var html: Bool?
        public var type: Google.Sheets.PasteDataRequest.TypeValue?

        public init(coordinate: Google.Sheets.GridCoordinate? = nil, data: String? = nil, delimiter: String? = nil, html: Bool? = nil, type: Google.Sheets.PasteDataRequest.TypeValue? = nil) {
            self.coordinate = coordinate
            self.data = data
            self.delimiter = delimiter
            self.html = html
            self.type = type
        }
    }
}

extension Google.Sheets.PasteDataRequest.TypeValue {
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

extension Google.Sheets.PasteDataRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
