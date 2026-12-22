# Technologie: React

React mit Vite. Ergänzt `SKILL.md` und die Plattform-Referenz.

## Voraussetzungen
`node -v` und `npm -v` müssen antworten, und die Node-Version muss zu `npm view vite engines.node` passen. Fehlt etwas: nichts anlegen, sagen was fehlt, HTML anbieten.

## Anlegen (neu)
Optionen vorher mit `npm create vite@latest -- --help` prüfen, sie ändern sich. Nie `--overwrite` verwenden: Es löscht vorhandene Dateien.

1. In einem temporären Ordner erzeugen, damit bei einem Abbruch im Zielordner nichts Halbes liegt:
   ```bash
   T=$(mktemp -d); (cd "$T" && npm create vite@latest seite -- --template react-ts --no-interactive --no-immediate)
   ```
2. Ohne Überschreiben in den Zielordner kopieren: `rsync -a --ignore-existing "$T/seite/" "<ZIEL>/"`. War schon eine `.gitignore` da, müssen `node_modules` und `dist` darin stehen.
3. In `package.json` den Namen setzen: Ordnername in Kleinbuchstaben, nur `a-z`, `0-9` und `-`.
4. `npm install`, dann Tailwind nach der offiziellen Anleitung der aktuellen Version. Für Version 4: `npm install tailwindcss @tailwindcss/vite`, in `vite.config.ts` das Plugin `tailwindcss()` ergänzen.
5. Beispielinhalte entfernen: `src/App.css`, `src/assets/*`, `public/*`, Text in `App.tsx`, `README.md` des Werkzeugs durch eine kurze eigene ersetzen (nur, wenn sie von ihm stammt).
6. `index.html`: `lang="de"`, echter `<title>`, Beschreibung, eigenes Favicon (sonst meldet die Konsole 404), und im `<body>`:
   ```html
   <noscript>Diese Seite braucht JavaScript. Bitte schalte es im Browser ein und lade die Seite neu.</noscript>
   ```

## Aufbau
```
src/index.css        Theme: einzige Stelle für Farben und Schriften
src/main.tsx         Start
src/App.tsx          Seite, setzt Abschnitte zusammen
src/abschnitte/      je Abschnitt eine Datei
src/bausteine/       mehrfach verwendete Teile (Button, Karte, Einflug)
src/daten.ts         Inhalte und Beispieldaten, als solche benannt (H7)
```
Keine Datei über etwa 250 Zeilen. TypeScript ohne `any`.

## Farben und Schrift (neu, Tailwind 4)
```css
@import "tailwindcss";
:root { color-scheme: light dark; --bg: …; --ink: …; --accent: …; }
@media (prefers-color-scheme: dark) { :root { --bg: …; } }
@theme inline {
  --color-*: initial;              /* schaltet die Standardfarben von Tailwind ab */
  --color-bg: var(--bg); --color-ink: var(--ink); --color-accent: var(--accent);
  --font-*: initial; --font-sans: "…", sans-serif;
}
```
- Farben nur als `bg-bg`, `text-ink` usw. Verboten: Einzelwerte (`bg-[#0062D1]`), Standardfarben (`bg-blue-500`), `transition-all`, Farbwerte in `.tsx`.
- Schriften als Paket einbinden (`@fontsource-variable/…`), in `main.tsx` importieren.

## Bewegung
- Einflug als kleiner Baustein mit IntersectionObserver, der ein `data-da` am Element setzt. Versteckt wird nur unter `@media (prefers-reduced-motion: no-preference)`.
- Zeichnende Linien, zählende Zahlen und Filterflug (W-002, W-010, G-005) sind eigenes CSS oder JavaScript, nicht Tailwind-Klassen.
- Eine Bewegungs-Bibliothek nur, wenn sie wirklich gebraucht wird, im Bestand nur nach Zustimmung.

## Bestand
- Vorhandene Ordner, Schreibweise, Sprache (JavaScript oder TypeScript) und Styling fortführen. Kein Tailwind einführen, wo keines ist. Bei Tailwind die Version lesen und deren Theme-Stelle nutzen (Version 3: `tailwind.config.*`, Version 4: `@theme` im CSS).
- Router suchen (`react-router`, `@tanstack/router` u. a.) und die Route dort eintragen. Gibt es keinen, nachfragen, wie die Seite erreichbar sein soll.
- Eigenes CSS auf die Seite begrenzen (CSS-Module oder eigener Klassenpräfix).

## Prüfen
Produktions-Build und Server, siehe [`pruefen.md`](pruefen.md), Abschnitt "React und Next.js".

## Übergabe
Projektordner, `npm run dev` als Startbefehl, Adresse aus dessen Ausgabe (üblich: `http://localhost:5173`).

## Bekannte Fallen
- **StrictMode** startet Effekte in der Entwicklung doppelt: Observer, Zeitgeber und `requestAnimationFrame` im Aufräumen beenden, sonst zählen Zahlen zweimal.
- **Klassen und React:** Eine per JavaScript gesetzte Klasse verschwindet, sobald React `className` ändert. Zustände der Bewegung deshalb als `data-`-Attribut setzen.
- **Zahlen hochzählen** nicht über React-Zustand in jedem Bild, sondern direkt am Element; der Endwert steht im Zustand und in einem `sr-only`-Text.
- Dateien aus `public/` mit `import.meta.env.BASE_URL` ansprechen, sonst brechen sie in Unterordnern.
