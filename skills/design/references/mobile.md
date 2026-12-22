# Mobile

Gilt für App-Screens (iOS, Android) und Mobile-Web. Ergänzt `SKILL.md`, ersetzt sie nicht.

## Grundlagen

- Touch-Ziele mindestens 44 x 44 pt (iOS) bzw. 48 x 48 dp (Android).
- Safe Areas beachten (`env(safe-area-inset-*)` im Web). Nichts Wichtiges unter Notch oder Home-Indikator.
- Hauptaktionen in Daumenreichweite, also in der unteren Bildschirmhälfte.
- Plattform-Konventionen respektieren: Zurück-Navigation, Tab-Bar, Sheets. Für iOS-Details den Skill `apple-design-skill` heranziehen.
- Als Web-Mockup: Screens in einem 390 x 844 Rahmen bauen, ohne gezeichneten Telefonrahmen, sofern nichts anderes gewünscht ist.

## Gelernte Regeln (mobile)

Präfix `M-`. Format wie in `SKILL.md`.

### M-001 Vollbild-Medium mittig und so groß wie möglich
- **Bereich:** Layout, Responsive
- **Regel:** Zeigt ein App-Screen ein Medium im Vollbild (Albumcover im Player, Foto, Video, Artwork), steht es horizontal zentriert und bekommt allen freien Platz:
  - Hochformat: Es füllt die Inhaltsbreite (Bildschirm minus höchstens 24 px Rand je Seite). Bei 390 x 844 mindestens 85 % der Bildschirmbreite, Mitte des Mediums = Mitte des Screens (±1 px).
  - Reicht die Höhe nicht, schrumpft nur das Medium, und nur so weit, dass alle Bedienelemente sichtbar bleiben. Der freie Platz geht ans Medium, nicht an Lücken oder Hinweistexte (Hinweise dürfen bei wenig Höhe in einen anderen Bereich wandern).
  - Querformat: Medium links in seiner Spalte zentriert und so hoch wie die Spalte erlaubt, Bedienung rechts.
  - Technik-Tipp: Das Medium sitzt in einer Rasterzeile `minmax(0, 1fr)` mit `container-type: size` und ist `min(100cqw, 100cqh)` groß.
- **Warum:** "Wenn man die Musik abspielt und auf die Vollansicht wechselt, ist das Albumcover nicht centered und nicht groß genug."
- **Quelle:** R10, 2026-11-25
