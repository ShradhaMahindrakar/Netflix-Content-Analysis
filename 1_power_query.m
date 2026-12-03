// Power BI: Home > Get data > Blank query > Advanced Editor. Create each query below.
// Edit the path in Source to where you saved the CSV.

// ---------- Query 1: Titles ----------
let
    Source   = Csv.Document(File.Contents("C:\Netflix2026\netflix_titles_2026_sample.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed    = Table.TransformColumnTypes(Promoted, {{"release_year", Int64.Type}, {"imdb_score", type number}, {"votes", Int64.Type}}),
    Dated    = Table.AddColumn(Typed, "DateAdded", each try Date.FromText([date_added], [Culture="en-US"]) otherwise null, type date),
    YearAdd  = Table.AddColumn(Dated, "YearAdded", each Date.Year([DateAdded]), Int64.Type),
    Minutes  = Table.AddColumn(YearAdd, "Minutes", each if [type]="Movie" then try Number.FromText(Text.BeforeDelimiter([duration]," ")) otherwise null else null, Int64.Type),
    Seasons  = Table.AddColumn(Minutes, "Seasons", each if [type]="TV Show" then try Number.FromText(Text.BeforeDelimiter([duration]," ")) otherwise null else null, Int64.Type),
    NoNull   = Table.ReplaceValue(Seasons, "", "Unknown", Replacer.ReplaceValue, {"director","country"}),
    Keep     = Table.RemoveColumns(NoNull, {"cast","description","date_added","duration"})
in
    Keep

// ---------- Query 2: Dim_Genre (bridge) ----------
let
    Source = Titles,
    Pick   = Table.SelectColumns(Source, {"show_id","listed_in"}),
    Split  = Table.ExpandListColumn(Table.TransformColumns(Pick, {{"listed_in", Splitter.SplitTextByDelimiter(", "), type list}}), "listed_in"),
    Rename = Table.RenameColumns(Split, {{"listed_in","Genre"}})
in
    Rename

// ---------- Query 3: Dim_Country (bridge) ----------
let
    Source = Titles,
    Pick   = Table.SelectColumns(Source, {"show_id","country"}),
    Split  = Table.ExpandListColumn(Table.TransformColumns(Pick, {{"country", Splitter.SplitTextByDelimiter(", "), type list}}), "country"),
    Rename = Table.RenameColumns(Split, {{"country","Country"}})
in
    Rename
