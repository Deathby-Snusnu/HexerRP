# Changelog

## Aktueller Quellstand: 0.7.6 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/wrp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.7.5 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`, optional kategorienbezogen `AMBIENT_<KATEGORIE>`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen. Dämonische Ambient-Kategorien werden nur durch explizite Kategorieschlüssel ersetzt; die bisherige Kanalwahl bleibt erhalten.

## Historischer Quellstand: 0.7.4 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `HexerRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

## Historischer Quellstand: 0.7.3 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.7.2 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.7.1 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: 0.7.0 (unveröffentlicht)

- Zwei neue aktive Spielerfähigkeiten: `DEMON_SKIN` (Dämonenhaut) und `AMPLIFY_CURSE` (Fluch verstärken), je sechs originale Dialoge/Emotes in DE/EN/FR. Beide sind zielunabhängig; bestehende persönliche Texte und historische Schlüssel bleiben erhalten. Referenz: <https://questing.wiki/wow-forever/spells/warlock/> (Beta 1.60.1.70170) und <https://talentsforever.com/warlock/abilities> (Stand 12.12.2026). Numerische Zuordnung folgt nach Merge separat in RPChatMod; keine neuen Events oder Chat-Automatik. Ingame-Abnahme offen.
- 58 allgemeine RP-Schlüssel, neue Sprachparitäts- und Zielmodus-Regressionen.

## Historischer Quellstand: 0.6.0 (unveröffentlicht)

- Alle 56 vorhandenen RP-Schlüssel mit je zwei individuellen Originalvarianten pro Sprache vertieft.
- 16 wiederholte Rassen-Gruppenpools je Sprache durch individuelle Ansagen und Emotes ersetzt; sechs neue Wichtel-Pools je Sprache. Bestehende Zieltexte erhalten.
- Sechs Ambient-Kategorien erweitert; erfundene dämonische Fragmente bleiben keine behaupteten Übersetzungen einer offiziellen Sprache.
- Keine neuen Spell-IDs, Zielmodi, Events oder Änderungen an persönlichen Texten und SavedVariables.

## Historischer Quellstand: 0.5.4 (unveröffentlicht)

Version `0.5.4` entspricht der TOC.

- Gruppenkanal-Verfügbarkeit auch bei erzwungenem Kanal geprüft; ungültige Kanäle werden abgelehnt.
- Dämonische Stimmen und Emote-Markierungen bleiben unverändert; Regressionstests für AUTO und Sonderkanäle.

## Historischer Quellstand: 0.5.3 (unveröffentlicht)

- Version `0.5.3` entspricht der TOC.
- Gemeinsame Konsolenhilfe, Status, Debug, Rassentextchance und lesende Abfragen. Keine Änderung der Textpools oder SavedVariables.

## Unreleased

- 20 weitere eigenständige MusicRP-Songmotive mit /say und /me in deDE/enUS/frFR, rotierende Varianten je Fähigkeit und Regressionstests.

- Optionales MusicRP mit 12 eigenständigen Songmotiv-Pools (deDE/enUS/frFR), standardmäßig deaktiviert.
- `/wrp music on|off|status|chance 0-100` und Regressionstests für Sprache, Rasse, Ziel und Chatkanal.
- Keine fremden Songtextzeilen; Musiktitel dienen nur als Inspirations-Metadaten.

Änderungen an HexerRP. Für undatierte Einträge wird kein Datum ergänzt;
eine unklare Versionszuordnung bleibt ausdrücklich offen.

## Aktueller Quellstand: 0.5.2 (unveröffentlicht)

- Ambient-Deaktivierung löscht die Vormerkung; Flush prüft zusätzlich den aktuellen Aktivierungszustand und verwirft alte Vormerkungen.
- Explizite Ambient-Testbefehle bleiben unverändert verfügbar.
- Regressionstests für Slash-Befehl, direkte Einstellung, erneute Aktivierung und manuelle Tests ergänzt.
- Version `0.5.2` entspricht der TOC.

## Historischer Quellstand: 0.5.1

