# Technologie: HTML

Eine Datei, normales CSS, kein Werkzeug. Ergänzt `SKILL.md` und die Plattform-Referenz. Gilt auch, wenn keine Technologie genannt ist.

## Voraussetzungen
Keine.

## Anlegen
- **Neu:** `index.html` im Zielordner. CSS und JavaScript stehen in der Datei. Große Bilder und 3D-Modelle liegen daneben, mit relativen Pfaden.
- **Bestand:** neue Datei neben den vorhandenen, Name in deren Schreibweise. Vorhandene Stylesheets, Kopf- und Fußzeile übernehmen. Eigenes CSS kommt in die neue Datei, nicht ins gemeinsame Stylesheet.

## Farben und Schrift
- **Neu:** alle Werte in `:root`, dunkles Theme über `prefers-color-scheme` (H1). Schriften von Google Fonts, nicht blockierend geladen.
- **Bestand:** die Variablen des Projekts verwenden. Hat es keine, die gefundenen Werte einmal in `:root` der neuen Datei benennen.

## Bewegung
Der versteckte Startzustand gilt nur unter einer Klasse, die ein Skript im `<head>` setzt (`document.documentElement.classList.add('js')`). Ohne JavaScript ist so alles sichtbar (H6).

## Prüfen
Über `file://`, siehe [`pruefen.md`](pruefen.md).

## Übergabe
Pfad der Datei; öffnen per Doppelklick.

## Bekannte Fallen
- Über `file://` lädt der Browser keine lokalen Dateien per `fetch` und keine lokalen Module (`<script type="module" src="./x.js">`). Module in die Datei schreiben, Daten einbetten.
- Lokale Bilder als WebGL-Textur und lokale `.glb`-Modelle scheitern über `file://` ebenfalls: als Data-URI einbetten.
- **Newsletter:** E-Mail-Programme führen kein JavaScript aus und können vieles aus modernem CSS nicht. Aufbau mit Tabellen, wichtige Stile direkt am Element, Bilder mit Alternativtext und fester Breite. Einflug-Effekte (G-002) entfallen dort.
