import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceRefreshMonthlySchedule: Hashable, Sendable, JSON.Coded {
        @Named("daysOfMonth")
        public var daysOfMonth: [Int32]?
        @Named("startTime")
        public var startTime: Google.Sheets.TimeOfDay?

        public init(daysOfMonth: [Int32]? = nil, startTime: Google.Sheets.TimeOfDay? = nil) {
            self.daysOfMonth = daysOfMonth
            self.startTime = startTime
        }
    }
}
