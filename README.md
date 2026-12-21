# Readme

## Aktueller Quellstand: 0.7.6 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/wrp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.7.5 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`, optional kategorienbezogen `AMBIENT_<KATEGORIE>`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen. Dämonische Ambient-Kategorien werden nur durch explizite Kategorieschlüssel ersetzt; die bisherige Kanalwahl bleibt erhalten.

Für Ambient und MusicRP im RPTextStudio (ab 2.3.0 über „Persönliche Texte“ als neue lokalisierte persönliche Schlüssel anlegbar):

- `AMBIENT_DEFAULT`: eigene Ambient-Pooltexte in der gewählten RP-Ausgabesprache.
- Ambient-Kategorieschlüssel: `AMBIENT_MURMUR`, `AMBIENT_DISTURBED`, `AMBIENT_OUTBURST`, `AMBIENT_DEMONIC_WHISPER`, `AMBIENT_DEMONIC_SAY`, `AMBIENT_DEMONIC_YELL`. Kategoriespezifisch vor dem Standardpool.
- `MUSIC_SHADOW_BOLT` (Beispiel): eigener MusicRP-Pool für einen bestehenden Zauberschlüssel, nur bei aktiviertem MusicRP und erfolgreicher Zufallsprüfung. Normale persönliche Zaubertexte bleiben vorrangig.
- Ambient-Texte ohne Zielplatzhalter; %p ist bei verfügbarem Begleiternamen möglich. Dämonische Kategorien haben keine AMBIENT_DEFAULT-Übernahme; explizite Texte für DEMONIC_WHISPER als *…* schreiben. MusicRP unterstützt die bestehenden Ziel-/Dämonenplatzhalter. `%%` ergibt ein Prozentzeichen. Sternchen-Emotes nutzen den bestehenden Ausgabeweg.
- Die Sonderpools sind in der bestehenden persönlichen Schlüsselsammlung gespeichert und können über deren gewöhnliche manuelle Textfunktion weiterhin ausdrücklich aufgerufen werden. Keine automatische neue Chat-Ausgabe. Leere/ungültige Pools oder nicht ausgewählte Sprachen ändern nichts an der Standardauswahl.

## Historischer Quellstand: 0.7.4 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `HexerRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

### Sprachbezogene persönliche Textpools

Bei geschlossenem WoW die charakterbezogene SavedVariables-Datei zunächst sichern. Optionaler zusätzlicher Eintrag innerhalb der vorhandenen DB (Beispiel, keine vollständige Datei):

```lua
personalTextsByLocale = {
    deDE = { SHADOW_BOLT = { "Mein eigener RP-Text." } },
    enUS = { SHADOW_BOLT = { "My own RP line." } },
    frFR = { SHADOW_BOLT = { "Mon texte RP." } },
},
```

Flache Listen oder `ziel`/`gruppe`-Pools; `%s` nur bei erlaubtem Ziel, `%%` für Prozentzeichen. `%p` für den vorhandenen Dämon. Ungültige Zeilen (Steuerzeichen, Chat-Markup, fehlendes Ziel, leer oder über 255 Bytes) werden bei der neuen Auswahl übersprungen. Alte Pools bleiben sprachunabhängig und unverändert. `list` des jeweiligen AddOns enthält die Schlüssel der aktuellen Ausgabesprache und alte persönliche Schlüssel. Persönliche Ambient-/MusicRP-Poolverwaltung und Ergänzungsmodus folgen später.


## Historischer Quellstand: 0.7.3 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.7.2 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.7.1 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: Version `0.7.0`

Zwei neue aktive Spielerfähigkeiten: `DEMON_SKIN` (Dämonenhaut) und `AMPLIFY_CURSE` (Fluch verstärken), je sechs originale Dialoge/Emotes in DE/EN/FR. Beide sind zielunabhängig; bestehende persönliche Texte und historische Schlüssel bleiben erhalten. Referenz: <https://questing.wiki/wow-forever/spells/warlock/> (Beta 1.60.1.70170) und <https://talentsforever.com/warlock/abilities> (Stand 12.12.2026). Numerische Zuordnung folgt nach Merge separat in RPChatMod; keine neuen Events oder Chat-Automatik. Ingame-Abnahme offen.

## Historischer Quellstand: Version `0.6.0`

