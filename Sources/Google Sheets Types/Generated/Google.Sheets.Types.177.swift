public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeOfDay: Hashable, Sendable, JSON.Coded {
        public var hours: Int32?
        public var minutes: Int32?
        public var nanos: Int32?
        public var seconds: Int32?

        public init(hours: Int32? = nil, minutes: Int32? = nil, nanos: Int32? = nil, seconds: Int32? = nil) {
            self.hours = hours
            self.minutes = minutes
            self.nanos = nanos
            self.seconds = seconds
        }
    }
}
