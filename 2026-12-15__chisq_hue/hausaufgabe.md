# HÜ Chi-Quadrat – aufgegeben 2026-12-01, fällig 2026-12-15

Name: Florian Benes · 4AHWIT (x)

Angabe: [GRG-PMM/4ahwit-x/2026-12-01__chisq_excel/Aufgabe.md](https://github.com/georgernstgraf/GRG-PMM/blob/main/4ahwit-x/2026-12-01__chisq_excel/Aufgabe.md)

## Dateien

| Datei | Inhalt |
|---|---|
| `2026-12-15__chisq_hue.Rproj` | RStudio-Projekt (der Ordner ist der Projektordner, self-contained) |
| `main.R` | Teil 1: CSV einlesen, verschachteltes `if_else` → `iok`, Kreuztabelle `tab` (Skript endet bei `tab`) |
| `data/betriebsdaten.csv` | Betriebsdaten aus dem Unterrichtsprojekt vom 2026-11-10 |
| `chisq_if_else.xlsx` | Teil 2: Excel aus der Stunde (`if_else.xlsx`), im **gleichen Tabellenblatt** um die Chi-Quadrat-Auswertung erweitert (ab Spalte F) |
| `konsolenausgabe.txt` | RStudio-Konsolenausgabe eines Durchlaufs (Restart R → Source) |
| `eingaben_konsole.Rhistory` | meine Eingaben in der Console (Beleg für den Testlauf) |

## Teil 1 – `tab` aus R

| Maschine | ausserhalb | in_Toleranz |
|---|---|---|
| M1 | 0 | 37 |
| M2 | 0 | 39 |
| M3 | 4 | 36 |

Die 4 fehlenden Messwerte (`NA`: 3 bei M1, 1 bei M2) bekommen `iok = NA` und werden von `table()` nicht mitgezählt → 116 bewertete Teile.

## Teil 2 – Chi-Quadrat von Hand (Excel)

Alle Werte im Excel sind Formeln, nur die beobachteten Häufigkeiten sind aus `tab` eingetragen.

1. **beobachtet** + Zeilen- und Spaltensummen (gesamt 116)
2. **Anteil unter H0** = Spaltensumme / Gesamtsumme (ausserhalb 4/116 = 0,0345)
3. **H0-erwartet** = Zeilensumme × Anteil, z. B. M3 ausserhalb: 40 × 0,0345 = 1,3793
4. **chisq-Beitrag** = (beobachtet − erwartet)² / erwartet, z. B. M3 ausserhalb: (4 − 1,3793)² / 1,3793 = 4,9793
5. Summen der Beiträge → **X² = 7,8714**

Zusätzlich: Freiheitsgrade (3 − 1) · (2 − 1) = 2, p-Wert mit `CHISQ.DIST.RT` = **0,0195**.

## Interpretation

Bei α = 5 % ist p = 0,0195 < 0,05 → H0 („die Ausschussquote ist bei allen drei Maschinen gleich“) wird verworfen. Den größten Beitrag zu X² liefert M3 ausserhalb (4,98 von 7,87): Alle 4 Teile außerhalb der Toleranz kommen von M3.

**Einschränkung:** Die erwarteten Häufigkeiten in der Spalte „ausserhalb“ liegen nur bei ca. 1,3 – die Faustregel für den Chi-Quadrat-Test verlangt mindestens 5. Darum warnt R bei `chisq.test(tab)` „Chi-Quadrat-Approximation kann inkorrekt sein“. Das Ergebnis ist also nur ein Hinweis, kein sicherer Beweis (laut Angabe endet das Skript ohnehin bei `tab`, der Test wird nur im Excel gerechnet).
