-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Racial warlock RP text variants; other spells use general Texts.lua pools.

local _, addon = ...

addon.localeData.deDE.racial = {
    Gnome = {
        SHADOW_BOLT = {
            ziel = { "Der Versuchsaufbau ist abgeschlossen, %s. Nun folgt der Schattenblitz.", "*justiert eine winzige Rune und schleudert einen Schattenblitz auf %s.*" },
            gruppe = { "Die Messreihe beginnt. Schattenenergie, Probe Nummer eins.", "*prüft die Anzeige eines flackernden Messgeräts.*" },
        },
        CORRUPTION = {
            ziel = { "Die Zerfallsrate duerfte erfreulich sein, %s.", "*notiert gedanklich eine Formel und belegt %s mit Verderbnis.*" },
            gruppe = { "Die Zerfallskurve gefällt mir. Das Wort Nebenwirkung weniger.", "*notiert die allmähliche Verfärbung einer Rune.*" },
        },
        IMMOLATE = {
            ziel = { "Die thermische Reaktion beginnt jetzt, %s.", "*schnippt einen gruenlichen Funken in Richtung %s.*" },
            gruppe = { "Thermische Abweichung festgestellt. Augenbrauen weiterhin vorhanden.", "*betrachtet eine grüne Flamme durch eine geschwärzte Messlinse.*" },
        },
        FEAR = {
            ziel = { "Eine kleine Demonstration irrationaler Panik, %s!", "*klopft auf ein runenbeschriebenes Instrument und deutet auf %s.*" },
            gruppe = { "Die Versuchsperson scheint mit dem Versuchsaufbau unzufrieden.", "*notiert eine unerwartet heftige Reaktion im Versuchsprotokoll.*" },
        },
        DRAIN_LIFE = {
            ziel = { "Lebenskrafttransfer von %s zu mir. Ausgezeichnet!", "*prueft aufmerksam, wie dunkle Energie aus %s in die eigene Hand stroemt.*" },
            gruppe = { "Die Energiebilanz ist positiv. Für meine Seite der Gleichung.", "*verfolgt den roten Lichtstrom mit einer kleinen Messskala.*" },
        },
        CURSE_RECKLESSNESS = {
            ziel = { "Mut ist gut, %s. Fehlende Vorsicht ist experimentell interessanter.", "*zeichnet ein winziges Fluchsymbol in Richtung %s.*" },
            gruppe = { "Die Variable Selbsterhaltung wurde vorübergehend entfernt.", "*streicht einen Eintrag aus einer winzigen Versuchstabelle.*" },
        },
    },
    Human = {
        SHADOW_BOLT = {
            ziel = { "Die Schatten richten ueber Euch, %s.", "*weist mit fester Hand auf %s und ruft die Finsternis.*" },
            gruppe = { "Die Akademie hätte diese Formel niemals genehmigt.", "*liest eine verbotene Zeile und bündelt einen dunklen Lichtstoß.*" },
        },
        CORRUPTION = {
            ziel = { "Eure Kraft zerfaellt, %s.", "*spricht leise einen alten Verderbnisfluch gegen %s.*" },
            gruppe = { "Verbotene Bücher haben gelegentlich sehr langlebige Folgen.", "*schließt ein altes Buch über einem langsam verblassenden Siegel.*" },
        },
    },
    Orc = {
        SHADOW_BOLT = {
            ziel = { "Nethermacht! Zerschmettert %s!", "*schleudert mit einem knappen Kriegsschrei Schatten gegen %s.*" },
            gruppe = { "Die Macht des Nethers dient meinem Willen, nicht umgekehrt.", "*stößt die Faust vor und entlässt einen kompakten Schattenblitz.*" },
        },
        CORRUPTION = {
            ziel = { "Vergeht, %s. Langsam.", "*presst die Faust zusammen und verflucht %s.*" },
            gruppe = { "Auch eine Festung fällt, wenn ihre Grundsteine zerbröckeln.", "*presst ein dunkles Zeichen zusammen, bis feine Risse darin entstehen.*" },
        },
    },
    Scourge = {
        SHADOW_BOLT = {
            ziel = { "Den Tod kenne ich bereits, %s. Nun lernt Ihr den Schatten kennen.", "*hebt eine knochige Hand und schleudert Finsternis auf %s.*" },
            gruppe = { "Meine Hände sind kalt. Das Ergebnis wird es ebenfalls sein.", "*sammelt kaltes Schattenlicht zwischen knochigen Fingern.*" },
        },
        CORRUPTION = {
            ziel = { "Auch Euer Fleisch wird vergehen, %s.", "*zieht ein kaltes Fluchzeichen vor %s in die Luft.*" },
            gruppe = { "Verfall ist eine Wissenschaft, in der ich praktische Erfahrung besitze.", "*betrachtet eine zerfallende Rune mit fachlichem Interesse.*" },
        },
    },
    BloodElf = {
        SHADOW_BOLT = {
            ziel = { "Selbst die Finsternis kann elegant sein, %s.", "*formt eine makellose Schattenrune und richtet sie auf %s.*" },
            gruppe = { "Auch verbotene Magie verdient eine makellose Ausführung.", "*richtet drei dunkle Lichtpunkte exakt aufeinander aus.*" },
        },
        CORRUPTION = {
            ziel = { "Eure Kraft gehorcht nun einer feineren Kunst, %s.", "*zeichnet mit anmutiger Hand eine Verderbnisrune vor %s.*" },
            gruppe = { "Eine winzige Unvollkommenheit genügt, um ein ganzes Muster zu zerstören.", "*beobachtet eine feine Abweichung in einem kunstvollen Fluchzeichen.*" },
        },
    },
    Troll = {
        SHADOW_BOLT = {
            ziel = { "Die Schatten haben Hunger auf Euch, %s.", "*wirft eine schnelle, drohende Geste in Richtung %s.*" },
            gruppe = { "Ein dunkler Takt, den selbst die Loa nicht überhören.", "*schickt im Takt eines gemurmelten Rhythmus einen Schattenblitz fort.*" },
        },
        CORRUPTION = {
            ziel = { "Ein langer, boeser Fluch fuer Euch, %s.", "*grinst und zeichnet ein Fluchzeichen vor %s.*" },
            gruppe = { "Manche Flüche tanzen lange, nachdem die Trommel schweigt.", "*lässt ein Fluchzeichen im Rhythmus einer langsamen Melodie pulsieren.*" },
        },
    },
}

