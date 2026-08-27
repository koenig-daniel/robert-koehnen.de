# Buchtrailer-Videos

Arbeitsverzeichnis für die Erzeugung von Buchtrailer-Clips via fal.ai (MCP-Server `fal-ai`,
Pay-per-Use, kein Abo — siehe Setup in der Session vom 2026-08-11).

## Struktur

- `vorlagen/` — Bestehende Bilder als Referenz/Vorlage für die Video-Generierung (Cover,
  Charakterbilder, Stimmungsbilder). Werden manuell hier abgelegt.
- `config/` — Eine Markdown-Datei pro Trailer/Buch: verwendetes fal.ai-Modell, Prompts je Szene,
  Referenzbilder, Status, Ergebnis-Pfade. Siehe `config/README.md` für das Format.
- `output/` — Generierte Video-Clips. **Nicht in git** (siehe `.gitignore`) — Binärdateien, viele
  Iterationen erwartet, würde das öffentliche Repo unnötig aufblähen.

## Fertige Trailer einbinden

Sobald ein Clip final ist, wird er nicht aus `trailers/output/` heraus auf der Website eingebunden,
sondern an die passende Stelle kopiert (z. B. als Hero-Video auf der jeweiligen Serien-Unterseite)
und dort regulär committed.
