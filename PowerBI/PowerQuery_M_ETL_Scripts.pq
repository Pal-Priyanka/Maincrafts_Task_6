// ============================================================================
// MAINCRAFTS TECHNOLOGY - TASK 6
// Power Query (M) ETL Scripts — Phase 2 Data Preparation
// Replace FolderPath with your local Task_6_Dataset directory path.
// ============================================================================

// --- Query 1: dim_calendar ---
let
    StartDate = #date(2016, 9, 1),
    EndDate = #date(2018, 12, 31),
    DayCount = Duration.Days(EndDate - StartDate) + 1,
    DateList = List.Dates(StartDate, DayCount, #duration(1, 0, 0, 0)),
    ToTable = Table.FromList(DateList, Splitter.SplitByNothing(), {"date"}),
    SetType = Table.TransformColumnTypes(ToTable, {{"date", type date}}),
    AddYear = Table.AddColumn(SetType, "year", each Date.Year([date]), Int64.Type),
    AddQuarter = Table.AddColumn(AddYear, "quarter", each Date.QuarterOfYear([date]), Int64.Type),
    AddMonth = Table.AddColumn(AddQuarter, "month", each Date.Month([date]), Int64.Type),
    AddMonthName = Table.AddColumn(AddMonth, "month_name", each Date.MonthName([date]), type text),
    AddYearMonth = Table.AddColumn(AddMonthName, "year_month", each Date.ToText([date], "yyyy-MM"), type text),
    AddDayOfWeek = Table.AddColumn(AddYearMonth, "day_of_week", each Date.DayOfWeek([date], Day.Monday) + 1, Int64.Type),
    AddIsWeekend = Table.AddColumn(AddDayOfWeek, "is_weekend", each if [day_of_week] >= 6 then 1 else 0, Int64.Type)
in
    AddIsWeekend

// --- Query 2: dim_geolocation_zip (Deduplicated Centroid) ---
let
    Source = Csv.Document(File.Contents(FolderPath & "\olist_geolocation_dataset.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedType = Table.TransformColumnTypes(PromotedHeaders, {
        {"geolocation_zip_code_prefix", Int64.Type},
        {"geolocation_lat", type number},
        {"geolocation_lng", type number},
        {"geolocation_city", type text},
        {"geolocation_state", type text}
    }),
    RemovedDuplicates = Table.Distinct(ChangedType),
    FilteredBrazil = Table.SelectRows(RemovedDuplicates, each [geolocation_lat] >= -34 and [geolocation_lat] <= 6 and [geolocation_lng] >= -75 and [geolocation_lng] <= -34),
    TrimmedUpper = Table.TransformColumns(FilteredBrazil, {
        {"geolocation_city", each Text.Proper(Text.Trim(_)), type text},
        {"geolocation_state", each Text.Upper(Text.Trim(_)), type text}
    }),
    GroupedZip = Table.Group(TrimmedUpper, {"geolocation_zip_code_prefix"}, {
        {"latitude", each List.Median([geolocation_lat]), type number},
        {"longitude", each List.Median([geolocation_lng]), type number},
        {"city", each List.First([geolocation_city]), type text},
        {"state", each List.First([geolocation_state]), type text}
    }),
    RenamedZip = Table.RenameColumns(GroupedZip, {{"geolocation_zip_code_prefix", "zip_code_prefix"}})
in
    RenamedZip

// --- Query 3: dim_products (Typo Fix, Translation Merge & Imputation) ---
let
    RawProducts = Csv.Document(File.Contents(FolderPath & "\olist_products_dataset.csv"), [Delimiter=",", Encoding=65001]),
    PromotedP = Table.PromoteHeaders(RawProducts, [PromoteAllScalars=true]),
    FixedTypos = Table.RenameColumns(PromotedP, {
        {"product_name_lenght", "product_name_length"},
        {"product_description_lenght", "product_description_length"}
    }),
    ReplacedNullCat = Table.ReplaceValue(FixedTypos, null, "unknown", Replacer.ReplaceValue, {"product_category_name"}),
    RawTrans = Csv.Document(File.Contents(FolderPath & "\product_category_name_translation.csv"), [Delimiter=",", Encoding=65001]),
    PromotedT = Table.PromoteHeaders(RawTrans, [PromoteAllScalars=true]),
    Merged = Table.NestedJoin(ReplacedNullCat, {"product_category_name"}, PromotedT, {"product_category_name"}, "Trans", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(Merged, "Trans", {"product_category_name_english"}, {"category_english"}),
    FilledTrans = Table.AddColumn(Expanded, "category_english_clean", each
        if [category_english] <> null then [category_english]
        else if [product_category_name] = "portateis_cozinha_e_preparadores_de_alimentos" then "portable_kitchen_food_prep"
        else if [product_category_name] = "pc_gamer" then "pc_gamer"
        else "unknown", type text)
in
    FilledTrans

// --- Query 4: fact_orders (Lead Times & SLA Flags) ---
let
    Source = Csv.Document(File.Contents(FolderPath & "\olist_orders_dataset.csv"), [Delimiter=",", Encoding=65001]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Promoted, {
        {"order_purchase_timestamp", type datetime},
        {"order_approved_at", type datetime},
        {"order_delivered_carrier_date", type datetime},
        {"order_delivered_customer_date", type datetime},
        {"order_estimated_delivery_date", type datetime}
    }),
    AddDeliveryDays = Table.AddColumn(Typed, "delivery_days", each
        if [order_delivered_customer_date] <> null then Duration.TotalDays([order_delivered_customer_date] - [order_purchase_timestamp]) else null, type number),
    AddLateFlag = Table.AddColumn(AddDeliveryDays, "is_late_delivery", each
        if [order_delivered_customer_date] <> null then (if [order_delivered_customer_date] > [order_estimated_delivery_date] then 1 else 0) else null, Int64.Type),
    AddPurchaseDate = Table.AddColumn(AddLateFlag, "purchase_date", each DateTime.Date([order_purchase_timestamp]), type date)
in
    AddPurchaseDate
