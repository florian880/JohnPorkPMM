# =============================================================
# 2026-09-15 Setup-HÜ – Nachweis der Installation
# Florian Benes, 4AHWIT (x), Prozessmanagement (Statistik)
# Prüft die Punkte der HÜ-Kontrolle vom 2026-09-22
# (GRG-PMM/4ahwit-x/2026-09-22_git_vscode_Rstudio_installation/2026-09-22_hue-kontrolle.md)
# =============================================================
# Einmalig installieren (falls noch nicht vorhanden):
# install.packages(c("tidyverse", "palmerpenguins"))

# 1. R installiert
R.version.string

# 2. RStudio installiert (nur in RStudio verfügbar)
if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
  rstudioapi::versionInfo()$version
}

# 3. tidyverse + palmerpenguins laden – ohne Fehler
library(tidyverse)
library(palmerpenguins)

# 4. Daten-Verifikation: erwartet 344 Zeilen, 8 Spalten
glimpse(penguins)
dim(penguins)

# 5. Git installiert + konfiguriert
# R/RStudio setzt HOME unter Windows auf "Dokumente" - Git sucht seine
# globale Konfiguration (.gitconfig) aber im Benutzerordner. Darum wird
# die Datei direkt im Benutzerordner abgefragt.
gitconfig <- file.path(Sys.getenv("USERPROFILE"), ".gitconfig")
system2("git", "--version", stdout = TRUE)
system2("git", c("config", "--file", shQuote(gitconfig), "user.name"), stdout = TRUE)

# 6. Eigenes Repo geklont: git remote -v zeigt JohnPorkPMM
system2("git", c("remote", "-v"), stdout = TRUE)

# 8. Ziel-Plot aus Lektion SA-01: Flosse vs. Masse, eingefärbt nach Art
# Hinweis: 2 Pinguine haben keine Messwerte -> Warnung "Removed 2 rows"
# ist erwartet und kein Fehler. Darum werden sie vorher herausgefiltert.
ziel_plot <- penguins |>
  filter(!is.na(flipper_length_mm), !is.na(body_mass_g)) |>
  ggplot(aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossenlänge (mm)", y = "Körpermasse (g)", color = "Art")
ziel_plot
ggsave("zielplot_flosse_masse.png", ziel_plot, width = 7, height = 5)
