# 2026-12-01 Schulübung – Excel: WENN-Funktion (gerade / ungerade)

Name: Florian Benes · 4AHWIT (x) · Schulübung vom 01.12.2026 (im Unterricht mitgeschrieben)

## Dateien

| Datei | Inhalt |
|---|---|
| `gerade_ungerade.xlsx` | Excel-Tabelle aus der Stunde |
| `2026-12-01_excel_wenn_gerade_ungerade.Rproj` | RStudio-Projekt (Ordner = Projektordner) |

## Inhalt

In Spalte C stehen die Zahlen 1 bis 20, daneben ordnet eine verschachtelte WENN-Formel jede Zahl ein:

```
=WENN(C3<10;"na";WENN(REST(C3;2)>0;"ungerade";"gerade"))
```

(englisch: `=IF(C3<10,"na",IF(MOD(C3,2)>0,"ungerade","gerade"))`)

- Ist die Zahl kleiner als 10, kommt `na` heraus – sie wird nicht bewertet.
- Sonst prüft `REST(C3;2)` den Rest beim Teilen durch 2: Rest 1 → `ungerade`, Rest 0 → `gerade`.

Ergebnis: 1–9 → `na`, ab 10 abwechselnd `gerade` (10, 12, …, 20) und `ungerade` (11, 13, …, 19).

Dieselbe Logik in R wäre:

```r
x <- 1:20
ifelse(x < 10, NA, ifelse(x %% 2 > 0, "ungerade", "gerade"))
```
