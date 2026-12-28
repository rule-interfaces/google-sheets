import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CellData: Hashable, Sendable, JSON.Coded {
        @Named("chipRuns")
        public var chipRuns: [Google.Sheets.ChipRun]?
        @Named("dataSourceFormula")
        public var dataSourceFormula: Google.Sheets.DataSourceFormula?
        @Named("dataSourceTable")
        public var dataSourceTable: Google.Sheets.DataSourceTable?
        @Named("dataValidation")
        public var dataValidation: Google.Sheets.DataValidationRule?
        @Named("effectiveFormat")
        public var effectiveFormat: Google.Sheets.CellFormat?
        @Named("effectiveValue")
        public var effectiveValue: Google.Sheets.ExtendedValue?
        @Named("formattedValue")
        public var formattedValue: String?
        public var hyperlink: String?
        public var note: String?
        @Named("pivotTable")
        public var pivotTable: Google.Sheets.PivotTable?
        @Named("textFormatRuns")
        public var textFormatRuns: [Google.Sheets.TextFormatRun]?
        @Named("userEnteredFormat")
        public var userEnteredFormat: Google.Sheets.CellFormat?
        @Named("userEnteredValue")
        public var userEnteredValue: Google.Sheets.ExtendedValue?

        @inline(never)
        public init(
            chipRuns: [Google.Sheets.ChipRun]? = nil,
            dataSourceFormula: Google.Sheets.DataSourceFormula? = nil,
            dataSourceTable: Google.Sheets.DataSourceTable? = nil,
            dataValidation: Google.Sheets.DataValidationRule? = nil,
            effectiveFormat: Google.Sheets.CellFormat? = nil,
            effectiveValue: Google.Sheets.ExtendedValue? = nil,
            formattedValue: String? = nil,
            hyperlink: String? = nil,
            note: String? = nil,
            pivotTable: Google.Sheets.PivotTable? = nil,
            textFormatRuns: [Google.Sheets.TextFormatRun]? = nil,
            userEnteredFormat: Google.Sheets.CellFormat? = nil,
            userEnteredValue: Google.Sheets.ExtendedValue? = nil
        ) {
            self.chipRuns = chipRuns
            self.dataSourceFormula = dataSourceFormula
            self.dataSourceTable = dataSourceTable
            self.dataValidation = dataValidation
            self.effectiveFormat = effectiveFormat
            self.effectiveValue = effectiveValue
            self.formattedValue = formattedValue
            self.hyperlink = hyperlink
            self.note = note
            self.pivotTable = pivotTable
            self.textFormatRuns = textFormatRuns
            self.userEnteredFormat = userEnteredFormat
            self.userEnteredValue = userEnteredValue
        }
    }
}
