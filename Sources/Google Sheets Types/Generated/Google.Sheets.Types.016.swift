import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        @Named("addBanding")
        public var addBanding: Google.Sheets.AddBandingRequest?
        @Named("addChart")
        public var addChart: Google.Sheets.AddChartRequest?
        @Named("addCommentReply")
        public var addCommentReply: Google.Sheets.AddCommentReplyRequest?
        @Named("addConditionalFormatRule")
        public var addConditionalFormatRule: Google.Sheets.AddConditionalFormatRuleRequest?
        @Named("addDataSource")
        public var addDataSource: Google.Sheets.AddDataSourceRequest?
        @Named("addDimensionGroup")
        public var addDimensionGroup: Google.Sheets.AddDimensionGroupRequest?
        @Named("addFilterView")
        public var addFilterView: Google.Sheets.AddFilterViewRequest?
        @Named("addNamedRange")
        public var addNamedRange: Google.Sheets.AddNamedRangeRequest?
        @Named("addProtectedRange")
        public var addProtectedRange: Google.Sheets.AddProtectedRangeRequest?
        @Named("addSheet")
        public var addSheet: Google.Sheets.AddSheetRequest?
        @Named("addSlicer")
        public var addSlicer: Google.Sheets.AddSlicerRequest?
        @Named("addTable")
        public var addTable: Google.Sheets.AddTableRequest?
        @Named("appendCells")
        public var appendCells: Google.Sheets.AppendCellsRequest?
        @Named("appendDimension")
        public var appendDimension: Google.Sheets.AppendDimensionRequest?
        @Named("autoFill")
        public var autoFill: Google.Sheets.AutoFillRequest?
        @Named("autoResizeDimensions")
        public var autoResizeDimensions: Google.Sheets.AutoResizeDimensionsRequest?
        @Named("cancelDataSourceRefresh")
        public var cancelDataSourceRefresh: Google.Sheets.CancelDataSourceRefreshRequest?
        @Named("clearBasicFilter")
        public var clearBasicFilter: Google.Sheets.ClearBasicFilterRequest?
        @Named("copyPaste")
        public var copyPaste: Google.Sheets.CopyPasteRequest?
        @Named("createDeveloperMetadata")
        public var createDeveloperMetadata: Google.Sheets.CreateDeveloperMetadataRequest?
        @Named("cutPaste")
        public var cutPaste: Google.Sheets.CutPasteRequest?
        @Named("deleteBanding")
        public var deleteBanding: Google.Sheets.DeleteBandingRequest?
        @Named("deleteComment")
        public var deleteComment: Google.Sheets.DeleteCommentRequest?
        @Named("deleteCommentReply")
        public var deleteCommentReply: Google.Sheets.DeleteCommentReplyRequest?
        @Named("deleteConditionalFormatRule")
        public var deleteConditionalFormatRule: Google.Sheets.DeleteConditionalFormatRuleRequest?
        @Named("deleteDataSource")
        public var deleteDataSource: Google.Sheets.DeleteDataSourceRequest?
        @Named("deleteDeveloperMetadata")
        public var deleteDeveloperMetadata: Google.Sheets.DeleteDeveloperMetadataRequest?
        @Named("deleteDimension")
        public var deleteDimension: Google.Sheets.DeleteDimensionRequest?
        @Named("deleteDimensionGroup")
        public var deleteDimensionGroup: Google.Sheets.DeleteDimensionGroupRequest?
        @Named("deleteDuplicates")
        public var deleteDuplicates: Google.Sheets.DeleteDuplicatesRequest?
        @Named("deleteEmbeddedObject")
        public var deleteEmbeddedObject: Google.Sheets.DeleteEmbeddedObjectRequest?
        @Named("deleteFilterView")
        public var deleteFilterView: Google.Sheets.DeleteFilterViewRequest?
        @Named("deleteNamedRange")
        public var deleteNamedRange: Google.Sheets.DeleteNamedRangeRequest?
        @Named("deleteProtectedRange")
        public var deleteProtectedRange: Google.Sheets.DeleteProtectedRangeRequest?
        @Named("deleteRange")
        public var deleteRange: Google.Sheets.DeleteRangeRequest?
        @Named("deleteSheet")
        public var deleteSheet: Google.Sheets.DeleteSheetRequest?
        @Named("deleteTable")
        public var deleteTable: Google.Sheets.DeleteTableRequest?
        @Named("duplicateFilterView")
        public var duplicateFilterView: Google.Sheets.DuplicateFilterViewRequest?
        @Named("duplicateSheet")
        public var duplicateSheet: Google.Sheets.DuplicateSheetRequest?
        @Named("findReplace")
        public var findReplace: Google.Sheets.FindReplaceRequest?
        @Named("insertComment")
        public var insertComment: Google.Sheets.InsertCommentRequest?
        @Named("insertDimension")
        public var insertDimension: Google.Sheets.InsertDimensionRequest?
        @Named("insertRange")
        public var insertRange: Google.Sheets.InsertRangeRequest?
        @Named("mergeCells")
        public var mergeCells: Google.Sheets.MergeCellsRequest?
        @Named("moveDimension")
        public var moveDimension: Google.Sheets.MoveDimensionRequest?
        @Named("pasteData")
        public var pasteData: Google.Sheets.PasteDataRequest?
        @Named("randomizeRange")
        public var randomizeRange: Google.Sheets.RandomizeRangeRequest?
        @Named("refreshDataSource")
        public var refreshDataSource: Google.Sheets.RefreshDataSourceRequest?
        @Named("repeatCell")
        public var repeatCell: Google.Sheets.RepeatCellRequest?
        @Named("setBasicFilter")
        public var setBasicFilter: Google.Sheets.SetBasicFilterRequest?
        @Named("setDataValidation")
        public var setDataValidation: Google.Sheets.SetDataValidationRequest?
        @Named("sortRange")
        public var sortRange: Google.Sheets.SortRangeRequest?
        @Named("textToColumns")
        public var textToColumns: Google.Sheets.TextToColumnsRequest?
        @Named("trimWhitespace")
        public var trimWhitespace: Google.Sheets.TrimWhitespaceRequest?
        @Named("unmergeCells")
        public var unmergeCells: Google.Sheets.UnmergeCellsRequest?
        @Named("updateBanding")
        public var updateBanding: Google.Sheets.UpdateBandingRequest?
        @Named("updateBorders")
        public var updateBorders: Google.Sheets.UpdateBordersRequest?
        @Named("updateCells")
        public var updateCells: Google.Sheets.UpdateCellsRequest?
        @Named("updateChartSpec")
        public var updateChartSpec: Google.Sheets.UpdateChartSpecRequest?
        @Named("updateCommentPost")
        public var updateCommentPost: Google.Sheets.UpdateCommentPostRequest?
        @Named("updateConditionalFormatRule")
        public var updateConditionalFormatRule: Google.Sheets.UpdateConditionalFormatRuleRequest?
        @Named("updateDataSource")
        public var updateDataSource: Google.Sheets.UpdateDataSourceRequest?
        @Named("updateDeveloperMetadata")
        public var updateDeveloperMetadata: Google.Sheets.UpdateDeveloperMetadataRequest?
        @Named("updateDimensionGroup")
        public var updateDimensionGroup: Google.Sheets.UpdateDimensionGroupRequest?
        @Named("updateDimensionProperties")
        public var updateDimensionProperties: Google.Sheets.UpdateDimensionPropertiesRequest?
        @Named("updateEmbeddedObjectBorder")
        public var updateEmbeddedObjectBorder: Google.Sheets.UpdateEmbeddedObjectBorderRequest?
        @Named("updateEmbeddedObjectPosition")
        public var updateEmbeddedObjectPosition: Google.Sheets.UpdateEmbeddedObjectPositionRequest?
        @Named("updateFilterView")
        public var updateFilterView: Google.Sheets.UpdateFilterViewRequest?
        @Named("updateNamedRange")
        public var updateNamedRange: Google.Sheets.UpdateNamedRangeRequest?
        @Named("updateProtectedRange")
        public var updateProtectedRange: Google.Sheets.UpdateProtectedRangeRequest?
        @Named("updateSheetProperties")
        public var updateSheetProperties: Google.Sheets.UpdateSheetPropertiesRequest?
        @Named("updateSlicerSpec")
        public var updateSlicerSpec: Google.Sheets.UpdateSlicerSpecRequest?
        @Named("updateSpreadsheetProperties")
        public var updateSpreadsheetProperties: Google.Sheets.UpdateSpreadsheetPropertiesRequest?
        @Named("updateTable")
        public var updateTable: Google.Sheets.UpdateTableRequest?

        @inline(never)
        public init(
            addBanding: Google.Sheets.AddBandingRequest? = nil,
            addChart: Google.Sheets.AddChartRequest? = nil,
            addCommentReply: Google.Sheets.AddCommentReplyRequest? = nil,
            addConditionalFormatRule: Google.Sheets.AddConditionalFormatRuleRequest? = nil,
            addDataSource: Google.Sheets.AddDataSourceRequest? = nil,
            addDimensionGroup: Google.Sheets.AddDimensionGroupRequest? = nil,
            addFilterView: Google.Sheets.AddFilterViewRequest? = nil,
            addNamedRange: Google.Sheets.AddNamedRangeRequest? = nil,
            addProtectedRange: Google.Sheets.AddProtectedRangeRequest? = nil,
            addSheet: Google.Sheets.AddSheetRequest? = nil,
            addSlicer: Google.Sheets.AddSlicerRequest? = nil,
            addTable: Google.Sheets.AddTableRequest? = nil,
            appendCells: Google.Sheets.AppendCellsRequest? = nil,
            appendDimension: Google.Sheets.AppendDimensionRequest? = nil,
            autoFill: Google.Sheets.AutoFillRequest? = nil,
            autoResizeDimensions: Google.Sheets.AutoResizeDimensionsRequest? = nil,
            cancelDataSourceRefresh: Google.Sheets.CancelDataSourceRefreshRequest? = nil,
            clearBasicFilter: Google.Sheets.ClearBasicFilterRequest? = nil,
            copyPaste: Google.Sheets.CopyPasteRequest? = nil,
            createDeveloperMetadata: Google.Sheets.CreateDeveloperMetadataRequest? = nil,
            cutPaste: Google.Sheets.CutPasteRequest? = nil,
            deleteBanding: Google.Sheets.DeleteBandingRequest? = nil,
            deleteComment: Google.Sheets.DeleteCommentRequest? = nil,
            deleteCommentReply: Google.Sheets.DeleteCommentReplyRequest? = nil,
            deleteConditionalFormatRule: Google.Sheets.DeleteConditionalFormatRuleRequest? = nil,
            deleteDataSource: Google.Sheets.DeleteDataSourceRequest? = nil,
            deleteDeveloperMetadata: Google.Sheets.DeleteDeveloperMetadataRequest? = nil,
            deleteDimension: Google.Sheets.DeleteDimensionRequest? = nil,
            deleteDimensionGroup: Google.Sheets.DeleteDimensionGroupRequest? = nil,
            deleteDuplicates: Google.Sheets.DeleteDuplicatesRequest? = nil,
            deleteEmbeddedObject: Google.Sheets.DeleteEmbeddedObjectRequest? = nil,
            deleteFilterView: Google.Sheets.DeleteFilterViewRequest? = nil,
            deleteNamedRange: Google.Sheets.DeleteNamedRangeRequest? = nil,
            deleteProtectedRange: Google.Sheets.DeleteProtectedRangeRequest? = nil,
            deleteRange: Google.Sheets.DeleteRangeRequest? = nil,
            deleteSheet: Google.Sheets.DeleteSheetRequest? = nil,
            deleteTable: Google.Sheets.DeleteTableRequest? = nil,
            duplicateFilterView: Google.Sheets.DuplicateFilterViewRequest? = nil,
            duplicateSheet: Google.Sheets.DuplicateSheetRequest? = nil,
            findReplace: Google.Sheets.FindReplaceRequest? = nil,
            insertComment: Google.Sheets.InsertCommentRequest? = nil,
            insertDimension: Google.Sheets.InsertDimensionRequest? = nil,
            insertRange: Google.Sheets.InsertRangeRequest? = nil,
            mergeCells: Google.Sheets.MergeCellsRequest? = nil,
            moveDimension: Google.Sheets.MoveDimensionRequest? = nil,
            pasteData: Google.Sheets.PasteDataRequest? = nil,
            randomizeRange: Google.Sheets.RandomizeRangeRequest? = nil,
            refreshDataSource: Google.Sheets.RefreshDataSourceRequest? = nil,
            repeatCell: Google.Sheets.RepeatCellRequest? = nil,
            setBasicFilter: Google.Sheets.SetBasicFilterRequest? = nil,
            setDataValidation: Google.Sheets.SetDataValidationRequest? = nil,
            sortRange: Google.Sheets.SortRangeRequest? = nil,
            textToColumns: Google.Sheets.TextToColumnsRequest? = nil,
            trimWhitespace: Google.Sheets.TrimWhitespaceRequest? = nil,
            unmergeCells: Google.Sheets.UnmergeCellsRequest? = nil,
            updateBanding: Google.Sheets.UpdateBandingRequest? = nil,
            updateBorders: Google.Sheets.UpdateBordersRequest? = nil,
            updateCells: Google.Sheets.UpdateCellsRequest? = nil,
            updateChartSpec: Google.Sheets.UpdateChartSpecRequest? = nil,
            updateCommentPost: Google.Sheets.UpdateCommentPostRequest? = nil,
            updateConditionalFormatRule: Google.Sheets.UpdateConditionalFormatRuleRequest? = nil,
            updateDataSource: Google.Sheets.UpdateDataSourceRequest? = nil,
            updateDeveloperMetadata: Google.Sheets.UpdateDeveloperMetadataRequest? = nil,
            updateDimensionGroup: Google.Sheets.UpdateDimensionGroupRequest? = nil,
            updateDimensionProperties: Google.Sheets.UpdateDimensionPropertiesRequest? = nil,
            updateEmbeddedObjectBorder: Google.Sheets.UpdateEmbeddedObjectBorderRequest? = nil,
            updateEmbeddedObjectPosition: Google.Sheets.UpdateEmbeddedObjectPositionRequest? = nil,
            updateFilterView: Google.Sheets.UpdateFilterViewRequest? = nil,
            updateNamedRange: Google.Sheets.UpdateNamedRangeRequest? = nil,
            updateProtectedRange: Google.Sheets.UpdateProtectedRangeRequest? = nil,
            updateSheetProperties: Google.Sheets.UpdateSheetPropertiesRequest? = nil,
            updateSlicerSpec: Google.Sheets.UpdateSlicerSpecRequest? = nil,
            updateSpreadsheetProperties: Google.Sheets.UpdateSpreadsheetPropertiesRequest? = nil,
            updateTable: Google.Sheets.UpdateTableRequest? = nil
        ) {
            self.addBanding = addBanding
            self.addChart = addChart
            self.addCommentReply = addCommentReply
            self.addConditionalFormatRule = addConditionalFormatRule
            self.addDataSource = addDataSource
            self.addDimensionGroup = addDimensionGroup
            self.addFilterView = addFilterView
            self.addNamedRange = addNamedRange
            self.addProtectedRange = addProtectedRange
            self.addSheet = addSheet
            self.addSlicer = addSlicer
            self.addTable = addTable
            self.appendCells = appendCells
            self.appendDimension = appendDimension
            self.autoFill = autoFill
            self.autoResizeDimensions = autoResizeDimensions
            self.cancelDataSourceRefresh = cancelDataSourceRefresh
            self.clearBasicFilter = clearBasicFilter
            self.copyPaste = copyPaste
            self.createDeveloperMetadata = createDeveloperMetadata
            self.cutPaste = cutPaste
            self.deleteBanding = deleteBanding
            self.deleteComment = deleteComment
            self.deleteCommentReply = deleteCommentReply
            self.deleteConditionalFormatRule = deleteConditionalFormatRule
            self.deleteDataSource = deleteDataSource
            self.deleteDeveloperMetadata = deleteDeveloperMetadata
            self.deleteDimension = deleteDimension
            self.deleteDimensionGroup = deleteDimensionGroup
            self.deleteDuplicates = deleteDuplicates
            self.deleteEmbeddedObject = deleteEmbeddedObject
            self.deleteFilterView = deleteFilterView
            self.deleteNamedRange = deleteNamedRange
            self.deleteProtectedRange = deleteProtectedRange
            self.deleteRange = deleteRange
            self.deleteSheet = deleteSheet
            self.deleteTable = deleteTable
            self.duplicateFilterView = duplicateFilterView
            self.duplicateSheet = duplicateSheet
            self.findReplace = findReplace
            self.insertComment = insertComment
            self.insertDimension = insertDimension
            self.insertRange = insertRange
            self.mergeCells = mergeCells
            self.moveDimension = moveDimension
            self.pasteData = pasteData
            self.randomizeRange = randomizeRange
            self.refreshDataSource = refreshDataSource
            self.repeatCell = repeatCell
            self.setBasicFilter = setBasicFilter
            self.setDataValidation = setDataValidation
            self.sortRange = sortRange
            self.textToColumns = textToColumns
            self.trimWhitespace = trimWhitespace
            self.unmergeCells = unmergeCells
            self.updateBanding = updateBanding
            self.updateBorders = updateBorders
            self.updateCells = updateCells
            self.updateChartSpec = updateChartSpec
            self.updateCommentPost = updateCommentPost
            self.updateConditionalFormatRule = updateConditionalFormatRule
            self.updateDataSource = updateDataSource
            self.updateDeveloperMetadata = updateDeveloperMetadata
            self.updateDimensionGroup = updateDimensionGroup
            self.updateDimensionProperties = updateDimensionProperties
            self.updateEmbeddedObjectBorder = updateEmbeddedObjectBorder
            self.updateEmbeddedObjectPosition = updateEmbeddedObjectPosition
            self.updateFilterView = updateFilterView
            self.updateNamedRange = updateNamedRange
            self.updateProtectedRange = updateProtectedRange
            self.updateSheetProperties = updateSheetProperties
            self.updateSlicerSpec = updateSlicerSpec
            self.updateSpreadsheetProperties = updateSpreadsheetProperties
            self.updateTable = updateTable
        }
    }
}
