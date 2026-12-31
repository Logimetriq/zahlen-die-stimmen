let
    Midnight = #table(type table [order_id=text, revision_id=text, customer_id=text, warehouse_id=text, product_id=text, order_amount_eur=number, currency=text, event_at=datetime, received_at=datetime, processed_at=datetime, available_at=datetime, processing_group=text, received_date=date, processed_date=date, duration_min=number], {{"FIXTURE-MIDNIGHT", "1", "101", "301", "201", 100, "EUR", #datetime(2026,9,14,23,45,0), #datetime(2026,9,14,23,45,0), #datetime(2026,9,15,0,15,0), #datetime(2026,9,15,0,16,0), "FIXTURE", #date(2026,9,14), #date(2026,9,15), 30}}),
    Money = Table.TransformColumnTypes(Midnight, {{"order_amount_eur", Currency.Type}})
in
    Money
