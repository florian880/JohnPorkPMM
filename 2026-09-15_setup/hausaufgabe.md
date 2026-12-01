# 2026-09-15 Setup-HÜ – R, RStudio, Git, eigenes Repo

Name: Florian Benes · 4AHWIT (x)

Angabe ([GRG-PMM/4ahwit-x/README.md](https://github.com/georgernstgraf/GRG-PMM/blob/main/4ahwit-x/README.md), 2026-09-15):
R installieren, optional RStudio, Git installieren, GitHub-Account erstellen, GitHub-Repository klonen,
RStudio-Projekt öffnen, Lektionen in RStudio öffnen und R-Code ausführen.

## Was ich gemacht habe

- R, RStudio und Git mit `winget` installiert (`winget install RProject.R`, `winget install Posit.RStudio`, `winget install git.git`), dazu VS Code.
- Git konfiguriert (`git config --global user.name` / `user.email`).
- GitHub-Account angelegt, eigenes Repo **JohnPorkPMM** erstellt und geklont (erster Commit 2026-09-22).
- In RStudio `tidyverse` und `palmerpenguins` installiert, Lektion SA-01 geöffnet und den Code ausgeführt.

## Nachweis (HÜ-Kontrolle 2026-09-22)

Das Skript `setup_check.R` prüft die Punkte der HÜ-Kontrolle der Reihe nach:

| # | Kontrolle | im Skript |
|---|---|---|
| 1 | R installiert | `R.version.string` |
| 2 | RStudio installiert | `rstudioapi::versionInfo()` |
| 3 | tidyverse + palmerpenguins | `library(...)` ohne Fehler |
| 4 | Daten-Verifikation | `glimpse(penguins)` → 344 Zeilen, 8 Spalten |
| 5 | Git installiert + konfiguriert | `git --version`, `git config user.name` |
| 6 | Repo geklont | `git remote -v` → JohnPorkPMM |
| 8 | Ziel-Plot | Flosse vs. Masse mit `color = species` → `zielplot_flosse_masse.png` |

Punkt 7 (Lektion im Browser geöffnet) lässt sich nicht im Skript belegen.

![Ziel-Plot](zielplot_flosse_masse.png)

## Dateien

| Datei | Inhalt |
|---|---|
| `2026-09-15_setup.Rproj` | RStudio-Projekt |
| `setup_check.R` | Prüfskript |
| `zielplot_flosse_masse.png` | vom Skript gespeicherter Ziel-Plot |
| `konsolenausgabe.txt` | RStudio-Konsolenausgabe eines Durchlaufs |
| `eingaben_konsole.Rhistory` | meine Eingaben in der Console (Beleg für den Testlauf; enthält alle Läufe dieser RStudio-Sitzung – die Konsolenausgabe stammt vom letzten Lauf, nach der Korrektur der Git-Abfrage) |

Hinweis: Die Setup-HÜ wurde im September erledigt; dieser Ordner mit dem Nachweis wurde am 01.12.2026 nachgereicht.
