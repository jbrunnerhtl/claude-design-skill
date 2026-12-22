# Prüfen: Werkzeuge für die Spezialisten

Gemeinsame Methoden für alle `design-*`-Agents im Modus PRÜFEN. Nur lesen und rendern, nie die geprüfte Datei ändern. Screenshots und Hilfsdateien gehören in ein temporäres Verzeichnis (Scratchpad oder `mktemp -d`), nie neben die geprüfte Seite.

## Screenshot mit Chrome (macOS)

```bash
C="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
OUT=$(mktemp -d)
"$C" --headless=new --hide-scrollbars --window-size=1280,800 --virtual-time-budget=4000 \
  --blink-settings=preferredColorScheme=1 --screenshot="$OUT/desktop-hell.png" "file://<PFAD>"
```

- `preferredColorScheme=1` ist hell, `0` ist dunkel.
- WebGL/3D: zusätzlich `--use-angle=swiftshader --enable-unsafe-swiftshader`.
- Ganze Seite: Fensterhöhe groß setzen (z. B. `1280,4000`). Dann erscheinen auch Einflug-Elemente, weil alles im Bild ist.
- Bilder danach mit `sips -Z 1400 <datei>` verkleinern und mit dem Read-Tool ansehen.

## Schmale Breiten (unter 500 px)

Headless-Chrome rendert nie schmaler als 500 px; `--window-size=390,...` schneidet nur das Bild ab. Für 360 und 390 px die Seite in ein iframe laden:

```bash
cat > "$OUT/frame.html" <<EOF
<!doctype html><body style="margin:0"><iframe src="file://<PFAD>" style="width:390px;height:2400px;border:0"></iframe>
EOF
"$C" --headless=new --hide-scrollbars --allow-file-access-from-files --window-size=500,2400 \
  --virtual-time-budget=4000 --screenshot="$OUT/mobil.png" "file://$OUT/frame.html"
```

## React und Next.js: am laufenden Server

Geprüft wird der Produktions-Build. Der Entwicklungsmodus zeigt eigene Einblendungen und ist langsamer. Wer baut, startet den Server **einmal** und gibt allen Spezialisten dieselbe Adresse; Spezialisten starten und beenden keinen Server.

```bash
cd <PROJEKT> && npm run build        # im Bestand auch einmal VOR der Änderung, um alte Fehler zu kennen
PORT=$(node -e 'const s=require("net").createServer().listen(0,"127.0.0.1",()=>{console.log(s.address().port);s.close()})')
node_modules/.bin/vite preview --port $PORT --strictPort --host 127.0.0.1 > "$OUT/server.log" 2>&1 &   # React
node_modules/.bin/next start -p $PORT -H 127.0.0.1 > "$OUT/server.log" 2>&1 &                          # Next.js
echo "$! $PORT" > "$OUT/server.txt"
curl -s --retry 20 --retry-connrefused --retry-delay 1 -o /dev/null -w '%{http_code}\n' http://127.0.0.1:$PORT/
```

Hat ein Bestandsprojekt eigene Skripte für Build oder Vorschau, diese verwenden. Beenden: nur den Prozess aus `server.txt` (`kill <PID>`), nie über den Namen (`pkill node`) und nie einen Port freiräumen, den ein anderes Programm belegt. Danach prüfen, dass der Port frei ist.

- In allen anderen Befehlen hier `file://<PFAD>` durch die Adresse ersetzen. Das iframe für schmale Breiten geht auch mit `http://`, solange das Projekt es nicht per Kopfzeile verbietet; sonst puppeteer-core mit `setViewport`.
- **Ohne JavaScript:** mit puppeteer-core `setJavaScriptEnabled(false)`. Next.js zeigt allen Inhalt, React den Hinweis aus `<noscript>`.
- **Konsole:** beim Laden keine Fehler, auch keine Hydration-Meldung.
- **Verbotenes im Quelltext** (Treffer ansehen, Sprungmarken wie `#add` sind keine Farben):

```bash
grep -rnE '\[#[0-9a-fA-F]{3,8}|#[0-9a-fA-F]{6}\b|(rgba?|hsla?|oklch)\(|transition-all|transition: *all' src --include='*.tsx' --include='*.ts' --include='*.jsx' --include='*.js'
grep -rnE '\b(bg|text|border|ring|fill|stroke|from|to|via)-(slate|gray|zinc|neutral|stone|red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose)-[0-9]{2,3}' src
```

