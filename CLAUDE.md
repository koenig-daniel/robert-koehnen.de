# Claude-Anweisungen für robert-koehnen.de

## Session-Management

### Session-Start ("Guten Morgen")
1. `_start_session.ps1` ausführen (git pull + Status)
2. Memory lesen und Kontext auffrischen
3. Kurz bestätigen was bekannt ist (aktueller Stand, offene Punkte)
4. Offene Backlog-Punkte aus dem Memory nennen

### Session-Ende ("Gute Nacht")
1. Memory aktualisieren — alle wichtigen Erkenntnisse, Änderungen, offene Punkte sichern
2. Backlog aktualisieren
3. `_end_session.ps1` ausführen (git commit + push)

## Projekt-Übersicht

Website für Robert Köhnen, Fantasy-Autor (Bruder des Nutzers).

- `index.html` — Hauptseite (One-Pager): Hero, Autor-Bio, Serien, Einzelbände, Footer
- `style.css` — Dark-Mode-Design, Gold-Akzente, Particle-Hintergrund + Unterseiten-CSS-Klassen
- `bio.md` — Autoren-Bio (Quelle für Website-Text)
- `robert_koehnen.jpg` — Autorenfoto
- `covers/` — 14 Buchcover-Bilder (JPG)
- `fonts/` — Lokale WOFF2-Dateien (Playfair Display, Source Sans 3) — DSGVO-konform, kein Google CDN
- `fonts.css` — @font-face-Deklarationen für lokale Fonts
- `impressum.html` — Impressum nach § 5 DDG (Name, Adresse Erkrath, E-Mail)
- `datenschutz.html` — Datenschutzerklärung (GitHub-Pages-Hosting, lokale Fonts, keine Cookies/Tracking, Amazon-Links)
- `schule-der-abenddaemmerung/index.html` — Unterseite: Serienbeschreibung, FAQ, alle 7 Bände
- `fluestern-im-zwielicht/index.html` — Unterseite: Serienbeschreibung, Figuren, FAQ, alle 4 Teile
- `das-land-der-seele/index.html` — Unterseite: Buchbeschreibung, Figuren, FAQ
- `trailers/` — Arbeitsverzeichnis für KI-generierte Buchtrailer-Clips (fal.ai). `vorlagen/` (Referenzbilder), `config/` (Modell/Prompts je Trailer), `output/` (generierte Clips, gitignored). Details siehe „Buchtrailer"-Abschnitt unten.

## Bücher

**Die Schule der Abenddämmerung** (8 Bände, abgeschlossen):
Band 1–8: Abenddämmerung, Der Violette Mann, Schleichende Risse, Kalte Fronten, Glanz und Schatten, Hungrige Wellen, Unter falscher Sonne, Der letzte Schritt

**Flüstern im Zwielicht** (4 Teile):
Teil 1–4: Der Meister der Flammen, Das Land im Schnee, Der Verlassene Wald, Die Reise in die Schatten

**Einzelbände:** Das Reich der Feen, Das Land der Seele

Amazon-Autorenseite: https://www.amazon.de/stores/Robert-K%C3%B6hnen/author/B0DGB2V4HJ

## Buchtrailer

Serienkonzept (Leitidee für alle Trailer): **Die Bücher ziehen einen in die Fantasy-Welt** — Trailer
beginnen in der echten Realität und kippen im Verlauf in den Dark-Fantasy-Look der Bücher.

- Erzeugung via fal.ai MCP-Server (`fal-ai`, user-scoped, Pay-per-Use, kein Abo) — Setup siehe
  Einrichtung unten. Standbilder mit Referenzbild-Konditionierung (z.B. `nano-banana-pro/edit`),
  Animation mit Start-/End-Frame-Interpolation (z.B. `seedance-2.0/image-to-video`).
- Nachbearbeitung (Hochkant-Reframe, Zeitlupe/Freeze-Effekte) lokal mit ffmpeg, siehe `trailers/`.
- **Regel: Nie Source-Footage kürzen/wegschneiden.** Wenn die Kamera (Crop-Schwenk) etwas tun soll,
  während das eigentliche Video "pausieren" soll (z.B. während eines Schwenks), einen Einzelframe
  einfrieren und die Gesamtlänge entsprechend verlängern — nicht Footage überspringen oder abschneiden.
