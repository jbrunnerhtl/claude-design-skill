---
name: design
description: "Eigener Design-Skill des Nutzers für Websites, Mobile-App-Screens, Dashboards, Formulare und 3D-/WebGL-Seiten. Verwenden, sobald eine neue UI gebaut, gestaltet oder umgestaltet wird, oder wenn der Nutzer 'design' nennt. Enthält die gelernten Geschmacksregeln des Nutzers; vor jedem UI-Build lesen."
argument-hint: "<auftrag>"
---

# Design

Dieser Skill wächst durch Feedback. Jede Regel unter **Gelernte Regeln** ist eine Entscheidung des Nutzers und hat Vorrang vor deinem eigenen Geschmack. Wo keine Regel greift, triffst du eine klare, eigenständige Entscheidung. Nimm nie den Durchschnitt, nie das, was jede generierte Seite macht.

Neue Regeln kommen ausschließlich über `/design-learn` hinein (siehe `~/.claude/commands/design-learn.md`).

## Ablauf

1. **Plattform bestimmen:** `web`, `mobile`, `3d` oder mehrere davon. Lies danach die passenden Dateien:
   - Website, Landingpage, Dashboard, Formular: [`references/web.md`](references/web.md)
   - App-Screen (iOS, Android, Mobile-Web): [`references/mobile.md`](references/mobile.md)
   - WebGL, Three.js, 3D-Szene, 3D-Objekt: [`references/3d.md`](references/3d.md)
   **Technologie bestimmen:** `html`, `react` oder `next`. Kommt der Auftrag von `/design-new`, stehen Technologie, Modus (`neu` oder `bestand`) und Zielpfad schon fest. Sonst gilt: Technologie des vorhandenen Projekts, wenn darin gebaut wird, andernfalls HTML; nicht nachfragen. Lies dazu genau eine Datei: [`tech-html.md`](references/tech-html.md), [`tech-react.md`](references/tech-react.md) oder [`tech-next.md`](references/tech-next.md). Im Modus `bestand` gilt zusätzlich [Bestehende Projekte](#bestehende-projekte).
2. **Regeln lesen:** alle gelernten Regeln hier und in den gelesenen Referenzen. Sie sind verbindlich.
3. **Planen mit den Spezialisten:** Starte in **einer** Nachricht sechs Agents parallel im Modus PLANEN (siehe [Spezialisten](#spezialisten)). Jeder bekommt: Auftrag, Plattform, die zu lesenden Referenzen, die Technologie, den Modus und den Zielpfad; im Modus `bestand` auch die Projektwerte.
4. **Richtung festlegen:** Führe die sechs Vorschläge zusammen. Handwerk und gelernte Regeln gehen immer vor; bei Widersprüchen zwischen Spezialisten entscheidest du, im Sinne der Leitidee. Halte die Richtung in höchstens 5 Zeilen fest: Stimmung, Schriftpaar, Farbwelt, Bewegung (Einflug-Stil mit Begründung, siehe G-002), eine Leitidee. Kommt als Kommentar an den Anfang der Datei (bei React und Next.js: der Seitendatei).
5. **Bauen:** nur du. Die Spezialisten schreiben nie in die Datei.
6. **Prüfen mit den Spezialisten:** Starte die sechs Agents erneut parallel, diesmal im Modus PRÜFEN mit dem Dateipfad, bei React und Next.js mit Projektordner und Adresse des laufenden Servers (siehe `pruefen.md`). Sammle die Befunde, fasse doppelte zusammen und behebe alle kritischen und mittleren. Kleine behebst du oder lehnst sie mit Grund ab. Gab es kritische Befunde, lass die betroffenen Spezialisten noch einmal prüfen (höchstens eine zweite Runde). Geh zusätzlich selbst jede Handwerk-Regel (H) und jede gelernte Regel durch.
7. **Übergeben:** Pfad nennen (bei React und Next.js auch Startbefehl und Adresse), die Richtung in zwei Sätzen, 2 bis 3 Entscheidungen, die bewusst gewagt sind und zu denen Feedback besonders hilft, und kurz, was die Spezialisten gefunden haben und was behoben wurde.

Bei kleinen Änderungen (z. B. nach `/design-learn`) entfällt das Planen. Geprüft wird nur von den Spezialisten, deren Bereich die Änderung berührt.

## Spezialisten

Sechs Agents, definiert in `~/.claude/agents/`. Jeder ist nur für seinen Bereich zuständig, liest diesen Skill selbst und ändert keine Dateien.

| Agent | Bereich |
|---|---|
| `design-layout` | Raster, Abstände, Hierarchie, Komposition |
| `design-color` | Farbwelt, Akzente, Kontraste, Dark Mode |
| `design-typography` | Schriftart, Schriftgröße, Zeilenhöhe und -länge |
| `design-motion` | Einflug-Effekte, Übergänge, Scroll- und 3D-Bewegung |
| `design-usability` | Bedienbarkeit, Barrierefreiheit, Formulare, Ehrlichkeit |
| `design-responsive` | 360 bis 1920 px, Touch, Safe Areas, Überlauf |

Aufruf mit dem Agent-Tool und `subagent_type` gleich dem Agent-Namen; im Prompt Modus (PLANEN oder PRÜFEN), Auftrag, Plattform, Referenzen, Technologie und Pfad nennen. Im Modus `bestand` kommen dazu: die gefundenen Projektwerte (Farben, Schriften, Komponenten mit Dateipfad) und der Satz "Bestehendes Projekt: Es gilt die Tabelle in SKILL.md, Abschnitt Bestehende Projekte. Prüfe Farbwelt und Schriftart auf Übereinstimmung mit dem Projekt, nicht gegen G-010." Gemeinsame Prüfwerkzeuge (Screenshots, schmale Breiten, Kontrast): [`references/pruefen.md`](references/pruefen.md).

Sind die Agent-Typen in der laufenden Sitzung nicht verfügbar (sie werden erst beim Start einer Sitzung geladen), starte stattdessen `general-purpose`-Agents mit dem Auftrag: "Lies `~/.claude/agents/design-<bereich>.md` und handle genau danach." und den übrigen Angaben.

## Bestehende Projekte

Gilt nur im Modus `bestand`, also wenn eine Seite in ein vorhandenes Projekt eingebaut oder dort geändert wird. **Farbwelt, Schriftart und vorhandene Komponenten kommen vom Projekt, alles andere aus den Regeln.**

| Regel | im bestehenden Projekt |
|---|---|
| H1 bis H11 | gelten; die zentrale Stelle für Farben und Schriften ist die des Projekts |
| H3 Overflow | auf der Hülle der neuen Seite statt auf `html` und `body`, solange die gemeinsamen Dateien unverändert bleiben |
| Bereich nur Layout, Animation, Usability, Responsive | gelten ganz |
| G-006 Kein KI-Look | gilt für Aufbau, Texte und Bilder, nicht für die Farbwelt |
| G-008 Feinarbeit an der Oberfläche | gilt ganz |
| G-009 Heutiges Thema | gilt nur, soweit das Projekt kein Thema vorgibt |
| G-010 Neutraler Grund, zeitgemäße Schrift | tritt zurück |
| W-004, W-005, W-007, D-003, D-005, D-006 | gelten; Farbtöne und Schriftart kommen vom Projekt |
| spätere Regeln mit Bereich Farbe oder Text | Farbwelt und Schriftart vom Projekt, der Rest aus der Regel |

- **Komponenten:** Gibt es im Projekt schon einen Button, eine Karte oder ein Eingabefeld, wird diese Komponente verwendet, keine zweite gebaut. Fehlt ihr etwas (z. B. ein Fokus-Stil), ist das eine Änderung an einer gemeinsamen Datei.
- **Zu wenig Kontrast (H9):** zuerst einen anderen vorhandenen Farbton des Projekts nehmen und die Abweichung in der Übergabe nennen. Gibt es keinen, den Nutzer fragen, bevor eine neue Farbe entsteht.
- **Gemeinsame Dateien** (alles, was auch andere Seiten benutzen) und **Pakete** nur nach Zustimmung ändern oder installieren. Keine Commits.

## Handwerk (immer, nicht verhandelbar)

Das ist Technik, kein Geschmack. Sie gilt auch dann, wenn eine gelernte Regel nichts dazu sagt.

- **H1 Tokens:** Jede Farbe und jede Schrift läuft über eine Variable in `:root` (bzw. im Theme-Block). Außerhalb davon keine Farbwerte und kein `font-family`.
- **H2 Bewegung:** Nie `transition: all`. Nie `width`, `height`, `top` oder `left` animieren; nur `transform` und `opacity`. Einzige Ausnahmen: `stroke-dashoffset` an SVG-Pfaden, damit sich Linien zeichnen können (siehe W-002), und die Punkte eines SVG-Pfads, wenn eine Datenlinie von alten zu neuen Werten gleitet (W-010); beides löst kein Layout aus.
- **H3 Overflow:** `overflow-x: clip` auf `html` und `body`. Nie `100vw` für Breiten.
- **H4 Grids:** Spalten mit Bildern oder langem Text nutzen `minmax(0, 1fr)`. Große Überschriften haben `overflow-wrap: break-word; min-width: 0`.
- **H5 Fokus:** Jedes interaktive Element hat einen sichtbaren `:focus-visible`-Stil, der ohne Verzögerung erscheint.
- **H6 Reduzierte Bewegung:** Jede Animation hat einen Fallback für `prefers-reduced-motion: reduce`. Der Inhalt ist auch ohne JavaScript sichtbar. Ausnahme: Reine React-Projekte erzeugen ihn erst per JavaScript und zeigen ohne JavaScript stattdessen einen verständlichen Hinweis (`tech-react.md`); auch dort bleibt nichts versteckt, wenn eine Animation nicht startet. HTML und Next.js erfüllen die Regel ganz.
- **H7 Ehrlichkeit:** Keine erfundenen Kennzahlen, Testimonials, Kundenlogos oder Bewertungen. Fehlt Inhalt, wird er weggelassen oder sichtbar als Platzhalter markiert.
- **H8 Container:** Die Inhaltsbreite ist begrenzt und zentriert. Auf großen Bildschirmen wachsen die Ränder, nicht die Zeilenlänge.
- **H9 Kontrast:** Fließtext mindestens 4,5:1, große Schrift und UI-Elemente mindestens 3:1. Gilt in jedem Theme.
- **H10 Schmal:** Funktioniert ab 360 px Breite ohne horizontales Scrollen.
- **H11 Semantik:** Echte Elemente (`button`, `a`, `nav`, `main`, `details`, Überschriften in Reihenfolge). Keine klickbaren `div`s.

## Gelernte Regeln (allgemein)

Gelten auf allen Plattformen. Plattform-Regeln stehen in `references/`.

Format jeder Regel:

```
### G-001 Kurztitel
- **Bereich:** Layout | Farbe | Text | Animation | Usability | Responsive (einer oder mehrere)
- **Regel:** konkret und prüfbar (Wert, Grenze, Verbot oder Gebot)
- **Warum:** die Begründung des Nutzers, so nah wie möglich an seinen Worten
- **Quelle:** R01, 2026-11-24   (bei echten Projekten Projektname statt Runde: weinhandel, 2027-01-10)
```

### G-001 Alles gerade, nichts gedreht
- **Bereich:** Layout, Animation
- **Regel:** Kein 2D-Element ist schräg gestellt oder gedreht: kein `rotate()`, `skew()` oder schräges `transform` auf Karten, Bildern, Text, Abschnitten, Hintergrundgrafiken oder Icons, weder statisch noch als Animation. Zustandswechsel von Icons tauschen das Zeichen aus (z. B. `+` wird `–`), statt es zu drehen. 3D-Objekte in einer WebGL-Szene fallen nicht darunter; die regelt `references/3d.md`.
- **Warum:** "Es soll nichts gedreht sein, sondern alles gerade."
- **Quelle:** R01, 2026-11-24

### G-002 Einflug-Effekte, Stil passend zur Seite
- **Bereich:** Animation
- **Regel:** Jede Seite und jeder App-Screen hat Einflug-Effekte: der Hero bzw. der erste Bildschirm beim Laden, weitere Inhalte beim Hineinscrollen; in Apps zusätzlich beim Wechsel zwischen Screens (Screen gleitet seitlich, Inhalte dezent versetzt, siehe R03). Jedes Element fliegt nur einmal ein. Den Stil wählst du pro Seite passend zur Stimmung und hältst ihn in der Richtungsnotiz mit Begründung fest:
  - **dezent:** einblenden und 8 bis 16 px nach oben gleiten, 400 bis 600 ms, Geschwister nacheinander mit 60 bis 100 ms Versatz. Nur für Formulare und lange Lesetexte. Dashboards und Statistikseiten folgen W-010.
  - **deutlich:** größere Wege (40 bis 80 px, auch von der Seite), 600 bis 900 ms, stärker versetzt (100 bis 150 ms). Für Produkt-, Kampagnen-, Portfolio- und Showseiten, und dort **auch beim Scrollen**, nicht nur im Hero.
  - **nur Hero:** der Hero fliegt beim Laden ein, der Rest bleibt ruhig. Nur für Formulare.
  - Mischen ist erlaubt, wenn es der Seite dient. Auf Show-, Produkt- und Portfolioseiten ist "deutlicher Hero, dezenter Rest" **nicht** erlaubt: Was beim Scrollen hereinkommt, muss man bemerken.
  - **Beim Scrollen auf Showseiten** (prüfbar): Bilder erscheinen hinter einer Maske (Rahmen mit `overflow: clip`, Inhalt gleitet von `translateY(100%)` herein und schrumpft dabei von `scale(1.12 bis 1.2)` auf 1), 800 bis 1100 ms; große Abschnittsüberschriften steigen wie im Hero aus einer Maske auf; Textblöcke gleiten mindestens 40 px. Karten einer Reihe kommen nacheinander (100 bis 150 ms Versatz).

  Technisch: nur `transform` und `opacity` (H2, also Masken über einen Rahmen mit `overflow: clip`, nicht über animiertes `clip-path`), keine Drehung (G-001). Ohne JavaScript und bei `prefers-reduced-motion` ist alles sofort sichtbar (H6).
- **Warum:** "Es gibt keine Effekte (Einflug-Effekte)." Welcher Stil passt, "kommt drauf an, manchmal passt das eine besser." Und in R11: "kein guter Entrance-Effekt", gemeint war das Scrollen: Die Abschnitte unten erschienen zu unauffällig (14 px, 500 ms).
- **Quelle:** R01 (als W-001), R03 (App-Bewegung abgenommen), 2026-11-24; auf alle Plattformen erweitert in R07; Showseiten beim Scrollen deutlich: R11, 2026-11-27; Dashboards nicht mehr dezent: R15, 2026-12-22 ("mehr Effekte und Animationen")

### G-003 Gleichartige Karten sind gleich groß
- **Bereich:** Layout, Responsive
- **Regel:** Karten derselben Art in einem Raster oder einer Liste (Produkte, Artikel, Teaser, App-Kacheln) haben bei jeder Breite dieselbe Größe: gleiche Bildfläche, gleiche Gesamthöhe, und Titel, Preis und Aktion stehen in allen Karten auf denselben Linien. Unterschiedlich lange Texte dürfen keine Karte höher machen als die anderen:
  - Zeilen der Karten über ein Subgrid am Raster ausrichten (Abstand zwischen Kartenreihen als eigene leere Zeile, nicht als `row-gap`, sonst wirkt er auch innerhalb der Karten)
  - Textbereiche mit wechselnder Länge bekommen festen Platz (z. B. `min-height` für zwei Zeilen); bricht ein Teil nur bei manchen Karten um, wird er für alle gleich gesetzt (z. B. am Handy immer untereinander)
  - Prüfen: alle sichtbaren Karten haben bei 360, 768, 1280 und 1920 px dieselbe Höhe (±1 px), die Aktionen dieselbe Position innerhalb der Karte.
- **Warum:** "Größe der Karten ist nicht immer gleich bei Pflanzen."
- **Quelle:** R08, 2026-11-25

### G-004 Was wie ein Bedienelement aussieht, funktioniert ganz
- **Bereich:** Usability
- **Regel:** Jedes sichtbare Bedienelement tut, was seine Beschriftung verspricht, auch auf Testseiten. Ein Warenkorb öffnet eine Ansicht mit allen Artikeln, Menge ändern, Entfernen und Summe; ein Konto-Button öffnet etwas, ein Link führt irgendwohin. Verboten sind Attrappen, die nur einen Hinweis zeigen ("geht hier nicht"). Aktionen sind wiederholbar und umkehrbar: was man hinzufügen kann, kann man ein weiteres Mal hinzufügen, in der Menge ändern und wieder entfernen, direkt an der Stelle, an der man es hinzugefügt hat (z. B. Button wird zu `– 1 +`). Nur der letzte Schritt nach außen (Bezahlen, Absenden an einen echten Dienst) darf fehlen; dann wird er weggelassen und sichtbar erklärt (H7), nicht als toter Button gezeigt. Prüfen: jeden Button einmal klicken, nichts darf ins Leere laufen.
- **Warum:** "Warenkorb geht nicht": Er öffnet nichts, Hinzufügen fühlt sich tot an, und es geht nur einmal.
- **Quelle:** R08, 2026-11-25

### G-005 Aktionen zeigen sichtbar ihre Wirkung
- **Bereich:** Animation, Usability
- **Regel:** Eine Aktion, die etwas an einen anderen Ort bringt oder einen Zähler ändert (in den Warenkorb, merken, in eine Liste), zeigt den Weg dorthin: Das Objekt oder ein Abbild davon bewegt sich in 500 bis 700 ms vom Auslöser zum Ziel (nur `transform` und `opacity`, ohne Drehung, G-001), das Ziel reagiert bei Ankunft (z. B. Zähler pulst kurz), und der Auslöser zeigt danach den neuen Zustand dauerhaft (z. B. Menge statt "Hinzufügen"). Ist das Ziel nicht sichtbar oder gilt reduzierte Bewegung, bleibt nur die Zustandsänderung und eine Ansage für Screenreader.
- **Warum:** "Hinzufügen fühlt sich tot an."
- **Quelle:** R08, 2026-11-25

### G-006 Kein KI-Look
- **Bereich:** Layout, Text, Farbe
- **Regel:** Die Seite darf nicht wie eine generierte Vorlage aussehen oder klingen. Verboten bzw. geboten (prüfbar):
  - **Layout-Schema:** keine Kicker-/Eyebrow-Zeile (kleine Versalien- oder Mono-Zeile) über Überschriften; keine Deko-Nummerierung von Abschnitten ("01 / Arbeiten", "Schritt 1"); keine 3er-Raster aus Icon + Titel + Satz für Leistungen; kein "So arbeiten wir"-Prozess in 4 Schritten. Versalien und Mono nur für echte Daten (Maße, Codes, Uhrzeiten), nie als Deko.
  - **Texte:** keine Slogan-Muster wie "X, die/das Y" ("Gestaltung, die sich bewegt"), keine Dreierlisten-Rhetorik ("Marken, Produkte und Interfaces"), keine abstrakten Versprechen ("Oberflächen, die sich selbst erklären"). Jede Überschrift nennt etwas Konkretes (Name, Gegenstand, Ort, Tätigkeit); Sätze sind kurz und sachlich, wie ein Mensch sie sagt.
  - **Bilder:** Bilder, die eine Arbeit, ein Produkt oder einen Ort zeigen, sind konkret und ausgearbeitet: Material, Licht, Schatten, echter Inhalt (lesbarer Text auf Schildern und Screens statt Platzhalterbalken). Flache Grafik aus Grundformen auf einer Farbfläche gibt es nur als Icon, nie als Hauptbild. Fehlt Bildmaterial, entscheidet der Inhalt: Bei digitalen Produkten ist das Bild die echte Oberfläche oder ein echtes Diagramm mit lesbaren Daten. Ein 3D-Rendering gibt es nur, wenn das Produkt selbst ein Gegenstand ist, und nur auf Produktfoto-Niveau (D-005), ohne sichtbares Rauschen. Verboten sind Alltagsgegenstände als glatte, bunte Spielzeugmodelle vor einfarbiger Kulisse.
- **Warum:** "Schaut nach KI aus." Auf Nachfrage: die 3D-Skulptur, das Layout-Schema, die Texte und die Projektbilder, alle vier. In R14 zu den gerenderten Fundstücken: Sie wirken "künstlich, körnig oder wie Spielzeug".
- **Quelle:** R11, 2026-11-27; R14, 2026-12-22

### G-007 Keine Werkzeug-Ansicht als Deko
- **Bereich:** Layout, Animation
- **Regel:** Hilfsmittel aus Design- und Entwicklerwerkzeugen erscheinen weder auf der fertigen Seite noch in ihren Animationen: keine eingeblendeten Spaltenraster, Maßrahmen, Maßzahlen (z. B. "1152 × 178"), Bounding-Boxen, gezeichnete Fokusringe als Effekt, Pixel-Lineale oder Messwert-Etiketten. Was sich zeichnet oder aufbaut, ist Teil des Endergebnisses (echte Kante, Fläche, Linie, echter Text) und bleibt so stehen. Ausnahme: Die Seite ist selbst ein Werkzeug, dessen Bedienung diese Hilfen braucht (dann nur dort, wo bedient wird). Keine Werkzeug-Ansicht sind Beschriftungen mit Hinweislinie in einer Explosionsansicht (D-006): Sie sind Inhalt, erscheinen und gehen mit ihrem Teil. Prüfen: Endzustand und Zwischenbilder des Aufbaus enthalten kein Element, das nach dem Aufbau wieder verschwindet, außer Cursorn.
- **Warum:** Der Aufbau sah aus wie eine Entwickler-Ansicht (Rasterlinien, Maßrahmen, Fokusring), nicht wie Gestaltung.
- **Quelle:** R12, 2026-12-07; Ausnahme Explosionsbeschriftung R13, 2026-12-08

### G-008 Feinarbeit an der Oberfläche
- **Bereich:** Text, Layout, Usability
- **Regel:** Die Oberfläche ist bis ins Kleine ausgearbeitet (prüfbar):
  - **Satz:** echte typografische Zeichen („…“, ’, –, ×, …); zwischen Zahl und Einheit ein schmales geschütztes Leerzeichen (`&#8239;`, z. B. 35&#8239;mm, 1.290&#8239;€); Bereiche mit Halbgeviertstrich ohne Leerzeichen (f/1,4–f/16 oder 0,3–∞&#8239;m); Zahlen in Daten, Tabellen und Zählern mit `font-variant-numeric: tabular-nums`; Überschriften mit `text-wrap: balance`, Fließtext mit `text-wrap: pretty` und `hyphens: auto` bei gesetztem `lang`.
  - **Zustände:** Jedes Bedienelement hat Ruhe, Hover (nur bei `hover: hover`), Gedrückt (`:active`, z. B. `scale(.97)`), Fokus und, wo möglich, Deaktiviert; Hover und Gedrückt sind sichtbar verschieden.
  - **Daten:** Jeder Wert trägt seine Einheit; Zahlen in Spalten stehen bündig; Bilder und Renderings haben eine Bildunterschrift, die sagt, was zu sehen ist.
  - Prüfen: Quelltext nach `[0-9] (mm|m|€|g|%)` mit normalem Leerzeichen durchsuchen (Treffer = Fehler), nach geraden Anführungszeichen im Text, nach `-` zwischen Zahlen; jedes Bedienelement einmal hovern, drücken, fokussieren.
- **Warum:** "Noch mehr ins Detail beim Designen." Auf Nachfrage: auch die Seitengestaltung und der Inhalt, nicht nur das 3D-Modell.
- **Quelle:** R13, 2026-12-08

### G-009 Heutiges Thema statt niedlicher Kulisse
- **Bereich:** Layout, Text
- **Regel:** Sucht Claude das Thema selbst aus, ist es ein heutiges Produkt oder ein heutiger Dienst, den man wirklich benutzen würde (Software, Technik, Handel, Medien, Mobilität). Keine nostalgische oder gemütliche Kulisse als Leitidee (Amt, Regal, Karteikarte, Fundbüro) und keine Metapher, die das Layout bestimmt. Die Leitidee nennt, was der Nutzer der Seite schneller sieht oder tun kann. Gibt der Nutzer ein Thema vor, gilt seins.
- **Warum:** Zum Fundbüro mit Regal: Die Idee "reizt nicht", gewünscht ist "ein anderes, moderneres Thema".
- **Quelle:** R14, 2026-12-22

### G-010 Neutraler Grund, zeitgemäße Schrift
- **Bereich:** Farbe, Text
- **Regel:** Große Flächen (Seitengrund, Karten, Abschnitte) sind neutral: weiß, grau oder fast schwarz, im hellen Theme OKLCH-Chroma höchstens 0,012, im dunklen höchstens 0,02. Keine Seite, die überwiegend in einem Pastellton steht; kein Braun oder Kastanie als Akzent auf Blau. Farbe ist kräftig und sitzt gezielt auf Daten, Aktionen oder einer einzelnen, bewusst gesetzten Fläche. Überschriften nicht in einer Slab-Serife, Text nicht in Verdana, Georgia oder Times als gewolltem Look (nur als technische Ersatzschrift, z. B. in Mails). Ausnahme: Das Thema des Nutzers verlangt ausdrücklich eine andere Farbwelt oder Schrift.
- **Warum:** "Das viele Hellblau mit Braun, dazu Bitter und Verdana, wirkt altbacken oder langweilig."
- **Quelle:** R14, 2026-12-22

### G-011 Erst zeigen, wenn geprüft
- **Bereich:** Usability
- **Regel:** Eine Seite wird erst übergeben oder geöffnet, wenn der Ablauf ganz durch ist: endgültige Bilder eingesetzt, sechs Spezialisten im Modus PRÜFEN, kritische und mittlere Befunde behoben. Fragt der Nutzer vorher danach, sagt Claude, was noch fehlt, und zeigt die Seite nur auf ausdrücklichen Wunsch als Entwurf. Prüfen: Keine Datei auf der Seite ist eine Probefassung.
- **Warum:** Die Seite wurde mit körnigen Probebildern und ohne Prüfung gezeigt.
- **Quelle:** R14, 2026-12-22

## Ersetzte Regeln

`G-002 (Teil Dashboards) -> ersetzt durch W-010 (R15)`: "dezent" bzw. "nur Hero" war dem Nutzer auf der Statistikseite zu wenig.

Wenn eine Regel durch neueres Feedback ersetzt wird, steht hier nur eine Zeile: `G-00X -> ersetzt durch G-00Y (R0n): Grund`.

`W-001 -> ersetzt durch G-002 (R07)`: gilt jetzt für Web und Apps; der Nutzer hat die App-Bewegung aus R03 abgenommen und die Entscheidung freigegeben ("Entscheide du").