Alle 56 vorhandenen RP-Schlüssel erhalten individuelle neue Dialoge und Emotes in DE/EN/FR. 16 wiederholte Rassen-Gruppenpools individuell neu verfasst; alle sechs vorhandenen Volksprofile erhalten eigene Wichtel-Beschwörungstexte. Alle sechs Ambient-Kategorien mit zusätzlichen Originaltexten vertieft, einschließlich erfundener dämonischer Fragmente und optionalem %p-Dämonennamen. Bestehende Zielmodi, Dämonenplatzhalter, persönliche Texte, SavedVariables, Chat- und Ambient-Regeln bleiben erhalten. Keine neuen Cast-Zuordnungen oder automatischen Chat-Ausgaben. Ingame-Abnahme offen.

## Historischer Quellstand: Version `0.5.4`

Gruppenkanäle werden vor dem Versand auf Verfügbarkeit geprüft, auch bei explizit erzwungenem Kanal. AUTO priorisiert Instanz, Schlachtzug, Gruppe und SAY. Erzwungenes dämonisches SAY/YELL bleibt in der Clientsprache; beschreibende Emotes behalten /me.

## Historischer Quellstand: Version `0.5.3`

Gemeinsame Konsolenhilfe, Status und Debug, `racial 0-100` und lesende Einstellungsabfragen für chance, cooldown, racial, language/lang und channel. Diagnose bleibt lokal; keine neuen Events oder Chat-Automatik. Bestehende Makros und Einstellungen bleiben erhalten.

## Historischer Quellstand: Version `0.5.2`

- `/wrp ambient off` verwirft vorgemerkte Ambient-Texte sofort.
- Auch bei direkter Deaktivierung über Einstellungen kann kein vorgemerkter Text mehr versendet werden; ein erneutes Aktivieren startet mit leerer Vormerkung.
- Bewusste `/wrp ambient test`-Aufrufe bleiben möglich, auch wenn automatisches Ambient deaktiviert ist.
- Keine Änderungen an Textpools oder persönlichen Einstellungen. Ingame-Abnahme ausstehend.

## Historischer Quellstand 0.5.1: Mehrsprachiger RP-Sprachschatz

Diese Erweiterung vertieft die eigenständige Rollenspielstimme für **Hexenmeister mit Dämonen, Flüchen und dunklem Ambient** in `deDE`, `enUS` und `frFR`. Die neuen `VoicesExpansion.lua`-Dateien werden nach den vorhandenen `Expansion.lua`-Texten geladen. Ihre Einträge erweitern bestehende Pools, ohne eigene Texte zu überschreiben.

- Fünf Zauberschlüssel: `SUMMON_IMP`, `SUMMON_VOIDWALKER`, `CORRUPTION`, `SOULSTONE`, `FEAR`. Pro Schlüssel eine neue gesprochene Zeile und eine beschreibende `*...*`-Geste je Sprache.
- Drei Ambient-Pools: `MURMUR`, `DEMONIC_WHISPER`, `DISTURBED`. Je zwei neue Varianten pro Pool und Sprache.
- 16 zusätzliche Texte pro Sprache, 48 je Klassen-AddOn. Alle Formulierungen sind original; keine Liedzitate.
- Die `*...*`-Kennzeichnung wird weiterhin vom bestehenden Klassen-Chat-Handler ausgewertet. Textpools enthalten bewusst keine Zielplatzhalter, damit ein Selbstzauber oder eine unabhängige Aktion nicht ein fremdes Ziel anspricht.
- Keine neuen AddOn-Events, kein Zugriff auf geschützte UI-Aktionen und kein automatischer Buff-Dank.
- Regressionstest in `tests/test_voices_expansion_20261128.py`. Vor der Freigabe den GitHub-Workflow sowie die Ingame-Ausgabe für `/say`, `/me` und Ambient prüfen.

**Versionierung:** Die TOC trägt für diese Entwicklung `0.5.1`; es wurde noch kein Release erstellt. Beim späteren Merge müssen RPTextStudio und RPAddOns die neuen Dateien und den Versionsstand übernehmen.

## Hexer RP

## HexerRP 0.5.0: erweiterte Flüche und Dämonenrituale

