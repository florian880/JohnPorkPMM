# Hausaufgabe UE 1 — Daten visualisieren

Name: Florian Benes &nbsp;&nbsp;&nbsp; Abgabe: 28.10.2026 (Skript + Testlauf nachgereicht 16.–17.11.2026)

**Lektüre:** R4DS 2e, [Kap. 1 Data visualization](https://r4ds.hadley.nz/data-visualize.html)
und [Kap. 2 Workflow: basics](https://r4ds.hadley.nz/workflow-basics.html) —
lies sie zuerst, die Aufgaben bauen darauf auf.

**Skript:** Der gesamte Code dieser Hausaufgabe steht in [`sa01_ggplot.R`](sa01_ggplot.R) (läuft von oben nach unten durch, Source-Button). Belege für den Testlauf: `konsolenausgabe.txt` (Ausgabe), `eingaben_konsole.Rhistory` (meine Eingaben), `sa01_zielplot.png` und `sa01_eigene_frage.png` (vom Skript gespeicherte Plots).

---

## 1. Setup + erstes Ritual

Installiere `tidyverse` und `palmerpenguins` (falls noch nicht geschehen) und
führe aus:

```r
library(tidyverse)
library(palmerpenguins)

glimpse(penguins)
```

- Wie viele Zeilen (Pinguine)? 344 &nbsp; Wie viele Spalten? 8
- Welchen Typ hat `species`? factor &nbsp; `body_mass_g`? integer

---

## 2. Die Einstiegsfrage nachbauen

Baue im **Skript** (nicht in der Konsole!) das Ziel-Bild aus der Stunde nach:

```r
ggplot(penguins,
       aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossengröße (mm)", y = "Körpermasse (g)")
```
![Zielplot: Flossengröße vs. Körpermasse nach Art](sa01_zielplot.png)
- Steigt die Körpermasse mit der Flossengröße für **alle drei Arten**? Ja – bei allen drei Arten (Adelie, Chinstrap, Gentoo) steigt die Körpermasse mit der Flossengröße, die Punktwolke jeder Art läuft nach rechts oben.
- Welche Art ist am schwersten? Gentoo (größte Flossen und klar die höchste Körpermasse, großteils über 4500 g).

---

## 3. Vorhersagen (ohne R — erst hinschreiben!)

**a)** Was unterscheidet diese beiden Zeilen im Ergebnis?

```r
ggplot(penguins, aes(x = species, y = body_mass_g)) + geom_point(color = "red")
ggplot(penguins, aes(x = species, y = body_mass_g, color = species)) + geom_point()
```

Vorhersage: erste Zeile alles rot(colour=rot), zweite nach species eingefärbt(color=species)

<br>R-Ergebnis (ausführen und vergleichen): Vorhersage stimmt. Erste Zeile: alle Punkte rot, keine Legende – `color = "red"` steht außerhalb von `aes()` und ist eine feste Einstellung. Zweite Zeile: jede Art hat eine eigene Farbe plus Legende – `color = species` steht in `aes()` und ist ein Mapping auf eine Spalte.  
![Alle Punkte rot (color = "red" in geom_point)](Screenshot%202026-10-13%20001856.png)

**b)** Was passiert, wenn du das `+` an den Zeilenanfang stellst?

```r
ggplot(penguins, aes(x = body_mass_g))
  + geom_histogram(binwidth = 250)
```

Vorhersage: funktioniert nicht

<br>R-Ergebnis: Vorhersage stimmt, es kommt ein Fehler. Die erste Zeile ist für R schon ein fertiger Befehl (leeres Koordinatensystem), die zweite Zeile beginnt mit `+` und R meldet: *Cannot use `+` with a single argument. Did you accidentally put `+` on a new line?*

---

## 4. Eine eigene Frage finden

Wähle zwei Zahlen-Spalten der Pinguine, die dich interessieren, und baue ein
Streudiagramm mit sinnvollen `labs()`-Achsentiteln. Ergänze `geom_smooth()`.

- Deine Frage (in einem Satz): Hängt die Schnabellänge der Pinguine mit ihrer Körpermasse zusammen?
- Was zeigt der Plot? (2 Sätze): Pinguine mit längerem Schnabel sind im Durchschnitt schwerer. Der Trend ist klar steigend, auch wenn die Punkte etwas streuen.
![Schnabellänge vs. Körpermasse mit geom_smooth](sa01_eigene_frage.png)

---

## 5. Kapitel-Check (Kap. 2 — Workflow: basics)

Antworte in eigenen Worten (1–2 Sätze je Frage):

- Warum steht das `+` in `ggplot2` **immer am Zeilenende** — was würde auch
  technisch passieren, wenn du es ans Zeilenanfang stellst? Wie meldet sich R?

  Das + zeigt R, dass der Befehl weitergeht und noch eine nächste Zeile dazugehört.
Wenn du das + an den Anfang stellst, denkt R, dass ein neuer Befehl beginnt, und meldet einen Fehler

- Warum speichert man Werte mit `<-` in einem Skript, statt sie in der
  Konsole direkt auszurechnen?

  Im Skript bleiben deine Berechnungen dauerhaft gespeichert, sodass du sie jederzeit wieder ausführen kannst.
In der Konsole verschwinden alle Ergebnisse, sobald du R schließt — im Skript ist alles nachvollziehbar und wiederholbar.
