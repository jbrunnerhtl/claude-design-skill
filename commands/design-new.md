---
description: Baut eine Seite nach Wunsch - Art der Seite und Technologie (HTML, React, Next.js) wählen, als neues Projekt oder in einem bestehenden
argument-hint: "[art] [html|react|next] \"thema\""
---

# /design-new

Eingabe des Nutzers:

$ARGUMENTS

Deine Aufgabe: Kläre Seitenart, Technologie, Thema und Ort und bau die Seite dann mit dem `design`-Skill. Dieser Befehl sammelt nur die Angaben. Regeln und Bauanleitungen stehen im Skill (`~/.claude/skills/design/`).

Bis Schritt 5 abgeschlossen ist, wird **nichts** angelegt, geändert oder installiert. Bricht der Nutzer eine Abfrage ab, hör auf und sag, dass nichts angelegt wurde.

## 1. Angaben lesen

Die Reihenfolge ist beliebig, Groß- und Kleinschreibung egal. Text in Anführungszeichen ist das Thema; ohne Anführungszeichen ist es alles, was weder Art noch Technologie ist. Ein Pfad gilt als Zielordner.

**Technologie:** `html` | `react`, `vite` | `next`, `nextjs`, `next.js`

**Seitenart:**

| Art | erkannt an | Plattform | besonders beachten | Empfehlung | Grund |
|---|---|---|---|---|---|
| Landingpage | landingpage, landing, startseite | web | G-002 deutlich, W-004 | HTML | eine Seite, sofort zu öffnen |
| Statistik/Dashboard | statistik, dashboard, overview, übersicht | web | W-010, W-009 | React | viele Teile, die auf Filter reagieren |
| Shop | shop, store, laden, onlineshop | web | G-003, G-004, G-005 | Next.js | mehrere Seiten, die Google finden soll |
| Formular/Login | formular, login, anmeldung, registrierung | web, mobile | G-002 dezent, Fehlermeldungen | React | Eingaben und Prüfung |
| Portfolio | portfolio | web | G-002 deutlich, G-006 | HTML | eine Seite, viel Gestaltung |
| Artikel | artikel, blog, beitrag, magazin | web | G-008, Zeilenlänge | Next.js | viele Texte, die Google finden soll |
| Admin-Tabelle | admin, tabelle, verwaltung | web | G-004, W-009 | React | Bearbeiten, Sortieren, Filtern |
| App-Screen | app, mobile, screen | mobile | M-Regeln, Touch-Ziele | React | viele Zustände, Wechsel zwischen Screens |
| 3D-Seite | 3d, webgl, three | 3d, web | D-Regeln | React | Szene und Oberfläche getrennt |
| Newsletter | newsletter, mail, e-mail | web | `tech-html.md`, Punkt Newsletter | nur HTML | E-Mail-Programme verstehen nichts anderes |

Die Spalte "besonders beachten" ergänzt die übrigen Regeln, sie ersetzt keine.

- Passt ein Wort zu keiner Art, ist es eine **eigene Art**, wenn der Nutzer sie beschrieben hat ("Speisekarte für ein Restaurant"). Sag, welcher bekannten Art sie am nächsten kommt, und nimm deren Zeile.
- Ist unklar, ob ein Wort Art oder Thema ist, oder passen zwei Arten, frag nach. Rate nicht.
- Nennt der Nutzer eine andere Technologie (Vue, Astro, Svelte ...), sag, dass es HTML, React und Next.js gibt, und lass wählen.

## 2. Ordner erkennen

Im Zielordner ausführen, sonst im aktuellen Ordner:

```bash
node -e '
const fs=require("fs"),p=require("path"),weg=new Set(["node_modules",".next","dist","build","out",".git"]),leer=/^(\.git|\.DS_Store|\.gitignore|\.claude|README.*|LICENSE.*)$/i,t=[];
(function s(d,e){let l;try{l=fs.readdirSync(d,{withFileTypes:true})}catch{return}
 const n=l.map(x=>x.name);let hier=false;
 if(n.includes("package.json")){try{const j=JSON.parse(fs.readFileSync(p.join(d,"package.json"),"utf8")),a={...j.dependencies,...j.devDependencies,...j.peerDependencies};const k=a.next?"next":a.react?"react":null;if(k){t.push([k,d]);hier=true}else if(!j.workspaces&&Object.keys(a).length){t.push(["andere",d]);hier=true}}catch{t.push(["andere",d]);hier=true}}
 else if(n.some(x=>/\.html?$/i.test(x))){t.push(["html",d]);hier=true}
 if(!hier&&e<2)for(const x of l)if(x.isDirectory()&&!weg.has(x.name))s(p.join(d,x.name),e+1)})(process.argv[1]||".",0);
const w=fs.readdirSync(process.argv[1]||".").filter(x=>!leer.test(x));
console.log(JSON.stringify({ergebnis:!w.length?"leer":t.length===1&&t[0][0]!=="andere"?t[0][0]:t.length>1?"mehrere":"anderes",projekte:t}))' "<ORDNER>"
```