29 neue eigene Aktionsschlüssel in deDE, enUS und frFR ergänzen
den bisherigen Wortschatz auf **56 allgemeine RP-Schlüssel**.
Jeder zusätzliche Pool enthält individuelle Ansagen und `/me`-Emotes
für den jeweiligen Zauber, etwa `CURSE_DOOM`, `DEATH_COIL`,
`BANISH`, `DRAIN_MANA`, `HOWL_OF_TERROR`, `INCINERATE`,
`BANE_OF_HAVOC`, `WRACK` und `PORTAL_SUMMONING`.

Mit `/wrp list` erhältst du die verfügbaren RP-Schlüssel. Die Liste
kann auch ergänzende bzw. talentabhängige Rollenspielaktionen enthalten;
sie behauptet keine Fähigkeit auf einer bestimmten Charakterstufe.
Freundliche Ziele werden für die neuen Gegnerflüche nicht beim Namen
angesprochen, Selbst-/Flächenrituale nennen kein willkürliches Ziel.
Bestehende Dämonenplatzhalter `%p`, persönliche Texte, Chatkanäle
und Ambient-Regeln bleiben erhalten.

Beispiel: `/wrp INCINERATE`, `/wrp WRACK`,
`/wrp CURSE_TONGUES`. Ein Makro kann wie zuvor einen `/cast`-
Befehl mit dem separaten RP-Befehl kombinieren, erkennt dabei aber
keinen erfolgreichen Cast.

## MusicRP: optionale musikalische Inspiration (erster Prototyp)