- Erster Trailer in Arbeit: „Die Schule der Abenddämmerung" Band 1, Bus-Szene (Realität → Magier-Reveal).

## Design-Prinzipien — immer einhalten

- **Dark Fantasy Ästhetik** — Hintergrund `#0e0f13`, Goldakzente `#c9a96e`, Partikel-Animation
- **Schriften** — Playfair Display (Überschriften, Italic), Source Sans 3 (Fließtext, 300)
- **Buchkarten** — Cover oben (aspect-ratio 2/3), Info unten, Button "Bei Amazon"
- **Keine externen Abhängigkeiten** — kein Framework, kein Build-Tool, plain HTML/CSS/JS, Fonts lokal
- **Hosting** — GitHub Pages (Repo: koenig-daniel/robert-koehnen.de, öffentlich), Custom Domain robert-koehnen.de, HTTPS via Let's Encrypt
- **Unterseiten-Struktur** — Unterordner mit `index.html` (z.B. `schule-der-abenddaemmerung/index.html`); Pfade relativ mit `../`; Nav-Name als `<a href="../">` statt `<span>`; Partikel-Script identisch kopieren; CSS-Klassen in `style.css` (`.hero--series`, `.prose-section`, `.spotlight`, `.faq-section`, `.charakter-grid`)

## Wichtige Regeln

- Kein Build-Schritt — direkt editierbare Dateien, kein npm, kein Bundler
- Fonts NIE wieder auf Google CDN umstellen — `fonts.css` + `fonts/` sind die einzige Quelle
- Cover-Dateinamen exakt beachten (Leerzeichen in einem Dateinamen: `Fluestern_im_Zwielicht_1_Der Meister_der_Flammen.jpg`)
- `_end_session.ps1` prüft vor jedem Commit automatisch auf Google-Fonts-CDN-Referenzen (`fonts.googleapis.com`/`fonts.gstatic.com`) in allen HTML/CSS-Dateien und bricht Commit/Push ab, falls gefunden — Absicherung für die Aussage „keine Google Fonts" in `datenschutz.html`
- Bei Änderungen an `impressum.html`/`datenschutz.html`: rechtlich relevante Angaben (Hosting-Anbieter, Verkaufskanal Amazon, Adresse) bleiben konkret benannt; reine Implementierungsdetails ohne Offenlegungspflicht (z. B. Schriftart-Namen) generisch halten, um Wartungsaufwand zu vermeiden

## Einrichtung (neuer Rechner)

### 1. Tools installieren
```powershell
winget install Git.Git GitHub.cli Microsoft.VisualStudioCode OpenJS.NodeJS Gyan.FFmpeg
```
`ffmpeg` wird für die Buchtrailer-Nachbearbeitung gebraucht (Hochkant-Reframe, Freeze-Frame-Effekte).

### 2. Claude Code
```powershell
npm install -g @anthropic-ai/claude-code
```

### 3. GitHub einrichten
```powershell
git config --global user.name "Dein Name"
git config --global user.email "deine@email.de"
gh auth login
```

### 4. Repository klonen
```powershell
git clone https://github.com/koenig-daniel/robert-koehnen.de.git C:\dev\robert-koehnen.de
```

### 5. OneDrive-Symlink für Claude-Memory
Damit Memory zwischen Rechnern synchronisiert wird (Admin-PowerShell, nur wenn noch kein Symlink):
```powershell
Remove-Item "C:\Users\$env:USERNAME\.claude" -Recurse -Force
New-Item -ItemType SymbolicLink -Path "C:\Users\$env:USERNAME\.claude" -Target "C:\Users\$env:USERNAME\OneDrive\.claude"
```

### 6. Claude Code Berechtigungen
In `.claude/settings.local.json` im Projektverzeichnis (siehe dort).

### 7. fal.ai MCP-Server für Buchtrailer (optional)
1. API-Key im fal.ai-Dashboard erzeugen
2. Als persistente Umgebungsvariable setzen (neues Terminal danach nötig):
   ```powershell
   setx FAL_KEY "dein-api-key"
   ```
3. MCP-Server registrieren:
   ```powershell
   claude mcp add --transport http fal-ai https://mcp.fal.ai/mcp --header "Authorization: Bearer ${FAL_KEY}" -s user
   ```
