# Web

Gilt für Websites, Landingpages, Dashboards und Formulare im Browser. Ergänzt `SKILL.md`, ersetzt sie nicht.

## Grundlagen

- Eine HTML-Datei pro Runde, wenn nichts anderes verlangt ist. Schriften von Google Fonts, Bibliotheken nur mit fester Versionsnummer.
- Light- und Dark-Theme über `prefers-color-scheme`, beide müssen H9 erfüllen.
- Testbreiten: 360, 768, 1280 und 1920 px.
- Der Hero (Überschrift, ein Satz, Hauptaktion) ist bei 1280 x 800 ohne Scrollen sichtbar.

## Gelernte Regeln (web)

Präfix `W-`. Format wie in `SKILL.md`.

_W-001 ist jetzt die allgemeine Regel G-002 in `SKILL.md` (gilt auch für Apps)._

### W-002 Gezeichnetes zeichnet sich live
- **Bereich:** Animation
- **Regel:** Hat eine Seite gezeichnete Elemente (Skizzen-Look, Strich-Illustrationen, handgezogene Rahmen, Linien-Icons), erscheinen sie nicht fertig, sondern zeichnen sich Strich für Strich vor den Augen des Besuchers:
  - die Hauptzeichnung im Hero sofort beim Betreten der Seite, alles Weitere beim Hineinscrollen (zusammen mit dem Einflug nach G-002)
  - Reihenfolge wie von Hand: erst die Umrisse, dann Schraffur und Füllung, Text in der Zeichnung zum Schluss
  - Hauptzeichnung insgesamt 1,5 bis 3 s, ein einzelner Strich 300 bis 700 ms; Rahmen und Icons kürzer
  - jede Zeichnung nur einmal; beim Neuzeichnen (z. B. nach Größenänderung) sofort fertig
  - beim Wechsel einer Ansicht (Reiter, Schritt, Modus) hat jede Ansicht ihre eigene, passende Zeichnung: die alte wird in etwa 200 ms zurückgezogen, die neue zeichnet sich live (wie beim Laden, Reihenfolge Umriss vor Detail)

  Technik: SVG-Pfade mit `pathLength="1"`, `stroke-dasharray: 1` und `stroke-dashoffset` von 1 auf 0 (erlaubt nach H2). Ohne JavaScript, bei `prefers-reduced-motion` und im Druck ist alles sofort fertig sichtbar; schlägt das Skript fehl, darf keine Linie unsichtbar bleiben.
- **Warum:** "Es soll live gezeichnet werden, wenn man auf die Seite kommt." Und: "Es soll sich auch beim Wechseln ändern", mit einer neuen Zeichnung je Ansicht.
- **Quelle:** R04, R07, 2026-11-24

### W-003 Ansichtswechsel sind animiert
- **Bereich:** Animation, Usability
- **Regel:** Wechselt eine Seite die Ansicht ohne Neuladen (Reiter, Schritte, Zeiträume, Modi), schaltet der Inhalt nicht hart um. Der alte Inhalt blendet in 100 bis 150 ms aus, der neue gleitet in 200 bis 300 ms herein (höchstens 12 px Weg, nur `opacity` und `transform`). Überschriften und Texte, die zur Ansicht gehören, wechseln mit. Der Fokus bleibt dabei sichtbar und springt nicht. Bei `prefers-reduced-motion` und ohne JavaScript wechselt alles sofort.
- **Warum:** "Es soll sich auch beim Wechseln ändern": das Formular soll sichtbar wechseln, nicht hart umschalten.
- **Quelle:** R07, 2026-11-24

### W-004 Hero knapp
- **Bereich:** Layout, Text
- **Regel:** Der Hero enthält höchstens: eine Überschrift mit höchstens 6 Wörtern, einen Satz mit höchstens 14 Wörtern und eine Hauptaktion (dazu höchstens ein schlichter Textlink). Keine weiteren Textzeilen im Hero: keine Kicker-/Eyebrow-Zeile, keine Hinweis- oder Fußnotenzeile, keine Aufzählung. Pflichthinweise (z. B. "Testseite, fiktiv", H7) stehen in der Kopfzeile oder im Fuß. Bedienhinweise für ein 3D-Objekt sind höchstens 3 Wörter und erscheinen erst, wenn das Objekt bedienbar ist.
- **Warum:** "Zu viel Header-Text" (gemeint: der Text im Hero).
- **Quelle:** R11, 2026-11-27