-- Editorial expansion: gnomish forbidden research without repeated filler.
local gnome = addon.localeData.deDE.racial.Gnome
for _, line in ipairs({
    "Ich habe die Schattenenergie isoliert. Das Geräusch beim Entladen ist noch ungeklärt.",
    "*wischt Ruß von einer Messlinse und kontrolliert den feinen Riss im Glas.*",
    "Das Versuchsergebnis ist eindeutig. Die Sicherheitsvorschriften waren zu optimistisch.",
}) do table.insert(gnome.SHADOW_BOLT.gruppe, line) end
for _, line in ipairs({
    "Verfall ist eine Form von Veränderung. Nur selten eine angenehme.",
    "*schließt ein kleines schwarzes Notizbuch, ohne die letzte Zahl einzutragen.*",
    "Die Wirkung hält an. Ich werde das Wort 'Nebenwirkung' wohl überarbeiten müssen.",
}) do table.insert(gnome.CORRUPTION.gruppe, line) end

-- Distinct imp summoning voices for the six existing racial profiles.
local racial = addon.localeData.deDE.racial
racial.Gnome.SUMMON_IMP = {gruppe={"Die Personalabteilung des Nethers hat meinen Antrag genehmigt.", "*prüft ein winziges Beschwörungsprotokoll und hebt erwartungsvoll die Brauen.*"}}
racial.Human.SUMMON_IMP = {gruppe={"Die letzte Seite des Folianten war nicht ohne Grund versiegelt.", "*öffnet vorsichtig eine versiegelte Seite und zeichnet einen kleinen Kreis.*"}}
racial.Orc.SUMMON_IMP = {gruppe={"Ein Wichtel ist klein. Sein Auftrag ist es nicht.", "*legt ein gebieterisches Zeichen auf den Boden.*"}}
racial.Scourge.SUMMON_IMP = {gruppe={"Endlich Gesellschaft, die sich über kalte Hände nicht beschwert.", "*klopft mit einem knochigen Finger gegen den Rand des Kreises.*"}}
racial.BloodElf.SUMMON_IMP = {gruppe={"Bitte einen angemessenen Auftritt. Auch Dämonen können Haltung bewahren.", "*korrigiert eine feine Rune am Rand des kleinen Portals.*"}}
racial.Troll.SUMMON_IMP = {gruppe={"Kleiner Geist, ich hoffe, du bringst gute Geschichten mit.", "*ruft mit einem kurzen rhythmischen Klopfen in den Nether.*"}}
