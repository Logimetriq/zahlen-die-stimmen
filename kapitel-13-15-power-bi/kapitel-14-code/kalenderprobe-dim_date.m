let
    Dates = List.Dates(#date(2026,1,1), 365, #duration(1,0,0,0)),
    Table = Table.FromList(Dates, Splitter.SplitByNothing(), {"calendar_date"}),
    Types = Table.TransformColumnTypes(Table, {{"calendar_date", type date}}),
    Month = Table.AddColumn(Types, "calendar_month", each Date.ToText([calendar_date], "yyyy-MM"), type text)
in
    Month
