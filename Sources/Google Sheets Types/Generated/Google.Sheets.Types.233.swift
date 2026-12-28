import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataLabel: Hashable, Sendable, JSON.Coded {
        @Named("customLabelData")
        public var customLabelData: Google.Sheets.ChartData?
        public var placement: Google.Sheets.DataLabel.Placement?
        @Named("textFormat")
        public var textFormat: Google.Sheets.TextFormat?
        public var type: Google.Sheets.DataLabel.TypeValue?

        public init(
            customLabelData: Google.Sheets.ChartData? = nil,
            placement: Google.Sheets.DataLabel.Placement? = nil,
            textFormat: Google.Sheets.TextFormat? = nil,
            type: Google.Sheets.DataLabel.TypeValue? = nil
        ) {
            self.customLabelData = customLabelData
            self.placement = placement
            self.textFormat = textFormat
            self.type = type
        }
    }
}

extension Google.Sheets.DataLabel.Placement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_LABEL_PLACEMENT_UNSPECIFIED": .dataLabelPlacementUnspecified
            case "CENTER": .center
            case "LEFT": .left
            case "RIGHT": .right
            case "ABOVE": .above
            case "BELOW": .below
            case "INSIDE_END": .insideEnd
            case "INSIDE_BASE": .insideBase
            case "OUTSIDE_END": .outsideEnd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataLabelPlacementUnspecified: "DATA_LABEL_PLACEMENT_UNSPECIFIED"
        case .center: "CENTER"
        case .left: "LEFT"
        case .right: "RIGHT"
        case .above: "ABOVE"
        case .below: "BELOW"
        case .insideEnd: "INSIDE_END"
        case .insideBase: "INSIDE_BASE"
        case .outsideEnd: "OUTSIDE_END"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataLabel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_LABEL_TYPE_UNSPECIFIED": .dataLabelTypeUnspecified
            case "NONE": .none
            case "DATA": .data
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataLabelTypeUnspecified: "DATA_LABEL_TYPE_UNSPECIFIED"
        case .none: "NONE"
        case .data: "DATA"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataLabel {
    public enum Placement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataLabelPlacementUnspecified
        case center
        case left
        case right
        case above
        case below
        case insideEnd
        case insideBase
        case outsideEnd
        case other(String)
    }
}

extension Google.Sheets.DataLabel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataLabelTypeUnspecified
        case none
        case data
        case custom
        case other(String)
    }
}