MusicRP ergänzt HexerRP um **12 Basispools und 20 weitere eigens geschriebene Songmotiv-Varianten** in
Deutsch, Englisch und Französisch. Die Quellen dienen ausschließlich als
Ideen- und Themenreferenzen; **keine Liedtexte werden übernommen oder im
öffentlichen Chat als Zitate ausgegeben**. Beispiele sind *Coma* und
*November Rain* (Guns N' Roses), *Time* (Pink Floyd), *Forever Young*
(Alphaville), *Sweet Dreams* (Eurythmics), *Fuel* (Metallica), *Paranoid*
(Black Sabbath) sowie Rammstein, Pantera und Knorkator.

MusicRP ist **standardmäßig aus** und wird pro Charakter gesteuert:

```text
/wrp music status
/wrp music on
/wrp music chance 15
/wrp music off
```

Mehrere Songmotive einer Fähigkeit werden zufällig durchlaufen; falls ein Pool für den aktuellen Zielkontext unbrauchbar ist, wird die nächste Variante geprüft. Jede Variante hat ein eigenständiges /say- und /me-Paar in drei Sprachen.\n\nDie Wahrscheinlichkeit wird pro spielerausgelöstem Textversuch geprüft,
**nach** gültigen persönlichen Texten und **vor** den normalen
Rassen-/Allgemein-Pools. Bei nicht ausgewählten oder nicht passenden
MusicRP-Texten gilt unverändert der bisherige Text-Fallback. Zum Beispiel
ist die humorvolle Wichtel-Variante zunächst nur für Gnome hinterlegt.
Das normale `/wrp chance`, der Cooldown und die Chat-Sicherheitsprüfung
bleiben wirksam. Die tatsächliche MusicRP-Ausgaberate ist daher nicht
identisch mit `music chance`. Emote-Einträge mit Sternchen werden durch
den vorhandenen Chat-Handler als `/me` ausgegeben. Zielnamen werden nur
bei passenden Fähigkeiten verwendet.

Metadaten zu Band, Song und Motiv stehen in `music/MusicRP.lua` und sind
**nur Referenzen**, keine Werbung oder automatischen Chat-Anhängsel.
Der Prototyp betrifft ausschließlich **HexerRP**. Eine spätere Einbindung
in RPTextStudio, RPControlCenter und weitere Klassen-AddOns ist noch nicht
umgesetzt.

## Beschreibung

Eigenständiges Rollenspiel-Addon für Hexenmeister. Es stellt zufällige
Zaubertexte in Deutsch, Englisch und Französisch sowie ein optionales,
seltenes Ambient-RP bereit. RP-Texte werden auf manuellen Aufruf ausgegeben;
der Ambient-Timer sendet keine Chatnachrichten selbstständig.

Nur Hexenmeister können RP-Texte senden. Andere Klassen können Einstellungen
einsehen und ändern. Das Add-on benötigt kein anderes Add-on.

## Dokumentation

[Sammlungsübersicht](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/README.md) · [Changelog](CHANGELOG.md) ·
[Texteditor und Handbuch](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/docs/RPTextStudio/HANDBUCH.md) ·
[Verpackung und gemeinsame Tests](https://github.com/Deathby-Snusnu/RPAddOns/blob/main/docs/VERPACKUNG.md)

Die gemeinsamen relativen Links setzen den vollständigen Sammlungs-Checkout
voraus. Im einzelnen AddOn-Repository sind die Anleitungen über das
[Sammlungsrepository](https://github.com/Deathby-Snusnu/RPAddOns) erreichbar.

## Installation

Den Ordner `HexerRP` in das `Interface\AddOns`-Verzeichnis des WoW-Clients
kopieren. Danach muss `AddOns\HexerRP\HexerRP.toc` vorhanden sein. Das Add-on
in der Charakterauswahl aktivieren und mit einem Hexenmeister einloggen.

## Schnellstart

```text
/wrp help
/wrp list
/wrp status
/wrp immolate
/wrp language enUS
```

`/hexerrp` ist ein Alias für `/wrp`. Standardmäßig beträgt die Textchance
35 Prozent, der Cooldown 18 Sekunden und der Sprachkanal SAY. Die
RP-Ausgabesprache ist standardmäßig Deutsch. Der erste Text ist sofort
möglich.

## Befehle

| Befehl | Funktion |
| --- | --- |
| `/wrp` oder `/wrp help` | Hilfe anzeigen |
| `/wrp list` | Für den Charakter verwendbare Textschlüssel auflisten |
| `/wrp list racial` | Schlüssel des aktuellen Volks auflisten |
| `/wrp list all` | Rassen- und klassenspezifische Schlüssel mit Herkunft auflisten |
| `/wrp <schluessel>` | RP-Text versuchen |
| `/wrp status` | Einstellungen und Ambient-Status anzeigen |
| `/wrp chance <0-100>` | Textchance als ganze Zahl setzen |
| `/wrp cooldown <0-3600>` | Cooldown in Sekunden als ganze Zahl setzen |
| `/wrp channel <kanal>` | Sprachkanal setzen |
| `/wrp language <deDE\|enUS\|frFR>` | RP-Ausgabesprache setzen |
| `/wrp music on\|off\|status\|chance 0-100` | Optionale MusicRP-Texte konfigurieren |
| `/wrp ambient on\|off` | Ambient-RP ein- oder ausschalten |
| `/wrp ambient test [murmur\|disturbed\|outburst\|demonic]` | Ambient-Text sofort testen |
| `/wrp ambient chance <0-100>` | Ambient-Auslösewahrscheinlichkeit setzen |
| `/wrp ambient interval <MIN> <MAX>` | Intervall in Sekunden setzen |
| `/wrp ambient combat on\|off` | Ambient-Ausgabe im Kampf erlauben oder sperren |

Die Herkunfts- und Fallback-Regeln der drei Listenvarianten stehen im
[Listen-Handbuch](../../docs/LISTEN-HANDBUCH.md).

Sprachkanäle sind `AUTO`, `SAY`, `YELL`, `EMOTE`, `PARTY`, `RAID` und
`INSTANCE_CHAT`. `AUTO` wählt Instanzgruppe, Schlachtzug, Gruppe oder SAY
in dieser Reihenfolge. Ein nicht verfügbarer expliziter Gruppenkanal wird
nicht auf einen öffentlichen Kanal umgeleitet.

Befehle und Textschlüssel werden ohne Beachtung der Groß-/Kleinschreibung
verarbeitet. `/wrp status` zeigt die gespeicherten Kanal- und
Spracheinstellungen an. Die Werte müssen innerhalb der oben genannten
Bereiche liegen.

## Rassenspezifische Hexertexte (ab 0.3.0)

HexerRP erkennt den Rassentoken des eigenen Charakters über `UnitRace`.
In `locales/{deDE,enUS,frFR}/Racial.lua` stehen eigene Stimmen für
`Gnome`, `Human`, `Orc`, `Scourge` (Untote), `BloodElf` und `Troll`.
Weitere Rassen und nicht überschriebene Zauber verwenden unverändert
allgemeine Hexertexte. Die Rassenschicht ist absichtlich erweiterbar.

Priorität: persönliche Texte -> Rassentexte in der Ausgabesprache ->
allgemeine Texte in der Ausgabesprache -> deutsche Rassentexte ->
deutsche allgemeine Texte. Wenn ein Pool aktuell nicht nutzbar ist,
wird die nächste Stufe versucht. Rassenspezifisch gestaltete Texte
stehen nur für die jeweils definierten Schlüssel bereit; für den Rest greift
der bisherige allgemeine Vorrat. `/wrp language` wechselt auch die
Sprache der Rassentexte, nicht die im Spiel gesprochene Volkssprache.

## Texte und Platzhalter

Die RP-Ausgabesprache kann pro Charakter auf `deDE`, `enUS` oder `frFR`
gesetzt werden. Fehlt ein Textpool in der gewählten Sprache, wird der
deutsche Pool verwendet.

`%s` steht für ein passendes aktuelles Ziel und `%p` für den aktuellen
Dämonenbegleiter. Selbstzauber verwenden kein Ziel; bei Heilstein und
Seelenstein wird ein freundliches Ziel verwendet, sonst der eigene Charakter.
Texte in `*Sternchen*` werden ohne die Markierung als `/me`-Emote ausgegeben.

Eigene Textpools können pro Charakter unter
`HexerRP_CharacterDB.personalTexts["SCHLUESSEL"]` abgelegt werden. Ein eigener
Pool wird verwendet, wenn er einen nutzbaren Text enthält; andernfalls folgt
die Auswahl den oben beschriebenen Rassen-/Sprachpools und dem deutschen
Fallback. Anders als bei den anderen Klassen-AddOns wird auch ein vorhandener,
aber unbrauchbarer Rassen-/Locale-Pool übersprungen.

Mit aufgelöstem Zielnamen wird in strukturierten Pools zuerst `ziel`, dann
`gruppe` versucht; anschließend sind auch zielunabhängige Texte aus `ziel`
möglich. Einträge mit `%s` oder `%p` werden nur ausgewählt, wenn der
jeweilige Name verfügbar ist. `LIFE_FUNNEL` verwendet ausschließlich den
Dämonen und liefert ohne aktiven Begleiter keinen Text.

Gesendete Texte müssen maximal 255 Bytes lang sein und dürfen keine
Zeilenumbrüche oder `|`-Chatmarkierungen enthalten.

## Ambient-RP

Ambient-RP ist standardmäßig aktiviert. Ein zufälliges Intervall plant
einen Text aus `MURMUR`, `DISTURBED`, `OUTBURST` oder einer seltenen
dämonischen Kategorie vor. Dämonische Fragmente erscheinen entweder in
`/say`, sehr selten in `/yell` oder als `/me`-Geflüster. Echtes `/whisper`
wird für Ambient absichtlich nicht verwendet. Die Nachricht
wird erst beim nächsten spielerausgelösten RP-Textbefehl
(`/wrp <schluessel>`) gesendet. Dadurch versucht der Timer keine geschützte
Chataktion im Hintergrund. `/wrp ambient test` sendet einen Testtext direkt
auf ausdrücklichen Spielerbefehl.

Standardwerte: 70 Prozent Ambient-Chance, 180 bis 420 Sekunden Intervall und
keine Ambient-Ausgabe im Kampf. Das Intervall kann zwischen mindestens
30 Sekunden und maximal 7200 Sekunden eingestellt werden; die obere Grenze
muss mindestens der unteren entsprechen.

## Einstellungen

Die Vorgaben stehen in [config/Settings.lua](config/Settings.lua). Einstellungen
und eigene Texte werden pro Charakter in `HexerRP_CharacterDB` gespeichert.
Ungültige gespeicherte Werte werden mit einer Meldung repariert; gültige
Werte bleiben erhalten.

| Einstellung | Standard | Gültige Werte |
| --- | --- | --- |
| `outputLanguage` | `deDE` | `deDE`, `enUS`, `frFR` |
| `textChance` | `35` | Ganze Zahl 0-100 |
| `cooldown` | `18` | Ganze Zahl 0-3600 Sekunden |
| `chatChannel` | `SAY` | `AUTO`, `SAY`, `YELL`, `EMOTE`, `PARTY`, `RAID`, `INSTANCE_CHAT` |
| `ambientEnabled` | `true` | `true` oder `false` |
| `ambientChance` | `70` | Ganze Zahl 0-100 |
| `ambientMinInterval` | `180` | Ganze Zahl 30-3600 Sekunden |
| `ambientMaxInterval` | `420` | Ganze Zahl 30-7200 Sekunden, mindestens der Minimalwert |
| `ambientInCombat` | `false` | `true` oder `false` |

Ein Cooldown beginnt nach einem erfolgreichen Chat-API-Aufruf. Die
serverseitige Zustellung kann das Add-on nicht bestätigen.

## Projektstruktur

- [HexerRP.toc](HexerRP.toc): Metadaten und Ladereihenfolge.
- [HexerRP.lua](HexerRP.lua): Login, Hexenmeisterprüfung und `HexerRP.TryText`.
- [config/Settings.lua](config/Settings.lua): Standardwerte.
- `locales/`: Sprachinitialisierung und deutsche, englische sowie französische
  Texte.
- `core/Database.lua`: Charakterdaten und Validierung.
- `core/Text.lua`: Textauswahl, Ziel- und Dämonenplatzhalter.
- `core/Chat.lua`: Sprachkanäle und sichere Chat-Ausgabe.
- `core/Cooldown.lua`: Cooldown-Verwaltung.
- `core/Ambient.lua`: Timer, Vormerkung und spielerausgelöste Ambient-Ausgabe.
- `core/Commands.lua`: `/wrp`-Befehle.
- `locales/<locale>/Expansion.lua`: zusätzliche geladene Textbestände;
  RP Text Studio bearbeitet diese Dateien nicht.

Die internen Kernfunktionen heißen `BuildText`, `SendText`,
`CooldownReady` und `StartCooldown`. Nach dem Login ist
`HexerRP.TryText("SHADOW_BOLT")` die öffentliche manuelle Schnittstelle.
`TryText(key)` erwartet einen nicht leeren String, normalisiert ihn auf
Großbuchstaben und liefert `true` nach einem erfolgreichen Chat-API-Aufruf,
sonst `false`. Ein vorgemerkter Ambient-Text kann dabei anstelle des
angeforderten Zaubertexts gesendet werden. Vor `PLAYER_LOGIN` wird der Aufruf
mit einer Meldung abgelehnt.

Ein Makro kann Zauber und RP-Aufruf verbinden:

```text
#showtooltip Schattenblitz
/cast Schattenblitz
/wrp shadow_bolt
```

Zaubernamen an die Sprache des Clients anpassen. Ein RP-Text belegt weder
einen erfolgreichen Zauber noch einen Treffer.

## Kompatibilität

Die TOC deklariert Interface `16001` und Version `0.5.2`; dies ist keine
Zusicherung für andere WoW-Clientversionen. Für Chat-Ausgaben wird
`C_ChatInfo.SendChatMessage` vorausgesetzt. Ein Client ohne diese API wird
mit einer Meldung abgewiesen.

Die Kompatibilität mit anderen Clientversionen ist nicht festgelegt.

## Tests

Die AddOn-Regressionstests liegen im Quellprojekt unter
`tests/test_addon.lua`. Zusammen mit den
Integrationstests können sie aus dem Sammlungsstamm mit
`.\tools\Test-AddOns.ps1` und einem lokalen Lua-Interpreter ausgeführt werden.
Ein Ingame-Test im WoW-Client bleibt erforderlich.

## Lizenz

Dieses AddOn verwendet eine **geteilte Lizenzierung nach Dateityp**:

- Programmcode: **Mozilla Public License 2.0 (MPL-2.0)**, siehe
  [LICENSE](./LICENSE).
- RP-Dialoge, Emote-/Ambient-Texte und Übersetzungen: **CC BY-SA 4.0**, siehe
  [LICENSE-TEXTS](./LICENSE-TEXTS).
- Die verbindliche Zuordnung einer Lua-Datei steht in ihrem
  `SPDX-License-Identifier`.

Weitere Hinweise und der Markenhinweis stehen in [NOTICE](./NOTICE).

## Wichtige Textschlüssel

- `SHADOW_BOLT` - Schattenblitz / Shadow Bolt
- `FEAR` - Furcht / Fear
- `CURSE_RECKLESSNESS` - Fluch der Tollkühnheit / Curse of Recklessness
- `DRAIN_SOUL` - Seelendieb / Drain Soul
- `LIFE_FUNNEL` - Lebenslinie / Health Funnel