## Messen statt schätzen

Eine Kopie der Seite mit Messskript ins temporäre Verzeichnis schreiben und das DOM ausgeben lassen:

```bash
sed 's#</body>#<script>setTimeout(()=>{document.body.dataset.m=JSON.stringify({sw:document.documentElement.scrollWidth,iw:innerWidth})},1500)</script></body>#' <PFAD> > "$OUT/probe.html"
"$C" --headless=new --window-size=1280,800 --virtual-time-budget=4000 --dump-dom "file://$OUT/probe.html" | grep -o 'data-m="[^"]*"'
```

Bei relativen Pfaden (Bilder, Poster) die Kopie stattdessen neben das Original legen und danach sofort löschen.

## Kontrast berechnen

```bash
node -e 'const L=h=>{const c=h.match(/\w\w/g).map(x=>parseInt(x,16)/255).map(v=>v<=.03928?v/12.92:((v+.055)/1.055)**2.4);return .2126*c[0]+.7152*c[1]+.0722*c[2]};const r=(a,b)=>{const[x,y]=[L(a),L(b)].sort((p,q)=>q-p);return((x+.05)/(y+.05)).toFixed(2)};console.log(r(process.argv[1],process.argv[2]))' 262626 FBFAF5
```

## Bekannte Fallen

