import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceRefreshWeeklySchedule: Hashable, Sendable, JSON.Coded {
        @Named("daysOfWeek")
        public var daysOfWeek: [Google.Sheets.DataSourceRefreshWeeklySchedule.DaysOfWeek]?
        @Named("startTime")
        public var startTime: Google.Sheets.TimeOfDay?

        public init(daysOfWeek: [Google.Sheets.DataSourceRefreshWeeklySchedule.DaysOfWeek]? = nil, startTime: Google.Sheets.TimeOfDay? = nil) {
            self.daysOfWeek = daysOfWeek
            self.startTime = startTime
        }
    }
}

extension Google.Sheets.DataSourceRefreshWeeklySchedule.DaysOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAY_OF_WEEK_UNSPECIFIED": .dayOfWeekUnspecified
            case "MONDAY": .monday
            case "TUESDAY": .tuesday
            case "WEDNESDAY": .wednesday
            case "THURSDAY": .thursday
            case "FRIDAY": .friday
            case "SATURDAY": .saturday
            case "SUNDAY": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dayOfWeekUnspecified: "DAY_OF_WEEK_UNSPECIFIED"
        case .monday: "MONDAY"
        case .tuesday: "TUESDAY"
        case .wednesday: "WEDNESDAY"
        case .thursday: "THURSDAY"
        case .friday: "FRIDAY"
        case .saturday: "SATURDAY"
        case .sunday: "SUNDAY"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataSourceRefreshWeeklySchedule {
    public enum DaysOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dayOfWeekUnspecified
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}
