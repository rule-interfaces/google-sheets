import JSON
import JSON_Macros

extension Google.Sheets.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.Sheets.Failure.Explanation
    }
}