- Ein `<input>` kann keine Kind-Elemente zeigen, ein geschlossenes `<details>` blendet alles außer `<summary>` aus. Dekorationen (z. B. gezeichnete Rahmen) gehören dort auf ein umschließendes Element.
- Einflug-Elemente mit großem Versatz können knapp unter dem Bildrand hängen bleiben, weil der Versatz in die Sichtbarkeitsprüfung eingeht. Der Hero muss beim Laden einfliegen, unabhängig von der Position.
- Eine allgemeine Regel wie `.step p { ... }` schlägt eine einzelne Klasse wie `.price { ... }`. Größen gezielt nachmessen.
- Einflug beim Laden: Wird die Ziel-Klasse in einem `requestAnimationFrame` gesetzt, bevor der Browser den Startzustand berechnet hat, startet keine Transition, und der Hero ist einfach da. Vorher `void document.body.offsetHeight;` oder zwei verschachtelte rAF. Prüfen mit einem `transitionrun`-Listener.
- Animations-Code nie hinter ein blockierendes CDN-Script stellen. Hängt das CDN, bleibt sonst alles unsichtbar. Bibliotheken per `async` nachladen und eine Zeit-Sicherung setzen, deren Flag erst am Ende des Einflug-Skripts gesetzt wird.
- Live zeichnen mit `pathLength="1"`: Chrome beginnt das Strichmuster bei jedem `M` neu. Ein Pfad aus mehreren Teilstücken (z. B. von rough.js) zeichnet sich dann in einem Bruchteil der Zeit und mit allen Teilen gleichzeitig. Pfade vorher an `M` in einzelne `<path>` aufteilen und nacheinander zeichnen, Dauer anteilig zur Länge (`getTotalLength`).
- Druck und reduzierte Bewegung müssen dieselbe Spezifität haben wie die Regeln, die Linien verstecken; sonst bleiben Linien im Druck unsichtbar. Im Zweifel `!important` in `@media print`.
- Ein ResizeObserver meldet sich direkt nach `observe()` einmal. Wer darin neu zeichnet, bricht eine gerade gestartete Zeichnung ab; vorher prüfen, ob sich die Größe wirklich geändert hat.
- Three.js-Raycaster: Linien (`THREE.Line`, z. B. Stangen an Markern) haben standardmäßig eine Toleranz von 1 Szeneneinheit und schlucken fast jeden Strahl. Linien mit `obj.raycast = () => {}` ausnehmen und nur gegen die Flächen prüfen, die wirklich gemeint sind. Kleine Marker besser am Bildschirm auswählen (nächster projizierter Punkt im Umkreis von etwa 22 px).
- 3D drehen: immer um die Mitte der Hüllkugel, nach der die Kamera ausgerichtet ist, nicht um den Ursprung. Sonst ragt das Objekt beim Kippen aus dem Bild.
- Ein Standbild als Fallback darf nicht zuerst fertig erscheinen und dann verschwinden, während sich die Szene neu aufbaut. Mit Animation das Standbild verstecken und nur bei Fehler oder Zeitüberschreitung zeigen; für das dunkle Theme ein eigenes Standbild.
- Zeitgesteuerte Auftritte, die auf Sichtbarkeit warten: die Zeit seit dem Start nie negativ werden lassen (`Math.max(0, now - tStart)`), sonst stehen Objekte bis zum Start an absurden Positionen. Sichtbarkeit am sichtbaren Teil messen, nicht an einem IntersectionObserver-Schwellenwert, den eine hohe Fläche nie erreicht.
- CSS Grid: Wird ein Element ausdrücklich in Zeile 1 gesetzt, schiebt die automatische Platzierung andere Elemente derselben Spalte in die nächste Zeile. Alle Geschwister im Hero ausdrücklich platzieren.
- Mehrere WebGL-Seiten gleichzeitig im Software-Renderer testen bremst so stark, dass Zeit-Sicherungen auslösen. WebGL-Seiten nacheinander prüfen.
- Formulare: Häkchen nicht über einen gedrehten Rahmen bauen (G-001), sondern als Pfad oder Maske. Ohne JavaScript nie ein Formular mit Passwort per GET abschicken lassen (`method="post"`), sonst steht das Passwort in der Adresszeile.
- Ansichtswechsel mit Zeitgeber (erst ausblenden, dann einblenden): Wird schneller gewechselt als die Ausblendzeit, bricht `clearTimeout` das Aufräumen ab und ein Panel bleibt unsichtbar. Die Wechsel-Klassen bei jedem neuen Wechsel an **allen** beteiligten Elementen entfernen und im Druck (`@media print`, `beforeprint`) zurücksetzen. Testen: drei Klicks innerhalb von 120 ms, dasselbe mit Pfeiltasten.
- Das Attribut `hidden` verliert gegen jede CSS-Regel mit `display` (z. B. `.empty { display: grid }`). Zu jedem Element, das per `hidden` versteckt wird und ein eigenes `display` hat, gehört `[hidden] { display: none }`. Beim Testen die berechnete Anzeige messen (`getComputedStyle(el).display`), nicht nur das Attribut.
- Ein Dialog mit `showModal()` macht alles außerhalb inert, auch `role="status"`-Zeilen. Was im Dialog angesagt werden soll, braucht eine eigene Live-Region im Dialog.
- Text mit Ausblend-Zeitgeber tauschen (Preis, Zähler, Stückliste): erst laufende Zeitgeber und Wechsel-Klassen stoppen, dann mit dem Zielwert vergleichen. Wer zuerst vergleicht, bricht bei schnellem Hin und Zurück ab, und der alte Zeitgeber schreibt einen falschen Zwischenwert. Testen: zwei Optionen innerhalb von 50 ms, danach Anzeige gegen Auswahl prüfen.
- Einflug und feste Leisten: Eine fixierte Leiste unten (Handy) verdeckt den unteren Bildrand. Der IntersectionObserver braucht dann `rootMargin` mit minus Leistenhöhe, sonst fliegt Inhalt unsichtbar hinter der Leiste ein. Keine Zeit-Sicherung, die nach ein paar Sekunden alles aufdeckt: dann gibt es beim späteren Scrollen keinen Einflug mehr.
- Grid mit fester Höhe (z. B. ein Player-Screen): Kinder mit `overflow: hidden` (etwa für `line-clamp`) haben die Mindesthöhe 0 und werden bei Platzmangel auf 0 gedrückt, der Titel ist dann einfach weg. `grid-auto-rows: max-content` setzen und das nachgebende Element (Cover) über `clamp()` begrenzen. Prüfen: Höhe jedes Textelements > 0 in jedem Rahmen.
- Web Animations API: `animation.finish()` löst `onfinish` erst im nächsten Bild aus. Wer beim schnellen Wechsel laufende Animationen mit `finish()` beendet, lässt deren Aufräum-Code (z. B. `old.hidden = true`) auf einen Screen los, der inzwischen der aktuelle ist, und die App wird leer. Vorher `onfinish = null` und `cancel()`, im Aufräumen prüfen, ob das Element noch das alte ist. Zielpositionen für FLIP messen, bevor der Container selbst verschoben wird.
- Ansichtswechsel prüfen: die Deckkraft der **Inhalte** messen (Überschrift, Liste), nicht nur des Screen-Containers. Ein Screen kann sichtbar sein, während seine Einflug-Elemente auf `opacity: 0` stehen bleiben, weil der Wechsel-Zweig den Einflug nie auslöst.
- Gleiche Spezifität, später im CSS: Eine Variante wie `.nav a.nav-cta` überschreibt `.nav a:hover`. Jeder Zustand braucht dann eine eigene `:hover`-Regel. Hover-Zustände erzwungen nachmessen.
- `font-variant-numeric: tabular-nums` nie global auf `body` setzen: Manche Schriften (z. B. Schibsted Grotesk) machen damit auch Komma und Punkt tabellarisch breit, es entsteht sichtbarer Leerraum vor Satzzeichen. Nur auf Zahlenfelder (Uhrzeiten, Preise, Jahre).
- Headless-Chrome mit `--virtual-time-budget` oder `--dump-dom` lässt CSS-Übergänge auf WebGL-Seiten stehen und feuert `requestAnimationFrame` teils gar nicht. Endzustände von Einflügen in echter Zeit messen (puppeteer-core), nicht mit virtueller Zeit.
- Cursor-Choreografie und Scrollen: Ein Handler auf `wheel`/`touchstart`, der die Cursor "nach Hause" schickt, feuert bei jedem Scroll-Ereignis neu und startet den Rückflug immer wieder; die Cursor stauen sich am Sammelpunkt, solange gescrollt wird. Scrollen darf Cursor nicht umleiten (W-006). Testen mit `page.mouse.wheel` ab 0,2 s nach dem Laden, Cursor-Positionen alle 90 ms protokollieren.
- Aufziehen per Gegen-Verschiebung (W-005): Die äußere Ebene mit `overflow: clip` wird um −(1−p)·B verschoben, jedes Kind um +(1−p)·B zurück. Bei Subgrid-Karten die Kinder einzeln gegenverschieben, nicht einwickeln, sonst bricht das Subgrid (G-003). `overflow: clip` nur während des Aufbaus setzen, danach entfernen.
- **Wartezeit bei Cursor-Aufgaben:** Eine Frist ("läuft nach 1,5 s ohne Cursor") nur zählen, solange die Aufgabe startbereit ist und der Nutzer scrollt. Zählt sie ab dem Einreihen, laufen geplante Folgen (Rahmen, dann Farbe) ohne Scrollen ohne Cursor ab. Prüfen: Seite laden, nicht scrollen, kein Element darf sich ohne seinen Cursor aufbauen.
- **Aufziehen über den Fensterrand:** Reicht ein Element über den unteren oder oberen Rand, die Spitze auf den sichtbaren Teil der Kante klemmen und weiterlaufen lassen. Nie fertig setzen, solange noch ein sichtbarer Teil fehlt; abbrechen heißt ohne Cursor weiterbauen, ab dem erreichten Stand. Prüfen: Lese-Scroll (300 px, 1,8 s Pause), kein Element darf mit mehr als 20 px fehlendem, sichtbarem Teil auf einmal fertig werden.
- **Kopfzeile, die statisch wird:** `getBoundingClientRect().bottom` einer Kopfzeile mit `position: static` (z. B. bei `max-height: 500px`) wird nach dem Scrollen negativ. Als obere Grenze für Sichtbarkeit und Cursor immer `Math.max(0, …)` nehmen und im Querformat (844 × 390, 667 × 375) testen.
- **Skelett von Ringen vereinfachen:** Ein geschlossener Strich (o, O, D, 0) hat gleichen Anfang und Ende. Douglas-Peucker misst dann jeden Abstand zu einer Strecke der Länge 0 und lässt den ganzen Ring zu einem Punkt fallen. Ringe vorher am entferntesten Punkt teilen. Prüfen: Anteil der Glyphenpixel, den der Strich deckt, für o/O/D/ö/0/8 bei jeder Schriftstufe (soll über 75 %).
- **Resize am Handy:** iOS Safari und Chrome Android feuern `resize`, wenn die Browserleiste beim Wischen ein- oder ausklappt. Ändert sich nur die Höhe, nichts fertig setzen oder abbrechen, nur Grenzen neu lesen. In der Emulation ohne Leiste sieht man das nicht: Höhe mitten im Aufbau von 664 auf 745 px ändern.
- **Text in Buchstaben-Spans:** Chrome bildet Ligaturen (tt, ti, fi) über Span-Grenzen; ein Span hat dann die Breite 0, und sein Buchstabe erscheint mit dem Nachbarn. `font-variant-ligatures: none` global (nicht nur auf den Spans, sonst ändern sich die Breiten beim Zurücksetzen). Einzelne Textknoten werden erst nach `normalize()` wie am Stück gesetzt; den Umbruch nach dem Zusammenfügen messen und bei Abweichung zerlegt lassen. In Flex-Containern gehen Leerzeichen zwischen ausgepackten Wort-Spans verloren: den Wort-Container behalten.