### W-005 Was ein Cursor baut, entsteht unter dem Cursor: jeder Buchstabe, alles
- **Bereich:** Animation, Text
- **Regel:** Zeigt eine Seite Cursor, die etwas bauen (Agenten, Mehrspieler, Vorführung), wird jedes gebaute Element sichtbar von der Cursorspitze **nachgezeichnet**. Nichts fliegt fertig ein, nichts wird nur eingeblendet, während der Cursor daneben steht.
  - **Text, jeder Buchstabe:** Die Spitze schreibt jeden Buchstaben wie mit einem Stift, in einem Zug entlang seiner Mittellinie: Strichbreite etwa gleich der Strichstärke der Schrift, runde Enden, Punkte und Umlaut-Striche zuletzt. Erst wenn der Strich eines Buchstabens fertig ist, blendet die echte Schrift in 150 bis 250 ms darüber ein und der Strich aus.
    - Gilt für allen sichtbaren Text: Überschriften, Absätze, Listen, Beschriftungen, Buttons, Kopfzeile und Fuß.
    - Tempo: große Überschriften 40 bis 80 ms je Buchstabe, kurze Beschriftungen 20 bis 40 ms, Fließtext und Listen 6 bis 15 ms.
    - Verboten: ganze Buchstaben einfach einblenden (Tippen) und Absätze als Fläche freilegen.
    - Technik: Die Mittellinie kommt aus der echten Schrift (Glyphe auf ein Canvas zeichnen, zum Skelett verdünnen, in Striche zerlegen), gezeichnet als SVG-Pfad über `stroke-dashoffset` (erlaubt nach H2). Ein Screenreader bekommt den Text einmal als Ganzes, die Zeichen-Spans sind verborgen.
  - **Flächen, Bilder, Karten, Buttons: erst Rahmen, dann Füllung.**
    - Die Spitze zeichnet den Umriss einmal rundherum: oben links beginnend, im Uhrzeigersinn, mit dem Eckradius des Elements.
    - Danach füllt sie die Fläche unter der Spitze von links nach rechts (Gegen-Verschiebung zweier Ebenen, nur `transform`).
    - Eine Beschriftung wird danach geschrieben.
    - Solange der Rahmen entsteht, sind Fläche und Rand des Elements selbst unsichtbar.
  - **Linien, Trennlinien und Balken:** wachsen mit der Spitze (wie W-002).
  - **Farbe:** Das Element steht zuerst als Entwurf da (Graustufen oder ohne Farbe), der Farb-Cursor streicht die Farbe darüber.
  - Der Aufbau durch Cursor ist auf solchen Seiten der Einflug nach G-002. Sind die Cursor ausgeschaltet (oder ist der Nutzer schneller, W-006), läuft dasselbe Nachzeichnen ohne Cursor. Bei reduzierter Bewegung und ohne JS ist alles sofort da (H6).
  - **Prüfbar:**
    - In jedem Bild liegt die Cursorspitze höchstens 8 px vom Stiftpunkt bzw. von der Kante des Entstehenden.
    - Kein Buchstabe ist sichtbar, bevor sein Strich fertig ist.
    - Keine Fläche ist sichtbar, bevor ihr Rahmen geschlossen ist.
- **Warum:** "Die Sachen fliegen schon fix fertig ein und werden nicht gezeichnet vom Cursor." Dann: "Es soll wirklich nachgezeichnet werden, jeder Buchstabe, alles." Auf Nachfrage: Buchstaben wie Handschrift; Bilder, Karten und Buttons erst Rahmen zeichnen, dann füllen.
- **Quelle:** R12 (zweimal), 2026-12-07

### W-006 Abläufe überstehen sofortiges Scrollen
- **Bereich:** Animation, Responsive
- **Regel:** Inszenierte Abläufe (Cursor, Live-Zeichnungen, Zeitleisten) bleiben heil, egal wann und wie schnell gescrollt wird:
  - Gearbeitet wird nur im sichtbaren Bereich. Verlässt ein Element das Bild, bevor es fertig ist, wird es sofort fertig gesetzt; sein Cursor bricht ab und übernimmt die nächste sichtbare Aufgabe.
  - Scrollen bricht den Ablauf nicht ab und schickt keine Cursor zu einem Sammelpunkt (Kopfzeile, Avatare) zurück. Ein Cursor ohne Aufgabe blendet nach höchstens 300 ms dort aus, wo er ist, und erscheint neben seiner nächsten Aufgabe wieder.
  - Kein Stau: nie zwei Cursor-Schilder übereinander, kein Cursor außerhalb des Fensters.
  - Ist der Nutzer schneller als die Cursor, läuft eine Aufgabe, die länger als 1,5 s wartet, ohne Cursor ab (G-002-Einflug). Nichts bleibt leer oder halb gebaut.
  - **Prüfbar:** Scrollen ab 0,2 s nach dem Laden mit 1, 3 und 10 px/ms (Mausrad, Touch-Wischen, Sprung über Anker). In jedem Bild gelten die Stau-Regeln; nach Stillstand ist innerhalb von 3 s jedes sichtbare Element vollständig.
