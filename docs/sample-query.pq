let
    Dates = #table({"dateKey", "day"}, {{20260315, #date(2026, 3, 15)}}),
    Activities = #table({"dateKey", "device", "reason"}, {
        {20260315, "DEMO-1", null}, {20260315, "DEMO-2", "Encryption required"}
    }),
    Joined = Table.NestedJoin(Activities, {"dateKey"}, Dates, {"dateKey"}, "dates"),
    Expanded = Table.ExpandTableColumn(Joined, "dates", {"day"}),
    Checked = if Table.RowCount(Expanded) = 2 and List.NonNullCount(Expanded[day]) = 2
        and List.NonNullCount(Expanded[reason]) = 1 then Expanded else error "Unexpected relationship"
in
    Checked
