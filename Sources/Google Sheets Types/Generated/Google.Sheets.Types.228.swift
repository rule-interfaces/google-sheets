import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotValue: Hashable, Sendable, JSON.Coded {
        @Named("calculatedDisplayType")
        public var calculatedDisplayType: Google.Sheets.PivotValue.CalculatedDisplayType?
        @Named("dataSourceColumnReference")
        public var dataSourceColumnReference: Google.Sheets.DataSourceColumnReference?
        public var formula: String?
        public var name: String?
        @Named("sourceColumnOffset")
        public var sourceColumnOffset: Int32?
        @Named("summarizeFunction")
        public var summarizeFunction: Google.Sheets.PivotValue.SummarizeFunction?

        public init(
            calculatedDisplayType: Google.Sheets.PivotValue.CalculatedDisplayType? = nil,
            dataSourceColumnReference: Google.Sheets.DataSourceColumnReference? = nil,
            formula: String? = nil,
            name: String? = nil,
            sourceColumnOffset: Int32? = nil,
            summarizeFunction: Google.Sheets.PivotValue.SummarizeFunction? = nil
        ) {
            self.calculatedDisplayType = calculatedDisplayType
            self.dataSourceColumnReference = dataSourceColumnReference
            self.formula = formula
            self.name = name
            self.sourceColumnOffset = sourceColumnOffset
            self.summarizeFunction = summarizeFunction
        }
    }
}

extension Google.Sheets.PivotValue.CalculatedDisplayType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIVOT_VALUE_CALCULATED_DISPLAY_TYPE_UNSPECIFIED": .pivotValueCalculatedDisplayTypeUnspecified
            case "PERCENT_OF_ROW_TOTAL": .percentOfRowTotal
            case "PERCENT_OF_COLUMN_TOTAL": .percentOfColumnTotal
            case "PERCENT_OF_GRAND_TOTAL": .percentOfGrandTotal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pivotValueCalculatedDisplayTypeUnspecified: "PIVOT_VALUE_CALCULATED_DISPLAY_TYPE_UNSPECIFIED"
        case .percentOfRowTotal: "PERCENT_OF_ROW_TOTAL"
        case .percentOfColumnTotal: "PERCENT_OF_COLUMN_TOTAL"
        case .percentOfGrandTotal: "PERCENT_OF_GRAND_TOTAL"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.PivotValue.SummarizeFunction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIVOT_STANDARD_VALUE_FUNCTION_UNSPECIFIED": .pivotStandardValueFunctionUnspecified
            case "SUM": .sum
            case "COUNTA": .counta
            case "COUNT": .count
            case "COUNTUNIQUE": .countunique
            case "AVERAGE": .average
            case "MAX": .max
            case "MIN": .min
            case "MEDIAN": .median
            case "PRODUCT": .product
            case "STDEV": .stdev
            case "STDEVP": .stdevp
            case "VAR": .`var`
            case "VARP": .varp
            case "CUSTOM": .custom
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pivotStandardValueFunctionUnspecified: "PIVOT_STANDARD_VALUE_FUNCTION_UNSPECIFIED"
        case .sum: "SUM"
        case .counta: "COUNTA"
        case .count: "COUNT"
        case .countunique: "COUNTUNIQUE"
        case .average: "AVERAGE"
        case .max: "MAX"
        case .min: "MIN"
        case .median: "MEDIAN"
        case .product: "PRODUCT"
        case .stdev: "STDEV"
        case .stdevp: "STDEVP"
        case .`var`: "VAR"
        case .varp: "VARP"
        case .custom: "CUSTOM"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.PivotValue {
    public enum CalculatedDisplayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pivotValueCalculatedDisplayTypeUnspecified
        case percentOfRowTotal
        case percentOfColumnTotal
        case percentOfGrandTotal
        case other(String)
    }
}

extension Google.Sheets.PivotValue {
    public enum SummarizeFunction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pivotStandardValueFunctionUnspecified
        case sum
        case counta
        case count
        case countunique
        case average
        case max
        case min
        case median
        case product
        case stdev
        case stdevp
        case `var`
        case varp
        case custom
        case none
        case other(String)
    }
}
