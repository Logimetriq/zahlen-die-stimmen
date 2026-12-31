"""Kapitel 10, Abschnitt "Der Abgleich in pandas".

Vergleicht vier erwartete Bestellungen mit einem veränderten Ergebnis:
Aus Bestellung 4714 ist 4799 geworden. Anzahl und Summe stimmen trotzdem.
"""
import pandas as pd

keys = ["order_id"]

expected = pd.DataFrame({
    "order_id": ["4711", "4712", "4713", "4714"],
    "order_amount_eur": ["100.00", "200.00", "300.00", "400.00"],
})
actual = expected.copy()
actual["order_id"] = actual["order_id"].replace("4714", "4799")

paired = expected.merge(actual, on=keys, how="outer",
                        validate="one_to_one", indicator=True,
                        suffixes=("_soll", "_ist"))

soll = pd.to_numeric(paired["order_amount_eur_soll"])
ist = pd.to_numeric(paired["order_amount_eur_ist"])
beide_fehlen = soll.isna() & ist.isna()
gleich = (soll == ist).fillna(False) | beide_fehlen

paired["status"] = "value_mismatch"
paired.loc[gleich, "status"] = "matched"
nur_soll = paired["_merge"] == "left_only"
nur_ist = paired["_merge"] == "right_only"
paired.loc[nur_soll, "status"] = "missing"
paired.loc[nur_ist, "status"] = "unexpected"
print(paired[["order_id", "_merge", "status"]]
      .to_string(index=False))
