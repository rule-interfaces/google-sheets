import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceRefreshSchedule: Hashable, Sendable, JSON.Coded {
        @Named("dailySchedule")
        public var dailySchedule: Google.Sheets.DataSourceRefreshDailySchedule?
        public var enabled: Bool?
        @Named("monthlySchedule")
        public var monthlySchedule: Google.Sheets.DataSourceRefreshMonthlySchedule?
        @Named("nextRun")
        public var nextRun: Google.Sheets.Interval?
        @Named("refreshScope")
        public var refreshScope: Google.Sheets.DataSourceRefreshSchedule.RefreshScope?
        @Named("weeklySchedule")
        public var weeklySchedule: Google.Sheets.DataSourceRefreshWeeklySchedule?

        public init(
            dailySchedule: Google.Sheets.DataSourceRefreshDailySchedule? = nil,
            enabled: Bool? = nil,
            monthlySchedule: Google.Sheets.DataSourceRefreshMonthlySchedule? = nil,
            nextRun: Google.Sheets.Interval? = nil,
            refreshScope: Google.Sheets.DataSourceRefreshSchedule.RefreshScope? = nil,
            weeklySchedule: Google.Sheets.DataSourceRefreshWeeklySchedule? = nil
        ) {
            self.dailySchedule = dailySchedule
            self.enabled = enabled
            self.monthlySchedule = monthlySchedule
            self.nextRun = nextRun
            self.refreshScope = refreshScope
            self.weeklySchedule = weeklySchedule
        }
    }
}

extension Google.Sheets.DataSourceRefreshSchedule.RefreshScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_SOURCE_REFRESH_SCOPE_UNSPECIFIED": .dataSourceRefreshScopeUnspecified
            case "ALL_DATA_SOURCES": .allDataSources
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataSourceRefreshScopeUnspecified: "DATA_SOURCE_REFRESH_SCOPE_UNSPECIFIED"
        case .allDataSources: "ALL_DATA_SOURCES"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataSourceRefreshSchedule {
    public enum RefreshScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataSourceRefreshScopeUnspecified
        case allDataSources
        case other(String)
    }
}
