# google-sheets

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's Sheets API as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-sheets", branch: "main")`
- `.product(name: "Google Sheets", package: "google-sheets")`
- `.product(name: "Google Sheets HTTP Client", package: "google-sheets")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Sheets Test Support", package: "google-sheets")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Google Sheets Generator" generate` writes the files in the `Generated` folders again, and `coverage` in its place lists what is missing.

## Products

- `Google Sheets` (library)
- `Google Sheets HTTP Client` (library)
- `Google Sheets Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_Sheets

- `Google.Sheets.API` (typealias)
- `Google.Sheets.Path` (struct)
- `Google.Sheets.Path.Spreadsheet` (struct)
- `Google.Sheets.Path.Spreadsheet.DeveloperMetadata` (struct)
- `Google.Sheets.Path.Spreadsheet.Metadata` (struct)
- `Google.Sheets.Path.Spreadsheet.Range` (struct)
- `Google.Sheets.Path.Spreadsheet.Sheet` (struct)
- `Google.Sheets.Path.Spreadsheet.Sheets` (struct)
- `Google.Sheets.Path.Spreadsheet.Values` (struct)
- `Google.Sheets.Path.Spreadsheets` (struct)
- `GoogleSheetsContracts` (enum)
- `GoogleSheetsContracts.API` (struct)
- `GoogleSheetsContracts.API.Interface` (protocol)
- `GoogleSheetsContracts.API.Spreadsheets` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Interface` (protocol)
- `GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata.Request.Search` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Interface` (protocol)
- `GoogleSheetsContracts.API.Spreadsheets.Request` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Request.BatchUpdate.CommentsViewMode` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Request.Create` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Request.Create.CommentsViewMode` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Request.GetByDataFilter.CommentsViewMode` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Request.GetQuery.CommentsViewMode` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Sheets` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Sheets.Interface` (protocol)
- `GoogleSheetsContracts.API.Spreadsheets.Sheets.Request` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Sheets.Request.CopyTo` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Interface` (protocol)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.Append.MajorDimension` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.InsertDataOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseDateTimeRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ResponseValueRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.AppendQuery.ValueInputOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClear` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchClearByDataFilter` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.DateTimeRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.MajorDimension` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetByDataFilter.ValueRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.DateTimeRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.MajorDimension` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchGetQuery.ValueRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseDateTimeRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ResponseValueRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdate.ValueInputOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseDateTimeRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ResponseValueRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.BatchUpdateByDataFilter.ValueInputOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.DateTimeRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.MajorDimension` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.GetQuery.ValueRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.Replace.MajorDimension` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery` (struct)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseDateTimeRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ResponseValueRenderOption` (enum)
- `GoogleSheetsContracts.API.Spreadsheets.Values.Request.ReplaceQuery.ValueInputOption` (enum)

### Google_Sheets_Test_Support

- `GoogleSheetsContracts.API.Laws` (enum)

### Google_Sheets_Types

- `Google.Sheets` (enum)
- `Google.Sheets.AddBandingRequest` (struct)
- `Google.Sheets.AddBandingResponse` (struct)
- `Google.Sheets.AddChartRequest` (struct)
- `Google.Sheets.AddChartResponse` (struct)
- `Google.Sheets.AddCommentReplyRequest` (struct)
- `Google.Sheets.AddCommentReplyResponse` (struct)
- `Google.Sheets.AddConditionalFormatRuleRequest` (struct)
- `Google.Sheets.AddDataSourceRequest` (struct)
- `Google.Sheets.AddDataSourceResponse` (struct)
- `Google.Sheets.AddDimensionGroupRequest` (struct)
- `Google.Sheets.AddDimensionGroupResponse` (struct)
- `Google.Sheets.AddFilterViewRequest` (struct)
- `Google.Sheets.AddFilterViewResponse` (struct)
- `Google.Sheets.AddNamedRangeRequest` (struct)
- `Google.Sheets.AddNamedRangeResponse` (struct)
- `Google.Sheets.AddProtectedRangeRequest` (struct)
- `Google.Sheets.AddProtectedRangeResponse` (struct)
- `Google.Sheets.AddSheetRequest` (struct)
- `Google.Sheets.AddSheetResponse` (struct)
- `Google.Sheets.AddSlicerRequest` (struct)
- `Google.Sheets.AddSlicerResponse` (struct)
- `Google.Sheets.AddTableRequest` (struct)
- `Google.Sheets.AddTableResponse` (struct)
- `Google.Sheets.AppendCellsRequest` (struct)
- `Google.Sheets.AppendDimensionRequest` (struct)
- `Google.Sheets.AppendDimensionRequest.Dimension` (enum)
- `Google.Sheets.AppendValuesResponse` (struct)
- `Google.Sheets.AutoFillRequest` (struct)
- `Google.Sheets.AutoResizeDimensionsRequest` (struct)
- `Google.Sheets.BandedRange` (struct)
- `Google.Sheets.BandingProperties` (struct)
- `Google.Sheets.BaselineValueFormat` (struct)
- `Google.Sheets.BaselineValueFormat.ComparisonType` (enum)
- `Google.Sheets.BasicChartAxis` (struct)
- `Google.Sheets.BasicChartAxis.Position` (enum)
- `Google.Sheets.BasicChartDomain` (struct)
- `Google.Sheets.BasicChartSeries` (struct)
- `Google.Sheets.BasicChartSeries.TargetAxis` (enum)
- `Google.Sheets.BasicChartSeries.TypeValue` (enum)
- `Google.Sheets.BasicChartSpec` (struct)
- `Google.Sheets.BasicChartSpec.ChartType` (enum)
- `Google.Sheets.BasicChartSpec.CompareMode` (enum)
- `Google.Sheets.BasicChartSpec.LegendPosition` (enum)
- `Google.Sheets.BasicChartSpec.StackedType` (enum)
- `Google.Sheets.BasicFilter` (struct)
- `Google.Sheets.BasicSeriesDataPointStyleOverride` (struct)
- `Google.Sheets.BatchClearValuesByDataFilterResponse` (struct)
- `Google.Sheets.BatchClearValuesResponse` (struct)
- `Google.Sheets.BatchGetValuesByDataFilterResponse` (struct)
- `Google.Sheets.BatchGetValuesResponse` (struct)
- `Google.Sheets.BatchUpdateSpreadsheetResponse` (struct)
- `Google.Sheets.BatchUpdateSpreadsheetResponse.CommentUpdateState` (enum)
- `Google.Sheets.BatchUpdateValuesByDataFilterResponse` (struct)
- `Google.Sheets.BatchUpdateValuesResponse` (struct)
- `Google.Sheets.BigQueryDataSourceSpec` (struct)
- `Google.Sheets.BigQueryQuerySpec` (struct)
- `Google.Sheets.BigQueryTableSpec` (struct)
- `Google.Sheets.BooleanCondition` (struct)
- `Google.Sheets.BooleanCondition.TypeValue` (enum)
- `Google.Sheets.BooleanRule` (struct)
- `Google.Sheets.Border` (struct)
- `Google.Sheets.Border.Style` (enum)
- `Google.Sheets.Borders` (struct)
- `Google.Sheets.BubbleChartSpec` (struct)
- `Google.Sheets.BubbleChartSpec.LegendPosition` (enum)
- `Google.Sheets.CancelDataSourceRefreshRequest` (struct)
- `Google.Sheets.CancelDataSourceRefreshResponse` (struct)
- `Google.Sheets.CancelDataSourceRefreshStatus` (struct)
- `Google.Sheets.CandlestickChartSpec` (struct)
- `Google.Sheets.CandlestickData` (struct)
- `Google.Sheets.CandlestickDomain` (struct)
- `Google.Sheets.CandlestickSeries` (struct)
- `Google.Sheets.CellData` (struct)
- `Google.Sheets.CellFormat` (struct)
- `Google.Sheets.CellFormat.HorizontalAlignment` (enum)
- `Google.Sheets.CellFormat.HyperlinkDisplayType` (enum)
- `Google.Sheets.CellFormat.TextDirection` (enum)
- `Google.Sheets.CellFormat.VerticalAlignment` (enum)
- `Google.Sheets.CellFormat.WrapStrategy` (enum)
- `Google.Sheets.ChartAxisViewWindowOptions` (struct)
- `Google.Sheets.ChartAxisViewWindowOptions.ViewWindowMode` (enum)
- `Google.Sheets.ChartCustomNumberFormatOptions` (struct)
- `Google.Sheets.ChartData` (struct)
- `Google.Sheets.ChartData.AggregateType` (enum)
- `Google.Sheets.ChartDateTimeRule` (struct)
- `Google.Sheets.ChartDateTimeRule.TypeValue` (enum)
- `Google.Sheets.ChartGroupRule` (struct)
- `Google.Sheets.ChartHistogramRule` (struct)
- `Google.Sheets.ChartSourceRange` (struct)
- `Google.Sheets.ChartSpec` (struct)
- `Google.Sheets.ChartSpec.HiddenDimensionStrategy` (enum)
- `Google.Sheets.Chip` (struct)
- `Google.Sheets.ChipRun` (struct)
- `Google.Sheets.ClearBasicFilterRequest` (struct)
- `Google.Sheets.ClearValuesResponse` (struct)
- `Google.Sheets.Color` (struct)
- `Google.Sheets.ColorStyle` (struct)
- `Google.Sheets.ColorStyle.ThemeColor` (enum)
- `Google.Sheets.CommentAnchor` (struct)
- `Google.Sheets.CommentThread` (struct)
- `Google.Sheets.CommentThread.Status` (enum)
- `Google.Sheets.ConditionValue` (struct)
- `Google.Sheets.ConditionValue.RelativeDate` (enum)
- `Google.Sheets.ConditionalFormatRule` (struct)
- `Google.Sheets.CopyPasteRequest` (struct)
- `Google.Sheets.CopyPasteRequest.PasteOrientation` (enum)
- `Google.Sheets.CopyPasteRequest.PasteType` (enum)
- `Google.Sheets.CreateDeveloperMetadataRequest` (struct)
- `Google.Sheets.CreateDeveloperMetadataResponse` (struct)
- `Google.Sheets.CutPasteRequest` (struct)
- `Google.Sheets.CutPasteRequest.PasteType` (enum)
- `Google.Sheets.DataExecutionStatus` (struct)
- `Google.Sheets.DataExecutionStatus.ErrorCode` (enum)
- `Google.Sheets.DataExecutionStatus.State` (enum)
- `Google.Sheets.DataFilter` (struct)
- `Google.Sheets.DataFilterValueRange` (struct)
- `Google.Sheets.DataFilterValueRange.MajorDimension` (enum)
- `Google.Sheets.DataLabel` (struct)
- `Google.Sheets.DataLabel.Placement` (enum)
- `Google.Sheets.DataLabel.TypeValue` (enum)
- `Google.Sheets.DataSource` (struct)
- `Google.Sheets.DataSourceChartProperties` (struct)
- `Google.Sheets.DataSourceColumn` (struct)
- `Google.Sheets.DataSourceColumnReference` (struct)
- `Google.Sheets.DataSourceFormula` (struct)
- `Google.Sheets.DataSourceObjectReference` (struct)
- `Google.Sheets.DataSourceObjectReferences` (struct)
- `Google.Sheets.DataSourceParameter` (struct)
- `Google.Sheets.DataSourceRefreshDailySchedule` (struct)
- `Google.Sheets.DataSourceRefreshMonthlySchedule` (struct)
- `Google.Sheets.DataSourceRefreshSchedule` (struct)
- `Google.Sheets.DataSourceRefreshSchedule.RefreshScope` (enum)
- `Google.Sheets.DataSourceRefreshWeeklySchedule` (struct)
- `Google.Sheets.DataSourceRefreshWeeklySchedule.DaysOfWeek` (enum)
- `Google.Sheets.DataSourceSheetDimensionRange` (struct)
- `Google.Sheets.DataSourceSheetProperties` (struct)
- `Google.Sheets.DataSourceSpec` (struct)
- `Google.Sheets.DataSourceTable` (struct)
- `Google.Sheets.DataSourceTable.ColumnSelectionType` (enum)
- `Google.Sheets.DataValidationRule` (struct)
- `Google.Sheets.DataValidationRule.CustomUiMode` (enum)
- `Google.Sheets.DateTimeRule` (struct)
- `Google.Sheets.DateTimeRule.TypeValue` (enum)
- `Google.Sheets.DeleteBandingRequest` (struct)
- `Google.Sheets.DeleteCommentReplyRequest` (struct)
- `Google.Sheets.DeleteCommentRequest` (struct)
- `Google.Sheets.DeleteConditionalFormatRuleRequest` (struct)
- `Google.Sheets.DeleteConditionalFormatRuleResponse` (struct)
- `Google.Sheets.DeleteDataSourceRequest` (struct)
- `Google.Sheets.DeleteDeveloperMetadataRequest` (struct)
- `Google.Sheets.DeleteDeveloperMetadataResponse` (struct)
- `Google.Sheets.DeleteDimensionGroupRequest` (struct)
- `Google.Sheets.DeleteDimensionGroupResponse` (struct)
- `Google.Sheets.DeleteDimensionRequest` (struct)
- `Google.Sheets.DeleteDuplicatesRequest` (struct)
- `Google.Sheets.DeleteDuplicatesResponse` (struct)
- `Google.Sheets.DeleteEmbeddedObjectRequest` (struct)
- `Google.Sheets.DeleteFilterViewRequest` (struct)
- `Google.Sheets.DeleteNamedRangeRequest` (struct)
- `Google.Sheets.DeleteProtectedRangeRequest` (struct)
- `Google.Sheets.DeleteRangeRequest` (struct)
- `Google.Sheets.DeleteRangeRequest.ShiftDimension` (enum)
- `Google.Sheets.DeleteSheetRequest` (struct)
- `Google.Sheets.DeleteTableRequest` (struct)
- `Google.Sheets.DeveloperMetadata` (struct)
- `Google.Sheets.DeveloperMetadata.Visibility` (enum)
- `Google.Sheets.DeveloperMetadataLocation` (struct)
- `Google.Sheets.DeveloperMetadataLocation.LocationType` (enum)
- `Google.Sheets.DeveloperMetadataLookup` (struct)
- `Google.Sheets.DeveloperMetadataLookup.LocationMatchingStrategy` (enum)
- `Google.Sheets.DeveloperMetadataLookup.LocationType` (enum)
- `Google.Sheets.DeveloperMetadataLookup.Visibility` (enum)
- `Google.Sheets.DimensionGroup` (struct)
- `Google.Sheets.DimensionProperties` (struct)
- `Google.Sheets.DimensionRange` (struct)
- `Google.Sheets.DimensionRange.Dimension` (enum)
- `Google.Sheets.Drawing` (struct)
- `Google.Sheets.DropdownStyle` (struct)
- `Google.Sheets.DuplicateFilterViewRequest` (struct)
- `Google.Sheets.DuplicateFilterViewResponse` (struct)
- `Google.Sheets.DuplicateSheetRequest` (struct)
- `Google.Sheets.DuplicateSheetResponse` (struct)
- `Google.Sheets.Editors` (struct)
- `Google.Sheets.EmbeddedChart` (struct)
- `Google.Sheets.EmbeddedImage` (struct)
- `Google.Sheets.EmbeddedObjectBorder` (struct)
- `Google.Sheets.EmbeddedObjectPosition` (struct)
- `Google.Sheets.ErrorValue` (struct)
- `Google.Sheets.ErrorValue.TypeValue` (enum)
- `Google.Sheets.ExtendedValue` (struct)
- `Google.Sheets.Failure` (enum)
- `Google.Sheets.Failure.Explanation` (struct)
- `Google.Sheets.Failure.Refusal` (struct)
- `Google.Sheets.Failure.Refusal.Body` (typealias)
- `Google.Sheets.Failure.Refusal.Buffer` (typealias)
- `Google.Sheets.Failure.Refusal.Failure` (typealias)
- `Google.Sheets.Failure.Refusal.Input` (typealias)
- `Google.Sheets.Failure.Refusal.Output` (typealias)
- `Google.Sheets.FilterCriteria` (struct)
- `Google.Sheets.FilterSpec` (struct)
- `Google.Sheets.FilterView` (struct)
- `Google.Sheets.FindReplaceRequest` (struct)
- `Google.Sheets.FindReplaceResponse` (struct)
- `Google.Sheets.GradientRule` (struct)
- `Google.Sheets.GridCoordinate` (struct)
- `Google.Sheets.GridData` (struct)
- `Google.Sheets.GridProperties` (struct)
- `Google.Sheets.GridRange` (struct)
- `Google.Sheets.HistogramChartSpec` (struct)
- `Google.Sheets.HistogramChartSpec.LegendPosition` (enum)
- `Google.Sheets.HistogramRule` (struct)
- `Google.Sheets.HistogramSeries` (struct)
- `Google.Sheets.Indirect` (struct)
- `Google.Sheets.Indirect.Codec` (struct)
- `Google.Sheets.Indirect.Codec.Buffer` (typealias)
- `Google.Sheets.Indirect.Codec.Failure` (typealias)
- `Google.Sheets.Indirect.Codec.Input` (typealias)
- `Google.Sheets.Indirect.Codec.Output` (typealias)
- `Google.Sheets.InsertCommentRequest` (struct)
- `Google.Sheets.InsertCommentResponse` (struct)
- `Google.Sheets.InsertDimensionRequest` (struct)
- `Google.Sheets.InsertRangeRequest` (struct)
- `Google.Sheets.InsertRangeRequest.ShiftDimension` (enum)
- `Google.Sheets.InterpolationPoint` (struct)
- `Google.Sheets.InterpolationPoint.TypeValue` (enum)
- `Google.Sheets.Interval` (struct)
- `Google.Sheets.IterativeCalculationSettings` (struct)
- `Google.Sheets.KeyValueFormat` (struct)
- `Google.Sheets.LineStyle` (struct)
- `Google.Sheets.LineStyle.TypeValue` (enum)
- `Google.Sheets.Link` (struct)
- `Google.Sheets.LookerDataSourceSpec` (struct)
- `Google.Sheets.ManualRule` (struct)
- `Google.Sheets.ManualRuleGroup` (struct)
- `Google.Sheets.MatchedDeveloperMetadata` (struct)
- `Google.Sheets.MatchedValueRange` (struct)
- `Google.Sheets.MergeCellsRequest` (struct)
- `Google.Sheets.MergeCellsRequest.MergeType` (enum)
- `Google.Sheets.MoveDimensionRequest` (struct)
- `Google.Sheets.NamedRange` (struct)
- `Google.Sheets.NumberFormat` (struct)
- `Google.Sheets.NumberFormat.TypeValue` (enum)
- `Google.Sheets.OrgChartSpec` (struct)
- `Google.Sheets.OrgChartSpec.NodeSize` (enum)
- `Google.Sheets.OverlayPosition` (struct)
- `Google.Sheets.Padding` (struct)
- `Google.Sheets.PasteDataRequest` (struct)
- `Google.Sheets.PasteDataRequest.TypeValue` (enum)
- `Google.Sheets.PersonProperties` (struct)
- `Google.Sheets.PersonProperties.DisplayFormat` (enum)
- `Google.Sheets.PieChartSpec` (struct)
- `Google.Sheets.PieChartSpec.LegendPosition` (enum)
- `Google.Sheets.PivotFilterCriteria` (struct)
- `Google.Sheets.PivotFilterSpec` (struct)
- `Google.Sheets.PivotGroup` (struct)
- `Google.Sheets.PivotGroup.SortOrder` (enum)
- `Google.Sheets.PivotGroupLimit` (struct)
- `Google.Sheets.PivotGroupRule` (struct)
- `Google.Sheets.PivotGroupSortValueBucket` (struct)
- `Google.Sheets.PivotGroupValueMetadata` (struct)
- `Google.Sheets.PivotTable` (struct)
- `Google.Sheets.PivotTable.ValueLayout` (enum)
- `Google.Sheets.PivotValue` (struct)
- `Google.Sheets.PivotValue.CalculatedDisplayType` (enum)
- `Google.Sheets.PivotValue.SummarizeFunction` (enum)
- `Google.Sheets.PointStyle` (struct)
- `Google.Sheets.PointStyle.Shape` (enum)
- `Google.Sheets.Post` (struct)
- `Google.Sheets.Post.CommentAction` (enum)
- `Google.Sheets.PostAuthor` (struct)
- `Google.Sheets.ProtectedRange` (struct)
- `Google.Sheets.RandomizeRangeRequest` (struct)
- `Google.Sheets.RefreshCancellationStatus` (struct)
- `Google.Sheets.RefreshCancellationStatus.ErrorCode` (enum)
- `Google.Sheets.RefreshCancellationStatus.State` (enum)
- `Google.Sheets.RefreshDataSourceObjectExecutionStatus` (struct)
- `Google.Sheets.RefreshDataSourceRequest` (struct)
- `Google.Sheets.RefreshDataSourceResponse` (struct)
- `Google.Sheets.RepeatCellRequest` (struct)
- `Google.Sheets.Request` (struct)
- `Google.Sheets.Response` (struct)
- `Google.Sheets.RichLinkProperties` (struct)
- `Google.Sheets.RowData` (struct)
- `Google.Sheets.ScorecardChartSpec` (struct)
- `Google.Sheets.ScorecardChartSpec.AggregateType` (enum)
- `Google.Sheets.ScorecardChartSpec.NumberFormatSource` (enum)
- `Google.Sheets.SearchDeveloperMetadataResponse` (struct)
- `Google.Sheets.SetBasicFilterRequest` (struct)
- `Google.Sheets.SetDataValidationRequest` (struct)
- `Google.Sheets.Sheet` (struct)
- `Google.Sheets.SheetProperties` (struct)
- `Google.Sheets.SheetProperties.SheetType` (enum)
- `Google.Sheets.Slicer` (struct)
- `Google.Sheets.SlicerSpec` (struct)
- `Google.Sheets.SlicerSpec.HorizontalAlignment` (enum)
- `Google.Sheets.SortRangeRequest` (struct)
- `Google.Sheets.SortSpec` (struct)
- `Google.Sheets.SortSpec.SortOrder` (enum)
- `Google.Sheets.SourceAndDestination` (struct)
- `Google.Sheets.SourceAndDestination.Dimension` (enum)
- `Google.Sheets.Spreadsheet` (struct)
- `Google.Sheets.Spreadsheet.CommentsViewMode` (enum)
- `Google.Sheets.SpreadsheetProperties` (struct)
- `Google.Sheets.SpreadsheetProperties.AutoRecalc` (enum)
- `Google.Sheets.SpreadsheetTheme` (struct)
- `Google.Sheets.Table` (struct)
- `Google.Sheets.TableColumnDataValidationRule` (struct)
- `Google.Sheets.TableColumnProperties` (struct)
- `Google.Sheets.TableColumnProperties.ColumnType` (enum)
- `Google.Sheets.TableRowsProperties` (struct)
- `Google.Sheets.TextFormat` (struct)
- `Google.Sheets.TextFormatRun` (struct)
- `Google.Sheets.TextPosition` (struct)
- `Google.Sheets.TextPosition.HorizontalAlignment` (enum)
- `Google.Sheets.TextRotation` (struct)
- `Google.Sheets.TextToColumnsRequest` (struct)
- `Google.Sheets.TextToColumnsRequest.DelimiterType` (enum)
- `Google.Sheets.ThemeColorPair` (struct)
- `Google.Sheets.ThemeColorPair.ColorType` (enum)
- `Google.Sheets.TimeOfDay` (struct)
- `Google.Sheets.TreemapChartColorScale` (struct)
- `Google.Sheets.TreemapChartSpec` (struct)
- `Google.Sheets.TrimWhitespaceRequest` (struct)
- `Google.Sheets.TrimWhitespaceResponse` (struct)
- `Google.Sheets.UnmergeCellsRequest` (struct)
- `Google.Sheets.UpdateBandingRequest` (struct)
- `Google.Sheets.UpdateBordersRequest` (struct)
- `Google.Sheets.UpdateCellsRequest` (struct)
- `Google.Sheets.UpdateChartSpecRequest` (struct)
- `Google.Sheets.UpdateCommentPostRequest` (struct)
- `Google.Sheets.UpdateConditionalFormatRuleRequest` (struct)
- `Google.Sheets.UpdateConditionalFormatRuleResponse` (struct)
- `Google.Sheets.UpdateDataSourceRequest` (struct)
- `Google.Sheets.UpdateDataSourceResponse` (struct)
- `Google.Sheets.UpdateDeveloperMetadataRequest` (struct)
- `Google.Sheets.UpdateDeveloperMetadataResponse` (struct)
- `Google.Sheets.UpdateDimensionGroupRequest` (struct)
- `Google.Sheets.UpdateDimensionPropertiesRequest` (struct)
- `Google.Sheets.UpdateEmbeddedObjectBorderRequest` (struct)
- `Google.Sheets.UpdateEmbeddedObjectPositionRequest` (struct)
- `Google.Sheets.UpdateEmbeddedObjectPositionResponse` (struct)
- `Google.Sheets.UpdateFilterViewRequest` (struct)
- `Google.Sheets.UpdateNamedRangeRequest` (struct)
- `Google.Sheets.UpdateProtectedRangeRequest` (struct)
- `Google.Sheets.UpdateSheetPropertiesRequest` (struct)
- `Google.Sheets.UpdateSlicerSpecRequest` (struct)
- `Google.Sheets.UpdateSpreadsheetPropertiesRequest` (struct)
- `Google.Sheets.UpdateTableRequest` (struct)
- `Google.Sheets.UpdateValuesByDataFilterResponse` (struct)
- `Google.Sheets.UpdateValuesResponse` (struct)
- `Google.Sheets.ValueRange` (struct)
- `Google.Sheets.ValueRange.MajorDimension` (enum)
- `Google.Sheets.WaterfallChartColumnStyle` (struct)
- `Google.Sheets.WaterfallChartCustomSubtotal` (struct)
- `Google.Sheets.WaterfallChartDomain` (struct)
- `Google.Sheets.WaterfallChartSeries` (struct)
- `Google.Sheets.WaterfallChartSpec` (struct)
- `Google.Sheets.WaterfallChartSpec.StackedType` (enum)

## Operations

### `GoogleSheetsContracts.API.Spreadsheets`

- `batchUpdate(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}:batchUpdate`
- `getByDataFilter(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}:getByDataFilter`
- `create(_:)`: `POST /v4/spreadsheets`
- `get(spreadsheetId:_:)`: `GET /v4/spreadsheets/{spreadsheetId}`

### `GoogleSheetsContracts.API.Spreadsheets.DeveloperMetadata`

- `get(spreadsheetId:metadataId:)`: `GET /v4/spreadsheets/{spreadsheetId}/developerMetadata/{metadataId}`
- `search(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/developerMetadata:search`

### `GoogleSheetsContracts.API.Spreadsheets.Sheets`

- `copyTo(spreadsheetId:sheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/sheets/{sheetId}:copyTo`

### `GoogleSheetsContracts.API.Spreadsheets.Values`

- `append(spreadsheetId:range:_:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/values/{range}:append`
- `clear(spreadsheetId:range:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/values/{range}:clear`
- `batchClear(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/values:batchClear`
- `batchClearByDataFilter(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/values:batchClearByDataFilter`
- `batchGet(spreadsheetId:_:)`: `GET /v4/spreadsheets/{spreadsheetId}/values:batchGet`
- `batchGetByDataFilter(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/values:batchGetByDataFilter`
- `batchUpdate(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/values:batchUpdate`
- `batchUpdateByDataFilter(spreadsheetId:_:)`: `POST /v4/spreadsheets/{spreadsheetId}/values:batchUpdateByDataFilter`
- `get(spreadsheetId:range:_:)`: `GET /v4/spreadsheets/{spreadsheetId}/values/{range}`
- `replace(spreadsheetId:range:_:_:)`: `PUT /v4/spreadsheets/{spreadsheetId}/values/{range}`

## Laws

- `Google.Sheets.API.Laws.reads(_:)`

## Left out

- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.
- Reading and writing files other than through their spreadsheet, such as listing or sharing them: that is Google's Drive API, which this description does not hold.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/sheets.v4.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/sheets.v4.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Sheets Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
