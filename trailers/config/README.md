# Trailer-Konfigurationen

Pro Buch/Trailer eine Datei `<serie-oder-buch-slug>.md` (z. B. `schule-der-abenddaemmerung-1.md`)
mit folgendem Aufbau:

```markdown
# Trailer: <Buchtitel>

**Status:** geplant | in Arbeit | fertig
**fal.ai-Modell:** <model-id, z. B. fal-ai/kling-video/v2/standard/image-to-video>
**Referenzbilder:** vorlagen/<dateiname(n)>

## Szenen

### Szene 1
**Prompt:** ...
**Referenzbild:** vorlagen/...
**Ergebnis:** output/<dateiname>.mp4 (sobald generiert)

### Szene 2
...
```

Ein Eintrag pro Szene, damit Prompts und Modellwahl nachvollziehbar bleiben und sich Trailer bei
Bedarf mit demselben Rezept neu generieren oder anpassen lassen.
