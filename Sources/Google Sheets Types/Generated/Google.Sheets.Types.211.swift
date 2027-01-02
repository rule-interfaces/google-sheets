import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScorecardChartSpec: Hashable, Sendable, JSON.Coded {
        @Named("aggregateType")
        public var aggregateType: Google.Sheets.ScorecardChartSpec.AggregateType?
        @Named("baselineValueData")
        public var baselineValueData: Google.Sheets.ChartData?
        @Named("baselineValueFormat")
        public var baselineValueFormat: Google.Sheets.BaselineValueFormat?
        @Named("customFormatOptions")
        public var customFormatOptions: Google.Sheets.ChartCustomNumberFormatOptions?
        @Named("keyValueData")
        public var keyValueData: Google.Sheets.ChartData?
        @Named("keyValueFormat")
        public var keyValueFormat: Google.Sheets.KeyValueFormat?
        @Named("numberFormatSource")
        public var numberFormatSource: Google.Sheets.ScorecardChartSpec.NumberFormatSource?
        @Named("scaleFactor")
        public var scaleFactor: Google.ProtocolBuffers.Floating?

        @inline(never)
        public init(
            aggregateType: Google.Sheets.ScorecardChartSpec.AggregateType? = nil,
            baselineValueData: Google.Sheets.ChartData? = nil,
            baselineValueFormat: Google.Sheets.BaselineValueFormat? = nil,
            customFormatOptions: Google.Sheets.ChartCustomNumberFormatOptions? = nil,
            keyValueData: Google.Sheets.ChartData? = nil,
            keyValueFormat: Google.Sheets.KeyValueFormat? = nil,
            numberFormatSource: Google.Sheets.ScorecardChartSpec.NumberFormatSource? = nil,
            scaleFactor: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.aggregateType = aggregateType
            self.baselineValueData = baselineValueData
            self.baselineValueFormat = baselineValueFormat
            self.customFormatOptions = customFormatOptions
            self.keyValueData = keyValueData
            self.keyValueFormat = keyValueFormat
            self.numberFormatSource = numberFormatSource
            self.scaleFactor = scaleFactor
        }
    }
}

extension Google.Sheets.ScorecardChartSpec.AggregateType {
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

extension Google.Sheets.ScorecardChartSpec.NumberFormatSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHART_NUMBER_FORMAT_SOURCE_UNDEFINED": .chartNumberFormatSourceUndefined
            case "FROM_DATA": .fromData
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chartNumberFormatSourceUndefined: "CHART_NUMBER_FORMAT_SOURCE_UNDEFINED"
        case .fromData: "FROM_DATA"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ScorecardChartSpec {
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

extension Google.Sheets.ScorecardChartSpec {
    public enum NumberFormatSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chartNumberFormatSourceUndefined
        case fromData
        case custom
        case other(String)
    }
}
