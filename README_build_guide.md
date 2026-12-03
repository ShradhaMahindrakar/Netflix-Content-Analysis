# Netflix Dashboard 2026: Power BI build guide (~45 min)

Files: `netflix_titles_2026_sample.csv` · `1_power_query.m` · `2_dax_measures.dax` · `netflix-2026-theme.json`

## 1. Load data
1. Save the CSV to `C:\Netflix2026\`.
2. Power BI Desktop > Get data > Blank query > Advanced Editor. Paste each query from `1_power_query.m` (name them `Titles`, `Dim_Genre`, `Dim_Country`). Close & Apply.

## 2. Model (Model view)
- `Dim_Genre[show_id]` -> `Titles[show_id]` (one-to-many from Titles; set cross-filter direction to **Both**).
- `Dim_Country[show_id]` -> `Titles[show_id]` (same).
- `Dim_Date[Date]` -> `Titles[DateAdded]` (one-to-many).
- Sort `Dim_Date[Month]` by `MonthNo`.

## 3. DAX
Modeling > New table/measure, paste from `2_dax_measures.dax`.
Then Modeling > New parameter > Fields: Total Titles, Avg IMDb, Total Votes.

## 4. Theme and canvas
View > Themes > Browse for themes > `netflix-2026-theme.json`.
Format page > Canvas background `#0B0B0F`, size 1280 x 720.

## 5. Pages
**Overview:** 5 New Card visuals (Total Titles, Avg IMDb, Movie %, High Rated Titles, Top Genre). Area chart (Dim_Date[Year], Total Titles, legend Titles[type]). Donut (type). Bar chart (Dim_Country[Country], top 10 by Total Titles). Slicers: type, Year, rating.
**Genres:** Treemap (Dim_Genre[Genre], Total Titles). Bar chart using the field parameter on the X axis. Matrix: Genre rows, `Rating Tier` values.
**Ratings:** Scatter (X = votes, Y = Avg IMDb, Details = title). Table of title, imdb_score, votes with a Top N filter, imdb_score >= 7.5.

## 6. Conditional formatting with SWITCH
Bars/Treemap > Format > Colors > fx > Format style **Field value** > Based on field: `Rating Color`.

## 7. Navigation
Insert > Buttons > Navigator > Page navigator. Style it as a slim left rail. Add a Bookmark per page if you want custom icons.

## 8. Polish
View > Mobile layout; Insert > Smart narrative on the Overview page; File > Save as `Netflix_Dashboard_2026.pbix`.

> The CSV is synthetic sample data in the real Kaggle schema. For the real project, download the Kaggle "Netflix Movies and TV Shows" CSV, add IMDb ratings (`title.basics` + `title.ratings`), and point the `Source` step at it.
