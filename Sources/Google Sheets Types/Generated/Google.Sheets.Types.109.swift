import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        @Named("addBanding")
        public var addBanding: Google.Sheets.AddBandingResponse?
        @Named("addChart")
        public var addChart: Google.Sheets.AddChartResponse?
        @Named("addCommentReply")
        public var addCommentReply: Google.Sheets.AddCommentReplyResponse?
        @Named("addDataSource")
        public var addDataSource: Google.Sheets.AddDataSourceResponse?
        @Named("addDimensionGroup")
        public var addDimensionGroup: Google.Sheets.AddDimensionGroupResponse?
        @Named("addFilterView")
        public var addFilterView: Google.Sheets.AddFilterViewResponse?
        @Named("addNamedRange")
        public var addNamedRange: Google.Sheets.AddNamedRangeResponse?
        @Named("addProtectedRange")
        public var addProtectedRange: Google.Sheets.AddProtectedRangeResponse?
        @Named("addSheet")
        public var addSheet: Google.Sheets.AddSheetResponse?
        @Named("addSlicer")
        public var addSlicer: Google.Sheets.AddSlicerResponse?
        @Named("addTable")
        public var addTable: Google.Sheets.AddTableResponse?
        @Named("cancelDataSourceRefresh")
        public var cancelDataSourceRefresh: Google.Sheets.CancelDataSourceRefreshResponse?
        @Named("createDeveloperMetadata")
        public var createDeveloperMetadata: Google.Sheets.CreateDeveloperMetadataResponse?
        @Named("deleteConditionalFormatRule")
        public var deleteConditionalFormatRule: Google.Sheets.DeleteConditionalFormatRuleResponse?
        @Named("deleteDeveloperMetadata")
        public var deleteDeveloperMetadata: Google.Sheets.DeleteDeveloperMetadataResponse?
        @Named("deleteDimensionGroup")
        public var deleteDimensionGroup: Google.Sheets.DeleteDimensionGroupResponse?
        @Named("deleteDuplicates")
        public var deleteDuplicates: Google.Sheets.DeleteDuplicatesResponse?
        @Named("duplicateFilterView")
        public var duplicateFilterView: Google.Sheets.DuplicateFilterViewResponse?
        @Named("duplicateSheet")
        public var duplicateSheet: Google.Sheets.DuplicateSheetResponse?
        @Named("findReplace")
        public var findReplace: Google.Sheets.FindReplaceResponse?
        @Named("insertComment")
        public var insertComment: Google.Sheets.InsertCommentResponse?
        @Named("refreshDataSource")
        public var refreshDataSource: Google.Sheets.RefreshDataSourceResponse?
        @Named("trimWhitespace")
        public var trimWhitespace: Google.Sheets.TrimWhitespaceResponse?
        @Named("updateConditionalFormatRule")
        public var updateConditionalFormatRule: Google.Sheets.Indirect<Google.Sheets.UpdateConditionalFormatRuleResponse>?
        @Named("updateDataSource")
        public var updateDataSource: Google.Sheets.UpdateDataSourceResponse?
        @Named("updateDeveloperMetadata")
        public var updateDeveloperMetadata: Google.Sheets.UpdateDeveloperMetadataResponse?
        @Named("updateEmbeddedObjectPosition")
        public var updateEmbeddedObjectPosition: Google.Sheets.UpdateEmbeddedObjectPositionResponse?

        @inline(never)
        public init(
            addBanding: Google.Sheets.AddBandingResponse? = nil,
            addChart: Google.Sheets.AddChartResponse? = nil,
            addCommentReply: Google.Sheets.AddCommentReplyResponse? = nil,
            addDataSource: Google.Sheets.AddDataSourceResponse? = nil,
            addDimensionGroup: Google.Sheets.AddDimensionGroupResponse? = nil,
            addFilterView: Google.Sheets.AddFilterViewResponse? = nil,
            addNamedRange: Google.Sheets.AddNamedRangeResponse? = nil,
            addProtectedRange: Google.Sheets.AddProtectedRangeResponse? = nil,
            addSheet: Google.Sheets.AddSheetResponse? = nil,
            addSlicer: Google.Sheets.AddSlicerResponse? = nil,
            addTable: Google.Sheets.AddTableResponse? = nil,
            cancelDataSourceRefresh: Google.Sheets.CancelDataSourceRefreshResponse? = nil,
            createDeveloperMetadata: Google.Sheets.CreateDeveloperMetadataResponse? = nil,
            deleteConditionalFormatRule: Google.Sheets.DeleteConditionalFormatRuleResponse? = nil,
            deleteDeveloperMetadata: Google.Sheets.DeleteDeveloperMetadataResponse? = nil,
            deleteDimensionGroup: Google.Sheets.DeleteDimensionGroupResponse? = nil,
            deleteDuplicates: Google.Sheets.DeleteDuplicatesResponse? = nil,
            duplicateFilterView: Google.Sheets.DuplicateFilterViewResponse? = nil,
            duplicateSheet: Google.Sheets.DuplicateSheetResponse? = nil,
            findReplace: Google.Sheets.FindReplaceResponse? = nil,
            insertComment: Google.Sheets.InsertCommentResponse? = nil,
            refreshDataSource: Google.Sheets.RefreshDataSourceResponse? = nil,
            trimWhitespace: Google.Sheets.TrimWhitespaceResponse? = nil,
            updateConditionalFormatRule: Google.Sheets.Indirect<Google.Sheets.UpdateConditionalFormatRuleResponse>? = nil,
            updateDataSource: Google.Sheets.UpdateDataSourceResponse? = nil,
            updateDeveloperMetadata: Google.Sheets.UpdateDeveloperMetadataResponse? = nil,
            updateEmbeddedObjectPosition: Google.Sheets.UpdateEmbeddedObjectPositionResponse? = nil
        ) {
            self.addBanding = addBanding
            self.addChart = addChart
            self.addCommentReply = addCommentReply
            self.addDataSource = addDataSource
            self.addDimensionGroup = addDimensionGroup
            self.addFilterView = addFilterView
            self.addNamedRange = addNamedRange
            self.addProtectedRange = addProtectedRange
            self.addSheet = addSheet
            self.addSlicer = addSlicer
            self.addTable = addTable
            self.cancelDataSourceRefresh = cancelDataSourceRefresh
            self.createDeveloperMetadata = createDeveloperMetadata
            self.deleteConditionalFormatRule = deleteConditionalFormatRule
            self.deleteDeveloperMetadata = deleteDeveloperMetadata
            self.deleteDimensionGroup = deleteDimensionGroup
            self.deleteDuplicates = deleteDuplicates
            self.duplicateFilterView = duplicateFilterView
            self.duplicateSheet = duplicateSheet
            self.findReplace = findReplace
            self.insertComment = insertComment
            self.refreshDataSource = refreshDataSource
            self.trimWhitespace = trimWhitespace
            self.updateConditionalFormatRule = updateConditionalFormatRule
            self.updateDataSource = updateDataSource
            self.updateDeveloperMetadata = updateDeveloperMetadata
            self.updateEmbeddedObjectPosition = updateEmbeddedObjectPosition
        }
    }
}