- **Warum:** "Wenn man direkt scrollt, ist der Cursor-Effekt verbuggt." Gemessen: Jedes Scroll-Ereignis schickte die Cursor neu zur Kopfzeile, vier Schilder stauten sich dort etwa 1 s, die Karten flogen derweil ohne Cursor ein.
- **Quelle:** R12, 2026-12-07

### W-007 Cursor zurückhaltend
- **Bereich:** Layout, Farbe, Text
- **Regel:** Gezeigte Cursor sind Werkzeug, nicht Deko:
  - Pfeil höchstens 18 px hoch.
  - Namensschild nur mit dem Namen, keine Messwerte oder Zusatzangaben; Schrift 13 px, Schild höchstens 20 px hoch, kein Schlagschatten außer einer Kontur von höchstens 1,5 px.
  - Höchstens 3 Cursor gleichzeitig sichtbar.
- **Warum:** Bunte Pfeile mit großen Namensschildern und Messwerten wirkten laut und billig.
- **Quelle:** R12, 2026-12-07

### W-008 Jede Bildschirmhöhe hat etwas zu sehen
- **Bereich:** Layout
- **Regel:** Gilt für Show-, Landing-, Produkt- und Portfolioseiten (nicht für Leseansichten, Formulare und Dashboards):
  - Scrollt man in Schritten einer Fensterhöhe (1280 × 800 und 390 × 844), enthält jeder Ausschnitt mindestens ein Bild, eine Zeichnung oder eine Grafik mit mindestens 15 % der Fläche.
  - Reine Textlisten (Regeln, Befunde, Merkmale) laufen höchstens eine Fensterhöhe am Stück. Längere werden verdichtet (zweispaltig, Grafik statt Aufzählung, Einzelheiten ausklappbar) oder mit Bildern durchsetzt.
  - Kein leerer Streifen über 30 % der Fensterhöhe zwischen Inhalten.
- **Warum:** Die Seite war zu leer und monoton, viel Text in Listen, viel Leerraum, wenig Bild, sie wirkte wie ein Dokument.
- **Quelle:** R12, 2026-12-07

### W-009 Die Fensterbreite wird genutzt
- **Bereich:** Layout, Responsive
- **Regel:** Keine schmale Spalte zwischen zwei großen leeren Flächen. Bei 1280 px nutzt der Inhalt mindestens 85 % der Fensterbreite, bei 1920 px mindestens 70 % (Zeilen bleiben nach H8 trotzdem kurz: mehr Spalten statt längerer Zeilen). Muss der Inhalt schmal bleiben (HTML-Mail, Formular, Lesetext), laufen farbige Abschnitte, Bilder oder Linien über die volle Breite, und mindestens zwei Abschnitte haben einen deutlich anderen Aufbau als "Überschrift, Bild, zwei Textspalten".
- **Warum:** "Schmale Spalte, viel leere Fläche links und rechts, wirkt wie eine Standard-Mail statt gestaltet."
- **Quelle:** R14, 2026-12-22

### W-010 Statistikseiten: die Daten bewegen sich
- **Bereich:** Animation, Usability
- **Regel:** Dashboards und Statistikseiten sind deutlich animiert, und zwar an den Daten, nicht an Deko:
  - **Aufbau beim Laden bzw. Hineinscrollen:** Felder steigen 28 bis 40 px auf (600 bis 700 ms). Große Kennzahlen zählen hoch (800 bis 1100 ms). Linien zeichnen sich mit einem Punkt an der Spitze (1200 bis 1600 ms), Balken wachsen nacheinander (40 bis 60 ms Versatz), Tabellenzeilen kommen als Kaskade, Heatmaps laufen als Welle durch.
  - **Wechsel** (Zeitraum, Filter, Kennzahl): Nichts springt. Die Linie gleitet von den alten zu den neuen Werten (500 bis 700 ms), Kennzahlen zählen vom alten zum neuen Wert, Balken gleiten, Heatmap-Welle. Auswahlmarkierungen gleiten zum neuen Ort (200 bis 300 ms).
  - **Aktionen:** Ein gewählter Filter fliegt sichtbar von der Zeile in die Filterleiste (G-005). Fadenkreuz und Tooltip gleiten mit (höchstens 100 ms). Hover zeigt eine kleine Reaktion der Daten.
  - **Grenzen:** Alles steht spätestens 2 s nach dem Laden und 900 ms nach einem Klick. Bedienung ist nie gesperrt; ein neuer Klick startet vom aktuellen Zwischenstand. Endwerte sind exakt, Screenreader bekommen sofort den Endwert. Keine Dauerschleifen, keine blinkenden "Live"-Punkte ohne echte Live-Daten (H7). Spaltenbreiten wackeln beim Zählen nicht.
  - Bei `prefers-reduced-motion`, ohne JavaScript und im Druck steht sofort alles fertig (H6).
- **Warum:** "Mehr Effekte und Animationen."
- **Quelle:** R15, 2026-12-22
