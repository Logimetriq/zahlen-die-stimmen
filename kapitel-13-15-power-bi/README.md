# Kapitel 13 bis 15 · Power BI

Der Ordner `projekt/` enthält den fertigen **Operationsbericht** im Stand von Kapitel 15: Semantic Model mit Beziehungen und Measures, die Berichtsseite und die beiden Rollen für Row-Level Security. In `kapitel-13-code/`, `kapitel-14-code/` und `kapitel-15-code/` stehen alle Power-Query- und DAX-Blöcke des Buchs als einzelne Dateien.

## Voraussetzungen

- Windows mit Power BI Desktop
- PostgreSQL mit der Datenbank aus der Einrichtung und den drei Schritten aus Kapitel 12:

```text
psql -U postgres -d zahlen_die_stimmen -f kapitel-12-sql-modelle/12-00-quelltabellen.sql
psql -U postgres -d zahlen_die_stimmen -f kapitel-12-sql-modelle/12-01-modelle-v1.sql
psql -U postgres -d zahlen_die_stimmen -f kapitel-12-sql-modelle/12-02-aenderung-v1-1.sql
```

## Öffnen und verbinden

1. Falls Ihre Power-BI-Version Projektdateien noch als Vorschaufeature führt: unter **Datei → Optionen und Einstellungen → Optionen → Vorschaufeatures** die Option **Power BI-Projektdateien (.pbip)** aktivieren.
2. `projekt/Operationsbericht.pbip` öffnen.
3. Unter **Start → Daten transformieren → Parameter bearbeiten** prüfen:
   - `Server`: voreingestellt `localhost:5432`; anpassen, wenn Ihr PostgreSQL einen anderen Port verwendet
   - `Database`: voreingestellt `zahlen_die_stimmen`
4. **Aktualisieren** wählen und die Anmeldedaten Ihrer PostgreSQL-Datenbank eingeben (Datenbank-Anmeldung, etwa Benutzer `postgres`).

Bei der ersten Aktualisierung fragt Power BI zweimal nach:

- **„Native Datenbankabfrage“**: Zwei Tabellen lesen ihre Daten mit einer SQL-Abfrage, die Zeitangaben nach UTC umrechnet. Mit **Ausführen** genehmigen.
- **„Verschlüsselungsunterstützung“**: Eine lokale PostgreSQL-Installation bietet meist keine verschlüsselte Verbindung an. Für die Datenbank auf dem eigenen Rechner mit **OK** unverschlüsselt verbinden.

Öffnet Power BI nach dem Laden eine Startansicht, führt **Esc** oder ein Klick auf die Berichtsansicht links zurück zur Seite.

Danach zeigt die Seite die Werte aus Kapitel 15: vier angenommene Bestellungen, vier bekannte Abschlüsse, 1.000 EUR Bestellbetrag, 75 Minuten mittlere Bearbeitungsdauer, zwei von vier über 60 Minuten und eine von zwei Bestandszeilen bewertet. Der bekannte Teilwert beträgt 1.000 EUR. Der vollständige Wert ist unbekannt.

Bei einem fehlenden Abschluss kann Power BI über die inaktive Beziehung einen leeren Kalendereintrag ergänzen. Der Seitenfilter **Kalendertag ist nicht blank** hält den Stichtag für die Bestandsanzeige eindeutig. Eine Bestellung ohne Abschluss bleibt über ihren Annahmetag sichtbar.

## Codeblöcke verwenden

Legen Sie benannte DAX-Measures einzeln über **Neues Measure** an. Beim Abschnitt über CALCULATE legen Sie zuerst `Bestellanzahl` aus Datei 14-20 und `Bekannte Abschlüsse` aus Datei 14-21 an, dann bearbeiten Sie die Dateien 14-03 bis 14-05. Ausdrücke ohne Namen sind Beispiele für den rechten Teil einer Measure-Formel. Die Datei 14-18 führen Sie in der **DAX-Abfrageansicht** aus.

Die beiden letzten DAX-Dateien aus Kapitel 15 enthalten Tabellenregeln für die Rolle `OPS_FRANKFURT`.

### Kalenderprobe für Kapitel 14

1. Kopieren Sie den gesamten Ordner `projekt/` und öffnen Sie das Projekt in der Kopie.
2. Ersetzen Sie im Power-Query-Editor unter **Erweiterter Editor** den Inhalt von `m04 dim_date` durch `kapitel-14-code/kalenderprobe-dim_date.m` und den Inhalt von `m04 fact_orders` durch `kapitel-14-code/kalenderprobe-fact_orders.m`.
3. Übernehmen Sie die Änderungen und markieren Sie `m04 dim_date` als Datumstabelle mit `calendar_date`. `received_date` bleibt aktiv, `processed_date` inaktiv.
4. Prüfen Sie die Beträge mit einem Datumsfilter für den 14., 15. und 16. September. Für die Beispiele 14-16 und 14-17 legen Sie in der Kopie zwei Measures an, etwa `Seit Monatsbeginn` und `Vortag`. Verwenden Sie jeweils den Ausdruck aus der Datei als Formel.

## Rollen testen

Unter **Modellierung → Anzeigen als** die Rolle `OPS_FRANKFURT` wählen. Der Bericht zeigt dann nur Lager Frankfurt (301): zwei Bestellungen mit 300 EUR. Eine Person darf immer nur eine der beiden Rollen haben: Mehrere Rollen addieren ihre Berechtigungen.