Antwortet `node` nicht, sieh mit `ls` und `cat package.json` nach und entscheide nach denselben Regeln: `next` vor `react` vor HTML-Dateien ohne `package.json`; leer ist ein Ordner, in dem höchstens `.git`, `.gitignore`, `.DS_Store`, `.claude`, README oder LICENSE liegen.

| Ergebnis | Vorgehen |
|---|---|
| `leer` | Modus `neu`, Zielpfad ist dieser Ordner |
| `next`, `react`, `html` | Modus `bestand`, Technologie von dort, nicht abfragen |
| `mehrere` | fragen, welches Projekt gemeint ist; "neuer Unterordner" ist auch eine Antwort |
| `anderes` | fragen: neuer Unterordner (Name vorschlagen) oder abbrechen |

Sag dem Nutzer in einem Satz, was du erkannt hast.

**Genannte und erkannte Technologie verschieden:** fragen, ob die Seite mit der Technologie des Projekts eingebaut oder ein eigenes Projekt in einem neuen Unterordner angelegt wird. Vorher nichts anlegen.

## 3. Fehlendes abfragen

Nur fragen, was fehlt. Mit `AskUserQuestion`:

- **Art**, in zwei Schritten, weil höchstens vier Antworten passen. Zuerst die Gruppe, in jeder Beschreibung stehen die Arten darin:
  1. Werbung und Inhalt: Landingpage, Portfolio, Artikel, Newsletter
  2. Daten und Verwaltung: Statistik/Dashboard, Admin-Tabelle, Formular/Login
  3. Verkauf und Erlebnis: Shop, 3D-Seite
  4. App-Screen (kein zweiter Schritt)

  Das freie Textfeld nimmt eine eigene Art an; sag das in der Frage.
- **Technologie** (nur im Modus `neu`), wenn die Art feststeht: die Empfehlung aus der Tabelle zuerst, mit "(Empfohlen)" und dem Grund, danach die beiden anderen. Bei Newsletter nicht fragen, es ist HTML.
- **Thema:** 3 heutige, konkrete Vorschläge passend zur Art (G-009), dazu das freie Textfeld. Im Modus `bestand` das Thema aus dem Projekt ableiten und nur fragen, was die Seite zeigen soll, wenn das unklar ist.

Mehrere unabhängige Fragen zusammen in einem Dialog stellen.

## 4. Passt es zusammen?

- **Newsletter mit React oder Next.js:** erklären, dass E-Mails HTML brauchen, HTML anbieten, auf die Wahl warten. In einem bestehenden React- oder Next.js-Projekt wird der Newsletter eine eigene HTML-Datei in einem Ordner, den der Nutzer bestätigt.
- **React oder Next.js neu:** Voraussetzungen aus `tech-react.md` bzw. `tech-next.md` prüfen. Fehlt etwas: sagen was, HTML anbieten, nichts anlegen.

## 5. Nur im Modus `bestand`: erst zeigen, dann bauen

1. **Projekt lesen:** Farben, Schriften, Abstände, vorhandene Komponenten, Router, Navigation, Styling, Sprache. Das sind die **Projektwerte** für den Skill.
2. **Zustand festhalten:** Ist es ein Git-Projekt, `git status --short` ansehen und nicht gespeicherte Änderungen nennen. Bei React und Next.js den Build einmal **vor** der Änderung laufen lassen. Schlägt er schon jetzt fehl, den Fehler nennen und fremden Code nicht ohne Zustimmung ändern.
3. **Liste zeigen:** alle neuen Dateien, alle zu ändernden Dateien mit Grund, alle nötigen Pakete mit Zweck. Liegt am geplanten Pfad schon etwas, nicht überschreiben, sondern nach einem anderen Pfad fragen.
4. **Zustimmung holen** für jede Änderung an vorhandenen Dateien und jedes Paket. Neue Dateien brauchen keine eigene Zustimmung. Bei einem Nein ohne diese Änderung bauen und es in der Übergabe nennen.

Fällt später auf, dass doch eine weitere vorhandene Datei geändert werden muss, erneut fragen.

## 6. Bauen

Ruf den Skill `design` auf mit: Art und Plattform, Technologie, Thema, Modus (`neu` oder `bestand`), Zielpfad, "besonders beachten", im Modus `bestand` auch Projektwerte und erlaubte Änderungen. Der Skill plant, baut und prüft mit den sechs Spezialisten. Erst danach bekommt der Nutzer die Seite zu sehen (G-011).

Die Seite ist keine `design-lab`-Runde: `ROUNDS.md` bleibt unverändert.

## 7. Übergabe

Zusätzlich zu dem, was der Skill verlangt:

```
Seite:           <Pfad>
Starten:         <Doppelklick | cd <Ordner> && npm run dev>, dann <Adresse>
Neu:             <Dateien>
Geändert:        <Dateien, oder "keine">
Pakete:          <neu installierte, oder "keine">
Nicht geprüft:   <z. B. Safari, echtes Handy>
```

Nenne Abweichungen vom Projekt (z. B. ein anderer Farbton wegen des Kontrasts) und abgelehnte Änderungen. Schließ mit dem Hinweis, dass Feedback über `/design-learn` auf diese Seite wirkt.
