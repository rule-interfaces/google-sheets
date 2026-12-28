# google-sheets

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

Google's Sheets API as a typed Swift interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-sheets", branch: "main")`
- `.product(name: "Google Sheets", package: "google-sheets")`
- `.product(name: "Google Sheets HTTP Client", package: "google-sheets")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Sheets Test Support", package: "google-sheets")`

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

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/sheets.v4.json`](https://github.com/googleapis/discovery-artifact-manager/blob/cd22e271ccf49cf7b237ed6b74b357069da70b12/discoveries/sheets.v4.json) of googleapis/discovery-artifact-manager, revision 20261215, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Sheets Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
