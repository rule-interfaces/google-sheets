import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceRefreshDailySchedule: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Google.Sheets.TimeOfDay?

        public init(startTime: Google.Sheets.TimeOfDay? = nil) {
            self.startTime = startTime
        }
    }
}
