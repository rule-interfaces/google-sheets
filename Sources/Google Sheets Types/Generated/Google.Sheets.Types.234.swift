import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartData: Hashable, Sendable, JSON.Coded {
        @Named("aggregateType")
        public var aggregateType: Google.Sheets.ChartData.AggregateType?
        @Named("columnReference")
        public var columnReference: Google.Sheets.DataSourceColumnReference?
        @Named("groupRule")
        public var groupRule: Google.Sheets.ChartGroupRule?
        @Named("sourceRange")
        public var sourceRange: Google.Sheets.ChartSourceRange?

        public init(
            aggregateType: Google.Sheets.ChartData.AggregateType? = nil,
            columnReference: Google.Sheets.DataSourceColumnReference? = nil,
            groupRule: Google.Sheets.ChartGroupRule? = nil,
            sourceRange: Google.Sheets.ChartSourceRange? = nil
        ) {
            self.aggregateType = aggregateType
            self.columnReference = columnReference
            self.groupRule = groupRule
            self.sourceRange = sourceRange
        }
    }
}

extension Google.Sheets.ChartData.AggregateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHART_AGGREGATE_TYPE_UNSPECIFIED": .chartAggregateTypeUnspecified
            case "AVERAGE": .average
            case "COUNT": .count
            case "MAX": .max
            case "MEDIAN": .median
            case "MIN": .min
            case "SUM": .sum
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chartAggregateTypeUnspecified: "CHART_AGGREGATE_TYPE_UNSPECIFIED"
        case .average: "AVERAGE"
        case .count: "COUNT"
        case .max: "MAX"
        case .median: "MEDIAN"
        case .min: "MIN"
        case .sum: "SUM"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ChartData {
    public enum AggregateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chartAggregateTypeUnspecified
        case average
        case count
        case max
        case median
        case min
        case sum
        case other(String)
    }
}
