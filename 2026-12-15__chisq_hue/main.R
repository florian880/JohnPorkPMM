# =============================================================
# HÜ Chi-Quadrat (aufgegeben 2026-12-01, fällig 2026-12-15) – Teil 1
# Florian Benes, 4AHWIT (x), Prozessmanagement (Statistik)
# Angabe: GRG-PMM/4ahwit-x/2026-12-01__chisq_excel/Aufgabe.md
# Ordner ist self-contained: Daten liegen in data/betriebsdaten.csv
# Skript endet laut Angabe bei tab (kein chisq.test, keine Grafik).
# =============================================================

library(tidyverse)

daten <- read_csv("data/betriebsdaten.csv")

# Verschachteltes if_else (wie das Zahlen-Beispiel 1–20 aus der Stunde):
# - masse_mm fehlt (NA)            -> iok bleibt NA
# - Abweichung vom Sollmaß 10,00 mm größer als ± 0,15 mm -> "ausserhalb"
# - sonst                          -> "in_Toleranz"
# round(..., 10) gegen die Float-Falle (z. B. 10.15 - 10 ist nicht exakt 0.15)
daten <- daten |>
  mutate(iok = if_else(
    is.na(masse_mm), NA,
    if_else(round(abs(masse_mm - 10), 10) > 0.15,
            "ausserhalb", "in_Toleranz")
  ))

# Kreuztabelle Maschine x IOK (die 4 NA-Messungen zählt table() nicht mit)
tab <- table(maschine = daten$maschine, iok = daten$iok)
tab
