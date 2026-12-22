# Technologie: Next.js

Ergänzt `SKILL.md` und die Plattform-Referenz.

## Voraussetzungen
`node -v` und `npm -v` müssen antworten, und die Node-Version muss zu `npm view next engines.node` passen. Fehlt etwas: nichts anlegen, sagen was fehlt, HTML anbieten.

## Zuerst lesen
Next.js ändert sich schnell. Vor dem Bauen im Projekt nachsehen, statt aus dem Gedächtnis zu schreiben: Liegt `node_modules/next/dist/docs/` vor, dort die Seiten zu Layouts, Schriften, Bildern und Server-/Client-Komponenten lesen. Sonst die offizielle Doku zur Version aus `package.json`. Hinweise auf Upgrades nur melden, nie ungefragt ausführen.

## Anlegen (neu)
Optionen vorher mit `npx create-next-app@latest --help` prüfen, sie ändern sich. Alle Optionen ausdrücklich angeben, sonst gelten gespeicherte Vorlieben des Rechners.

1. In einem temporären Ordner erzeugen, damit bei einem Abbruch im Zielordner nichts Halbes liegt:
   ```bash
   T=$(mktemp -d); (cd "$T" && npx --yes create-next-app@latest seite --ts --tailwind --app --src-dir --eslint \
     --use-npm --disable-git --skip-install --no-agent-feedback --import-alias "@/*" --yes)
   ```
2. Ohne Überschreiben in den Zielordner kopieren: `rsync -a --ignore-existing "$T/seite/" "<ZIEL>/"`. War schon eine `.gitignore` da, müssen `node_modules` und `.next` darin stehen.
3. In `package.json` den Namen setzen: Ordnername in Kleinbuchstaben, nur `a-z`, `0-9` und `-`. Danach `npm install`.
4. Beispielinhalte entfernen: Inhalt von `page.tsx`, `public/*`, Favicon ersetzen, `README.md` des Werkzeugs durch eine kurze eigene ersetzen (nur, wenn sie von ihm stammt).
5. `layout.tsx`: `lang="de"`, `metadata` mit echtem Titel und echter Beschreibung.

## Aufbau
```
src/app/globals.css      Theme: einzige Stelle für Farben und Schriften
src/app/layout.tsx       Schriften, Kopf, Fuß
src/app/<seite>/page.tsx eine Seite, als Server-Komponente
src/abschnitte/          je Abschnitt eine Datei
src/bausteine/           mehrfach verwendete Teile
src/daten.ts             Inhalte und Beispieldaten, als solche benannt (H7)
```
`"use client"` nur an den kleinsten Teilen, die Bedienung oder Bewegung brauchen, nie an der ganzen Seite.

## Farben und Schrift (neu)
Theme wie in [`tech-react.md`](tech-react.md), Abschnitt "Farben und Schrift", in `globals.css`. Schriften über `next/font` als Variable (`variable: "--font-text"`) und im Theme `--font-sans: var(--font-text), sans-serif`. Es gelten dieselben Verbote.

## Bewegung
Der Inhalt kommt fertig vom Server und muss ohne JavaScript sichtbar sein (H6). Den versteckten Startzustand setzt deshalb erst ein kleines Skript, mit Sicherung, falls das restliche JavaScript nicht lädt:
```tsx
<html lang="de" suppressHydrationWarning>
  <head><script dangerouslySetInnerHTML={{ __html:
    "var d=document.documentElement;d.dataset.js='1';setTimeout(function(){if(!window.__bereit)delete d.dataset.js},4000)" }} /></head>
```
Der Einflug-Baustein (`"use client"`) setzt `window.__bereit = true` und `data-da` am Element. CSS: versteckt nur bei `[data-js] .einflug:not([data-da])` innerhalb von `@media (prefers-reduced-motion: no-preference)`.

## Bestand
- Vorhandenen Router weiterführen (`app/` oder `pages/`), ebenso Ordner, Sprache und Styling. Nie beide Router mischen.
- Vorhandenes `layout.tsx` nutzen. Das Skript für den Startzustand ist eine Änderung an einer gemeinsamen Datei: vorher zustimmen lassen. Bei Ablehnung hängt das Skript an der eigenen Hülle der Seite: `<main id="…" suppressHydrationWarning>` mit dem Skript als erstem Kind, das `data-js` an dieser Hülle setzt, nicht an `<html>`. Der Skript-Baustein ist eine Client-Komponente, gibt auf dem Server `type="text/javascript"` und im Browser `text/plain` aus und setzt `data-js` zusätzlich in `useLayoutEffect`, weil das Skript bei Navigation im Browser nicht läuft.
- Kein Tailwind einführen, wo keines ist.
- `next dev` und `next build` können `AGENTS.md`, `next-env.d.ts` oder `tsconfig.json` ergänzen. Solche Änderungen in der Übergabe nennen.

## Prüfen
Produktions-Build und Server, siehe [`pruefen.md`](pruefen.md), Abschnitt "React und Next.js".

## Übergabe
Projektordner, `npm run dev` als Startbefehl, Adresse aus dessen Ausgabe (üblich: `http://localhost:3000`).

## Bekannte Fallen
- **Unterschied zwischen Server und Browser:** `Date.now()`, `Math.random()`, `window` und Zahlen- oder Datumsformate ohne feste Sprache und Zeitzone erzeugen Hydration-Fehler. Beispieldaten mit festem Startwert berechnen, Formate mit `de-DE` und fester Zeitzone.
- **Bilder:** `next/image` braucht Maße oder `fill` mit einem Rahmen fester Proportion, sonst springt das Layout.
- **3D:** Die Szene in einer Client-Komponente erst im Browser laden, das Standbild kommt vom Server.
- Ein eigenes `layout.tsx` für eine Route liegt innerhalb des Hauptlayouts und darf kein zweites `<html>` ausgeben.
