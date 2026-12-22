# claude-design-skill

Ein Design-Skill für [Claude Code](https://code.claude.com), der aus Feedback lernt. Er baut Websites, Dashboards, Formulare, App-Screens und 3D-Seiten nach festen, prüfbaren Regeln und lässt jede Seite von sechs Spezialisten planen und prüfen, bevor du sie siehst.

Skill, Befehle und Ausgaben sind auf Deutsch.

## Demo

Fünf Probeseiten, gebaut nach den Regeln und Anleitungen dieses Skills. Firmen, Preise und Zahlen sind erfunden.

### Werkstatt (HTML)

Das Rad zeichnet sich beim Laden. Ein Klick auf einen Preis zeigt das passende Teil.

![E-Bike-Werkstatt: Das Fahrrad zeichnet sich, danach wechselt die Detailzeichnung mit der gewählten Reparatur](demo/werkstatt.webp)

### Dashboard (React)

Filter fliegen in die Leiste, Linie, Säulen und Zahlen gleiten zum neuen Stand.

![Lagerbestand: Warengruppen und Zeitraum werden gewählt, das Diagramm passt sich an](demo/dashboard.webp)

### Artikel (Next.js)

Beim Lesen hebt die Zeichnung das Bauteil hervor, um das es gerade geht.

![Artikel über Wärmepumpen: Beim Scrollen wird jeweils ein Bauteil im Kreislauf hervorgehoben](demo/artikel.webp)

### Formular in einem bestehenden React-Projekt

Farben, Schrift und Button kommen vom Projekt. Die Torte zeichnet sich passend zum Geschmack.

![Tortenanfrage: Mit jedem gewählten Geschmack zeichnet sich der Tortenschnitt neu](demo/formular.webp)

### Auswertung in einem bestehenden Next.js-Projekt

Auch hier bleibt das Aussehen des Projekts erhalten.

![Auslastung einer Kletterhalle: Die Übersicht baut sich auf, danach werden einzelne Tage hervorgehoben](demo/auslastung.webp)

## Was drin ist

| Teil | Aufgabe |
|---|---|
| Skill `design` | Ablauf, Handwerksregeln und alle gelernten Regeln |
| `/design-new` | neue Seite: Art und Technologie wählen, dann bauen |
| `/design-learn` | macht aus deinem Feedback dauerhafte Regeln |
| sechs Agents `design-*` | Layout, Farbe, Text, Bewegung, Bedienung, Bildschirmbreiten |

## Voraussetzungen

- **Claude Code**, installiert und angemeldet
- **Git**, um das Repo zu laden
- **Node.js und npm** für Seiten mit React oder Next.js; reine HTML-Seiten brauchen es nicht
- **Google Chrome** für die Screenshots bei der Prüfung

Entwickelt und benutzt wird der Skill auf **macOS**. Die Prüfbefehle in `references/pruefen.md` verwenden den Chrome-Pfad von macOS. Auf Linux und Windows ist er nicht getestet, dort müssen diese Befehle angepasst werden.

## Installation

```bash
git clone https://github.com/jbrunnerhtl/claude-design-skill.git
cd claude-design-skill
./install.sh
```

Danach Claude Code neu starten.

Das Skript kopiert alles nach `~/.claude`, oder nach `$CLAUDE_CONFIG_DIR`, falls gesetzt. Gibt es dort schon eine Fassung, sichert es sie vorher in `~/.claude/design-skill-sicherung/`.

### Von Hand

Auf einem Rechner ohne vorhandene Fassung geht es auch so (überschreibt gleichnamige Dateien ohne Sicherung):

```bash
mkdir -p ~/.claude/skills ~/.claude/agents ~/.claude/commands
cp -R skills/design ~/.claude/skills/
cp agents/design-*.md ~/.claude/agents/
cp commands/design-*.md ~/.claude/commands/
```

### Prüfen, ob es geklappt hat

Tippe in Claude Code `/design`. In der Liste stehen dann `design`, `design-new` und `design-learn`.

## Benutzung

### Neue Seite bauen

```text
/design-new
```

Ohne Angaben fragt der Befehl nach Art, Technologie und Thema. Du kannst sie auch gleich mitgeben, die Reihenfolge ist egal:

```text
/design-new statistik react "Fahrradversand"
/design-new landingpage html "E-Bike-Werkstatt"
/design-new nextjs Dashboard "Lagerbestand"
```

- **Seitenarten:** Landingpage, Statistik/Dashboard, Shop, Formular/Login, Portfolio, Artikel, Admin-Tabelle, App-Screen, 3D-Seite, Newsletter oder eine eigene Beschreibung
- **Technologien:** HTML, React (Vite) oder Next.js. Neue React- und Next.js-Projekte nutzen Tailwind, ein Newsletter ist immer HTML.

**In einem bestehenden Projekt** startest du Claude Code im Projektordner und rufst denselben Befehl auf. Farben, Schrift und Komponenten kommen dann vom Projekt, alles andere aus den Regeln. Bevor vorhandene Dateien geändert oder Pakete installiert werden, soll der Befehl dich fragen.

### Ohne Befehl

```text
/design Baue eine Preisseite mit Vergleichstabelle
```

Ohne weitere Angabe entsteht eine HTML-Seite, in einem vorhandenen Projekt eine Seite in dessen Technologie.

### Feedback geben

```text
/design-learn Die Überschriften sind zu groß
```

Daraus wird eine Regel, die ab dann für passende Seiten gilt, und die zuletzt bearbeitete Seite wird angepasst. Ist das Feedback unklar, fragt der Befehl nach. Eine andere Seite wählst du mit ihrem Pfad:

```text
/design-learn ~/projekte/shop/index.html Die Karten sind ungleich groß
```

## So läuft ein Bau ab

1. Sechs Spezialisten planen parallel.
2. Claude legt eine Richtung fest und baut die Seite.
3. Dieselben Spezialisten prüfen das Ergebnis.
4. Kritische und mittlere Befunde werden behoben. Gab es kritische, folgt eine zweite Prüfung.
5. Du bekommst die Seite mit Startbefehl und einer Liste, was nicht geprüft wurde.

Durch die Spezialisten dauert ein Bau länger und verbraucht deutlich mehr Tokens als eine einfache Anfrage.

## Eigene Regeln

Die mitgelieferten Regeln sind der **Geschmack des Autors**, zum Beispiel „nichts gedreht“ oder „neutraler Grund“. Passt dir eine nicht, sag es mit `/design-learn`: Neueres Feedback ersetzt die alte Regel.

| Kürzel | gilt für | Datei in `skills/design/` |
|---|---|---|
| `H` | immer, technisches Handwerk | `SKILL.md` |
| `G` | alle Plattformen | `SKILL.md` |
| `W` | Websites, Dashboards, Formulare | `references/web.md` |
| `M` | App-Screens | `references/mobile.md` |
| `D` | 3D und WebGL | `references/3d.md` |

Dein eigenes Feedback hält `/design-learn` in `log.md` fest. Rundennummern wie `R01` bei den Regeln stehen für Testseiten des Autors, die nicht Teil dieses Repos sind. Dasselbe gilt für den Ordner `design-lab` in `/design-learn`, du brauchst ihn nicht.

## Aktualisieren

```bash
cd claude-design-skill
git pull
./install.sh
```

**Achtung:** Das ersetzt auch die Regeln, die du selbst mit `/design-learn` gelernt hast. Nur dein `log.md` bleibt erhalten. Deine alte Fassung liegt danach in `~/.claude/design-skill-sicherung/`, von dort kannst du sie zurückkopieren.

### Gelernte Regeln ins Repo übernehmen

`/design-learn` ändert die installierte Fassung, nicht das Repo. Um neue Regeln zu veröffentlichen, im Repo-Ordner:

```bash
cp ~/.claude/skills/design/SKILL.md skills/design/
cp ~/.claude/skills/design/references/*.md skills/design/references/
cp ~/.claude/agents/design-*.md agents/
cp ~/.claude/commands/design-*.md commands/
git diff
git add -A
git commit -m "Regeln aktualisiert"
git push
```

`log.md` wird dabei bewusst nicht kopiert, es enthält dein Feedback im Wortlaut. Sieh dir `git diff` trotzdem vorher an: Auch in den Regeln können Zitate und Projektnamen stehen.

## Deinstallieren

```bash
rm -r ~/.claude/skills/design
rm ~/.claude/agents/design-{layout,color,typography,motion,usability,responsive}.md
rm ~/.claude/commands/design-{new,learn}.md
```

Deine gelernten Regeln sind damit gelöscht. Sicherungen in `~/.claude/design-skill-sicherung/` bleiben liegen.

## Wenn etwas nicht klappt

| Problem | Lösung |
|---|---|
| Befehle erscheinen nicht | Claude Code neu starten und prüfen, ob `~/.claude/commands/design-new.md` existiert |
| Spezialisten werden nicht gefunden | Claude Code neu starten, Agents werden beim Start geladen |
| `permission denied: ./install.sh` | `bash install.sh` ausführen |
| React oder Next.js wird abgelehnt | `node -v` und `npm -v` prüfen, Node fehlt oder ist zu alt |
| Prüfung macht keine Screenshots | Chrome installieren oder den Pfad in `references/pruefen.md` anpassen |

## Stand

`/design-new` ist neu. Seine Bauanleitungen sind mit fünf Probeseiten erprobt (HTML, React, Next.js, davon zwei in bestehenden Projekten). Ein vollständiger Durchlauf des Befehls von der ersten Frage bis zur Übergabe steht noch aus.