### Fallen aus R13 (Fly-Through)
- **`visibility: hidden` auf festen, per Scroll eingeblendeten Panels** nimmt sie aus dem Accessibility-Baum und lässt den Fokus nach Anker-Sprüngen ins Leere laufen. Nur `opacity: 0` und `pointer-events: none`; fokussierbare Elemente darin bei Unsichtbarkeit `tabindex="-1"` und beim Moduswechsel wieder freigeben.
- **Erst messen, dann den Zustand ändern:** Wird ein Auslöser durch `paint()` versteckt (z. B. "Hinzufügen" wird zu `– 1 +`), liefert `getBoundingClientRect()` danach 0/0, und das Flugbild startet oben links.
- **Drehen/Breitenwechsel:** Beim `resize`-Ereignis ist das Layout schon neu. Die Position (Fortschritt bzw. Abschnitt und Anteil) laufend beim Scrollen merken und danach zurückscrollen; prüfen mit 390×844 → 844×390 → zurück, mitten in einer Station.
- **Detailkarten und Leistung (R13):** `texture.anisotropy = getMaxAnisotropy()` auf vielen Rauheits-/Bump-Karten hat die Bildzeit in swiftshader verdoppelt; auf 4 (höchstens 8 für Schrift) deckeln, je Material nur eine Detailkarte. Feine Riefen-Karten (2048 Zeilen) mitteln sich unter Pixelgröße weg: Muster so grob wählen, dass es an der nächsten Kamerastellung mehrere Pixel breit ist.
- **Schnittbild mit Clipping (R13):** Kamerawege zur und von der Schnittansicht so legen, dass sie vor dem Objekt bleiben (z. B. z > 0); sonst fliegt die Kamera durch die Wand, sobald sich der Schnitt schließt.
- **Explosionsansicht (R13):** Was zusammengebaut verdeckt war, hat oft Fehler, die erst beim Zerlegen auffallen: Teile ragen aus dem Gehäuse (Lamellen), Drehteile über einen Teilwinkel sind an den Enden offen, Teile durchdringen sich schon im Ruhezustand. Vor dem Bau der Explosion jede Baugruppe einzeln rendern, von vorn, hinten und der Seite.
- **Beschriftungen in der Explosion (R13):** Stehen alle Etiketten auf einer Seite, überlappen sie sich im Überblick. Abwechselnd über und unter das Objektiv legen und Hinweislinien nur senkrecht führen (G-001). In Teil-Stationen verdecken Nachbarteile das erklärte Teil; das Teil quer zur Achse aus der Reihe ziehen.
- **Beschriftungen platzieren (R13):** Der Reihe nach von links zu setzen scheitert, sobald eine Linie unter einem schon gesetzten Etikett durchmuss. Bei wenigen Etiketten (eine Station, ≤ 3) alle Kombinationen aus Reihe und Versatz prüfen und die mit den wenigsten Konflikten nehmen; bei vielen eine zweite Runde, in der die gescheiterten zuerst gesetzt werden. Die gewählte Lage im Halt beibehalten. Am Anfang, in der Mitte und am Ende des Halts prüfen: Dreht sich das Teil, laufen Anker zusammen.
- **Ausweichen in der Explosion (R13):** Nachbarn, die Platz machen, rücken vom erklärten Teil weg, nicht darauf zu. Vorzeichen einmal im Bild prüfen: Steht an einer Teil-Station ein anderes Teil groß im Vordergrund, ist es verkehrt.
- **Innenleben im Bild (R13):** Ein neues Teil zählt nur, wenn es an seiner Station sichtbar ist. Liegt es auf der Rückseite (Platine hinter der Trägerplatte, Lichtfalle hinter der Gruppe, Platine innen im Tubus), die Station schräg von hinten zeigen oder die Gruppe auseinanderziehen (Teil-Explosion, Fassungen je 0,4–0,6 auseinander). Eingepasst wird im gespreizten Zustand. Prüfen: Teile im Screenshot zählen, nicht im Quelltext.
- **Glas vor leerem Grund (R13):** `AdditiveBlending` auf einer Zeichenfläche mit `alpha: true` schreibt Alpha 1: Freie Linsen werden zur schwarzen Scheibe. Glas mit `CustomBlending` (Farbe SrcAlpha/One, Alpha Zero/One) addiert nur Licht. Prüfen: Linsenmitte zeigt den Seitengrund.
- **Höhenkarten auf dunklem, rauem Material (R13):** Feine Bump-Karten (viele Zeilen pro Pixel, Mipmaps mitteln) auf dunkler Albedo mit Rauheit 1 sind unsichtbar, kosten aber bis ~20 % Bildzeit. Lieber eine grobe Rauheitskarte bei Rauheit ~0,55 (Riefen als Glanzlinien) oder die Höhe in die Geometrie. Prüfen: mit und ohne Karte rendern, mittlere Differenz ≥ 3 Tonwerte, sonst weglassen.
- **Viele Kleinteile (R13):** Gleiches Material je Baugruppe und Bewegungs-Platz mit `mergeGeometries` zu einem Mesh zusammenlegen (vorher `toNonIndexed`, nur position/normal/uv). Draw Calls je Station im Blick behalten.
- **Überabtastung im Stillstand (R13):** Nur, wenn die geschätzte Bildzeit (ema × Faktor²) unter ~45 ms bleibt und das Gerät in der letzten Bewegung nicht auf geringere Pixeldichte fallen musste; sonst bekommt das langsamste Gerät das teuerste Bild.