- Mehrsprachiger RP-Sprachschatz für Zauber und Ambient erweitert (PR #14).

## Historischer Quellstand: 0.5.0 (unveröffentlicht)

- 29 zusätzliche, eigenständige Hexer-Aktionsschlüssel in deDE/enUS/frFR, insgesamt 56 allgemeine RP-Schlüssel.
- Dämonen- und Feuerzauber, weitere Flüche, Bannrituale und Forever-Zauber mit individuellen /say- und /me-Texten ergänzt.
- Feindgerichtete Zauber verwenden nur angreifbare Zielnamen, Selbst-/Flächenrituale keinen willkürlichen Namen.
- Vorhandene persönliche Texte, Dämonenplatzhalter, Ambient-Vormerkung und bestehende Schlüssel bleiben erhalten.
- Regressionstests für die neuen Sprachpools, Zielnamen und persönlichen Texte.

## Historischer Quellstand: 0.4.1 (unveröffentlicht)

- Versionsangabe aktualisiert und gemeinsame Dokumentationslinks für
  einzelne AddOn-Checkouts erläutert.

## [0.4.0] - 2026-10-26

### Dokumentation

- Rassen-/Sprach-Fallback, Dämonenanforderung für LIFE_FUNNEL, Makros,
  Modulübersicht und gemeinsame Anleitungen präzisiert.
- Historie sprachlich und strukturell vereinheitlicht, ohne Releases zu erfinden.

### Hinzugefügt: Dynamische Schlüssellisten

- Dynamische Schluessellisten mit `/wrp list`, `/wrp list racial` und
  `/wrp list all` ergaenzt.

## [0.3.0] - 2026-10-19

### Hinzugefügt: Rassenspezifische Zaubertexte

- Neue rassenspezifische Zaubertextpools für Gnom, Mensch, Ork, Untote,
  Blutelfen und Trolle in DE, EN und FR.
- Fallback auf allgemeine Hexertexte, falls ein Rassenpool fehlt oder unbrauchbar ist.
- Bestehende Makros, persönliche Texte und Ambient-Ausgaben unverändert.

## [0.2.3] - 2026-10-17

### Hinzugefügt: Fluch der Tollkühnheit

- `CURSE_RECKLESSNESS` für Fluch der Tollkühnheit in deDE, enUS und frFR.
- Zielbezogene Dialoge, `/me`-Handlungen und zielunabhängige Ausweichtexte.

## [0.2.2]

### Behoben

- `DRAIN_LIFE` hat zielunabhängige Ausweichtexte in deDE, enUS und frFR.
- Verhindert fehlende nutzbare Texte, wenn kein Zielname aufgelöst werden kann.

## [0.2.1] - 2026-10-16

### Hinzugefügt: Lebenslinie

- `LIFE_FUNNEL` für Lebenslinie in deDE, enUS und frFR.
- Lebenslinie verwendet ausschließlich den aktiven Dämonen über `%p`;
  feindliche Ziele werden ignoriert. Ohne Dämon wird kein RP-Text erzeugt.

## [0.2.0] - 2026-10-14

### Geändert: Textauswahl und Fallback

- Einheitliche Textauswahl und Fallback-Logik für Ziel, Gruppe und Dämon.
- Erweiterter DE/EN/FR-Zauber- und Ambient-Textvorrat.

## Nicht eindeutig zugeordnete Bestandseinträge

Der bisherige Abschnitt enthielt eine zusätzliche leere Überschrift
`0.1.5` vor `0.2.0`. Die folgenden Punkte werden ohne gesicherte
Release-Zuordnung erhalten:

- SHADOW_BOLT- und FEAR-Pools erweitert, besonders auf Englisch.
- Zielunabhängige Ausweichtexte für SHADOW_BOLT, FEAR und DRAIN_SOUL in
  deDE, enUS und frFR ergänzt.
- Klarstellung: Seelendieb verwendet den internen Schlüssel DRAIN_SOUL.

## [0.1.5] - 2026-10-13

### Hinzugefügt: Dämonische Ambient-Sprache

- Dämonische Ambient-Sprachfragmente in drei Lautstärken:
  `DEMONIC_WHISPER`, `DEMONIC_SAY` und `DEMONIC_YELL`.
- Geflüsterte Fragmente werden als `/me`-Aktion ausgegeben und benötigen
  deshalb kein Whisper-Ziel.
- `/say`- und `/yell`-Fragmente erzwingen für diese Ambient-Kategorie den
  passenden Kanal unabhängig vom normalen HexerRP-Kanal.
- `/wrp ambient test demonic` wählt zufällig eine dämonische Variante;
  die drei Unterkategorien können ebenfalls direkt getestet werden.

### Geändert: Ambient-Gewichtung und Kanal erzwingen

- Die Ambient-Gewichtung enthält nun seltene dämonische Sprache; laute
  Ausbrüche per `/yell` bleiben absichtlich sehr selten.
- `SendText` kann optional einen Kanal für besondere RP-Ausgaben erzwingen,
  ohne bestehende Zaubertexte zu verändern.

## [0.1.4] - 2026-10-12

### Geändert: Omen und Fluch der Pein

- Omen der Pein und Fluch der Pein sind getrennte Textschlüssel.
- `OMEN_AGONY` beschreibt den Einzelziel-Schaden-über-Zeit-Effekt.
- `CURSE_AGONY` ist als zielunabhängiger Flächenfluch ausgelegt.
- Deutsche, englische und französische Texte ergänzt.

## [0.1.3]

### Hinzugefügt: Schwäche-, Immolate- und Corruption-Texte

- Fluch der Schwäche (`CURSE_WEAKNESS`) mit deutschen, englischen und
  französischen Texten, sowohl zielbezogen als auch zielunabhängig.
- Zusätzliche zielunabhängige Texte für `IMMOLATE` und `CORRUPTION` in
  allen drei Sprachen.

### Geändert: Persönlicher Text-Fallback

- Unbrauchbare persönliche Textpools fallen auf die normalen Locale-Texte
  zurück.

## [0.1.2]

### Geändert: Ambient-Timer

- Der Ambient-Timer sendet keine geschützten Chatnachrichten selbstständig.
- Fällige Ambient-Texte werden vorgemerkt und bei einem
  spielerausgelösten `/wrp`-Textaufruf ausgegeben.
- Verhindert den Clientfehler durch automatisches `SendChatMessage` aus
  einem Add-on-Timer.

## [0.1.0]

### Hinzugefügt: Erste Fassung

- Erste Fassung mit deutschen, englischen und französischen Texten,
  Zauber-RP, Dämonenplatzhaltern und Ambient-System.
