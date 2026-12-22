---
description: Macht aus Design-Feedback feste Regeln im design-Skill und wendet sie auf die zuletzt bearbeitete Seite an
argument-hint: "<feedback> [pfad zur seite]"
---

# /design-learn

Feedback des Nutzers:

$ARGUMENTS

Deine Aufgabe: Mach aus diesem Feedback dauerhafte, prüfbare Regeln im Skill `~/.claude/skills/design/` und wende sie danach auf die aktuelle Seite an.

Ist `$ARGUMENTS` leer, frag nach dem Feedback und hör hier auf.

## 1. Kontext laden

- Lies `~/.claude/skills/design/SKILL.md`, alle Dateien in `references/` und `log.md`.
- Bestimme die **Seite**, um die es geht. Es gilt der erste zutreffende Punkt:
  1. Das Feedback nennt einen Pfad zu einer Seite: diese Seite. Der Pfad gehört nicht zum Feedback.
  2. In diesem Gespräch wurde eine Seite gebaut oder geändert, egal ob mit `/design-new`, dem `design`-Skill oder in einer Runde: die zuletzt bearbeitete.
  3. Der aktuelle Ordner enthält das `design-lab` oder liegt darin: die Runde, die in `~/Desktop/design/design-lab/ROUNDS.md` mit `<- aktuell` markiert ist.
  4. Sonst frag, welche Seite gemeint ist, und ändere bis dahin nichts.
- **Nenne den Pfad der Seite**, bevor du eine Regel schreibst oder die Seite änderst. Lies sie dann, damit du weißt, worauf sich das Feedback bezieht.
- Gehört die Seite zu einem echten Projekt (nicht zum `design-lab`), lies auch die Abschnitte "Bestehende Projekte" in `SKILL.md` und die passende `references/tech-*.md`.

## 2. Feedback zerlegen

Zerlege das Feedback in einzelne Aussagen. Ordne jede Aussage einer Klasse zu:

| Klasse | Beispiel | Was passiert |
|---|---|---|
| **Regel** | "Überschriften sind zu groß" | wird zu einer Regel |
| **Nur diese Seite** | "Der Text im Hero soll von Wandern handeln" | nur auf der Seite umsetzen, keine Regel |
| **Unklar** | "Wirkt irgendwie billig" | nachfragen, bevor du etwas schreibst |

Ist eine Aussage unklar, schlag 2 bis 3 konkrete Deutungen vor ("billig wegen: a) zu viele Farben, b) Schatten, c) Standardschrift?") und frag nach. Schreib keine Regel auf Verdacht.

## 3. Regeln formulieren

Jede Regel ist **konkret und prüfbar**: ein Wert, eine Grenze, ein Verbot oder ein Gebot.

- Schlecht: "Buttons schöner machen"
- Gut: "Primäre Buttons: volle Fläche in der Akzentfarbe, kein Schatten, Radius höchstens 6 px"

Leite die Regel so allgemein ab, wie das Feedback es trägt, aber nicht allgemeiner. Bezieht es sich auf etwas, das nur im Web vorkommt, ist es eine Web-Regel, keine allgemeine.

## 4. Einordnen

| Gilt für | Datei | Präfix |
|---|---|---|
| alle Plattformen | `SKILL.md`, Abschnitt "Gelernte Regeln (allgemein)" | `G-` |
| Websites, Dashboards, Formulare | `references/web.md` | `W-` |
| App-Screens | `references/mobile.md` | `M-` |
| 3D und WebGL | `references/3d.md` | `D-` |

Nummern laufen pro Präfix fortlaufend weiter (`G-001`, `G-002` ...). Eine vergebene Nummer wird nie neu vergeben.

## 5. Konflikte prüfen

Vergleiche jede neue Regel mit allen bestehenden Regeln:

- **Gleiche Aussage:** keine neue Regel. Schärfe die bestehende nach und ergänze die Quelle (`R01, R04`).
- **Widerspruch:** Neueres Feedback gewinnt. Entferne die alte Regel und trag sie unter "Ersetzte Regeln" in `SKILL.md` ein: `W-002 -> ersetzt durch W-005 (R04): Grund`.
- **Widerspruch zum Handwerk (H1 bis H11):** Das Handwerk gewinnt. Sag dem Nutzer, warum, und schlag eine Variante vor, die beides erfüllt.

## 6. Schreiben

- Trag jede Regel im Format aus `SKILL.md` ein (Bereich, Regel, Warum, Quelle). Der **Bereich** sagt, welcher Spezialist die Regel prüft: Layout, Farbe, Text, Animation, Usability oder Responsive (einer oder mehrere). Das "Warum" gibt die Begründung des Nutzers so nah wie möglich an seinen eigenen Worten wieder.
- **Quelle:** Runde und Datum (`R15, 2026-12-22`). Bei echten Projekten Projektname (Name des Projektordners) und Datum (`weinhandel, 2027-01-10`), ebenso in der Überschrift des Log-Eintrags.
- Entferne den Platzhalter "_Noch keine Regeln._", sobald der Abschnitt die erste Regel hat.
- Füge oben in `log.md` einen Eintrag hinzu: Feedback im Wortlaut, neue, geänderte und ersetzte Regeln sowie Aussagen, die du bewusst nicht als Regel übernommen hast, jeweils mit Grund.

## 7. Auf die Seite anwenden

Setz die neuen Regeln und die Aussagen aus "Nur diese Seite" auf der aktuellen Seite um. Lass danach die Spezialisten prüfen, deren Bereich die Änderung berührt (Modus PRÜFEN, parallel, siehe Abschnitt "Spezialisten" in `SKILL.md`), und behebe ihre Befunde. In einem bestehenden Projekt änderst du nur die Dateien dieser Seite. Geht es nur über eine Datei, die auch andere Seiten benutzen (Komponente, Theme, Navigation), nenn die Datei und den Grund und ändere sie erst nach Zustimmung. Prüf zum Schluss selbst die ganze Seite gegen **alle** Regeln, nicht nur die neuen.

## 8. Melden

Antworte kurz:

```
Neue Regeln:     G-003 ..., W-001 ...
Geändert:        ...
Nur diese Seite: ...
Nachgefragt:     ... (falls etwas unklar war)
Seite:           <Pfad>, aktualisiert
```

Frag danach, ob die Seite passt oder ob es weiteres Feedback gibt. Wenn der Nutzer "nächste Runde" sagt: markiere in `ROUNDS.md` die nächste Runde als aktuell und bau sie mit dem `design`-Skill.