### Fallen aus R15 (Statistikseite)
- **Mit den längsten Werten messen:** Kennzahlen und Tabellen nicht nur im Standardzustand prüfen, sondern mit dem größten Zeitraum. Siebenstellige Zahlen laufen sonst in die Sparkline, und Tabellen ragen aus der Karte, ohne dass `scrollWidth` am `html` es meldet (`overflow-x: clip` verdeckt es). Tabellenkante gegen Kartenkante messen, auch an den Breakpoints ±1 px.
- **Wechsel mit neu erzeugten Knoten:** Erst neu zeichnen, dann `offsetHeight` lesen, dann die Ausblend-Klasse entfernen. Umgekehrt fehlt den neuen Knoten der Startzustand, und sie stehen sofort da.
- **Verteilungen (Heatmap) normieren:** Gewichte pro Wochentag nach dem Anpassen neu auf die Summe 1 bringen, sonst widerspricht die Heatmap den Tageswerten. Prüfen: Zeilensumme = Tageswert.

## Fallen aus den fünf Probeseiten
- **Vollbild-Aufnahme:** `fullPage: true` kann CSS-Animationen neu starten, dann fehlen Balken im Bild. Stattdessen das Fenster auf Seitenhöhe setzen, 1,6 s warten, normal aufnehmen.
- **SVG-Kopien mit `<use>`:** Selektoren mit einem Vorfahren außerhalb der Kopie (`.bild text`) greifen dort nicht, Text wird schwarz. Klassen direkt ans Element setzen und jede Kopie im dunklen Theme ansehen.
- **`:focus-within{animation:none}`** lässt den Einflug neu starten, sobald der Fokus geht. Nicht verwenden.
- **Abblenden zum Hervorheben:** nur Linien und Flächen, nie die Beschriftung (H9).
- **Inhalte abgleichen:** Uhrzeiten, Preise und Zahlen, die an zwei Stellen stehen, gegeneinander prüfen.
