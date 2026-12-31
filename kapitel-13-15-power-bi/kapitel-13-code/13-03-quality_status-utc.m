let
    Quelle = PostgreSQL.Database(Server, Database, [Query = "SELECT data_state, knowledge_cutoff AT TIME ZONE 'UTC' AS knowledge_cutoff, rule_id, checked_object, warehouse_id, population, checked_denominator, missing_count, severity, status, owner, planned_reaction FROM m04.quality_status"]),
    Auswahl = Table.SelectColumns(Quelle, {"data_state", "knowledge_cutoff", "rule_id", "checked_object", "warehouse_id", "population", "checked_denominator", "missing_count", "severity", "status", "owner", "planned_reaction"}),
    Typen = Table.TransformColumnTypes(Auswahl, {{"data_state", type text}, {"knowledge_cutoff", type datetime}, {"rule_id", type text}, {"checked_object", type text}, {"warehouse_id", type text}, {"population", type text}, {"checked_denominator", Int64.Type}, {"missing_count", Int64.Type}, {"severity", type text}, {"status", type text}, {"owner", type text}, {"planned_reaction", type text}})
in
    Typen
