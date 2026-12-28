import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sheet: Hashable, Sendable, JSON.Coded {
        @Named("bandedRanges")
        public var bandedRanges: [Google.Sheets.BandedRange]?
        @Named("basicFilter")
        public var basicFilter: Google.Sheets.BasicFilter?
        public var charts: [Google.Sheets.EmbeddedChart]?
        @Named("columnGroups")
        public var columnGroups: [Google.Sheets.DimensionGroup]?
        @Named("commentAnchors")
        public var commentAnchors: [Google.Sheets.CommentAnchor]?
        @Named("conditionalFormats")
        public var conditionalFormats: [Google.Sheets.ConditionalFormatRule]?
        public var data: [Google.Sheets.GridData]?
        @Named("developerMetadata")
        public var developerMetadata: [Google.Sheets.DeveloperMetadata]?
        public var drawings: [Google.Sheets.Drawing]?
        @Named("embeddedImages")
        public var embeddedImages: [Google.Sheets.EmbeddedImage]?
        @Named("filterViews")
        public var filterViews: [Google.Sheets.FilterView]?
        public var merges: [Google.Sheets.GridRange]?
        public var properties: Google.Sheets.SheetProperties?
        @Named("protectedRanges")
        public var protectedRanges: [Google.Sheets.ProtectedRange]?
        @Named("rowGroups")
        public var rowGroups: [Google.Sheets.DimensionGroup]?
        public var slicers: [Google.Sheets.Slicer]?
        public var tables: [Google.Sheets.Table]?

        public init(
            bandedRanges: [Google.Sheets.BandedRange]? = nil,
            basicFilter: Google.Sheets.BasicFilter? = nil,
            charts: [Google.Sheets.EmbeddedChart]? = nil,
            columnGroups: [Google.Sheets.DimensionGroup]? = nil,
            commentAnchors: [Google.Sheets.CommentAnchor]? = nil,
            conditionalFormats: [Google.Sheets.ConditionalFormatRule]? = nil,
            data: [Google.Sheets.GridData]? = nil,
            developerMetadata: [Google.Sheets.DeveloperMetadata]? = nil,
            drawings: [Google.Sheets.Drawing]? = nil,
            embeddedImages: [Google.Sheets.EmbeddedImage]? = nil,
            filterViews: [Google.Sheets.FilterView]? = nil,
            merges: [Google.Sheets.GridRange]? = nil,
            properties: Google.Sheets.SheetProperties? = nil,
            protectedRanges: [Google.Sheets.ProtectedRange]? = nil,
            rowGroups: [Google.Sheets.DimensionGroup]? = nil,
            slicers: [Google.Sheets.Slicer]? = nil,
            tables: [Google.Sheets.Table]? = nil
        ) {
            self.bandedRanges = bandedRanges
            self.basicFilter = basicFilter
            self.charts = charts
            self.columnGroups = columnGroups
            self.commentAnchors = commentAnchors
            self.conditionalFormats = conditionalFormats
            self.data = data
            self.developerMetadata = developerMetadata
            self.drawings = drawings
            self.embeddedImages = embeddedImages
            self.filterViews = filterViews
            self.merges = merges
            self.properties = properties
            self.protectedRanges = protectedRanges
            self.rowGroups = rowGroups
            self.slicers = slicers
            self.tables = tables
        }
    }
}
