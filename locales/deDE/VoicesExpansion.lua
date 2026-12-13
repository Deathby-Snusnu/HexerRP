-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.deDE
local function append(pool, additions)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
end
append(root.texts.SUMMON_IMP.gruppe, { "Du bekommst einen Auftrag, keinen Vertrag über meine Geduld.", "*zieht mit der Schuhspitze einen kleinen Kreis und mustert den Wichtel.*" })
append(root.texts.SUMMON_VOIDWALKER.gruppe, { "Bleib zwischen mir und dem Ärger. Das ist schließlich deine Stärke.", "*zeichnet ein dunkles Siegel, aus dem sich eine schwere Gestalt löst.*" })
append(root.texts.CORRUPTION.gruppe, { "Manche Schulden werden erst mit der Zeit wirklich unangenehm.", "*reibt Daumen und Finger aneinander, bis dunkler Staub davonweht.*" })
append(root.texts.SOULSTONE.ziel, { "Nur für den Fall, dass die Zukunft unhöflich wird.", "*hält einen dunkel schimmernden Stein behutsam zwischen zwei Fingern.*" })
append(root.texts.FEAR.gruppe, { "Die Furcht war schon da. Ich habe sie nur vorgestellt.", "*flüstert eine Silbe, vor der selbst die Schatten zurückweichen.*" })
append(root.ambient.MURMUR, { "Ich habe Nein gesagt. Wie oft muss ich das noch in Dämonisch wiederholen?", "*blickt streng in eine Ecke, in der offenbar niemand steht.*" })
append(root.ambient.DEMONIC_WHISPER, { "*flüstert, dass der Wichtel mehr Urlaub fordert.*", "*flüstert eine Folge erfundener, rauer Silben in den Schatten.*" })
append(root.ambient.DISTURBED, { "Das war kein Fluch. Das war eine deutliche Bitte.", "*prüft misstrauisch das Siegel auf einem kleinen Stein.*" })

-- Distinct original speech and actions for every existing general key.
local individual = {
    SHADOW_BOLT = {"Die Nacht hat heute einen Zustelldienst.", "*verdichtet einen Schatten zu einer flackernden Kugel.*"},
    IMMOLATE = {"Die Theorie war kalt. Das Ergebnis ist deutlich wärmer.", "*lässt einen grünen Funken aufflammen.*"},
    CORRUPTION = {"Nicht alles, was langsam wächst, ist eine Pflanze.", "*beobachtet eine dunkle Rune, deren Ränder sich langsam ausbreiten.*"},
    CURSE_WEAKNESS = {"Stärke ist offenbar eine sehr vorübergehende Eigenschaft.", "*lässt ein mattes Fluchzeichen in sich zusammensinken.*"},
    CURSE_RECKLESSNESS = {"Vorsicht ist heute aus dem Lehrplan gestrichen.", "*dreht eine schwarze Rune aus ihrem Gleichgewicht.*"},
    OMEN_AGONY = {"Die Vorhersage ist ungünstig. Für andere.", "*zeichnet ein langsam pulsierendes Vorzeichen.*"},
    CURSE_AGONY = {"Die Zeit übernimmt den Rest meiner Arbeit.", "*lässt einen dunklen Lichtkreis in unregelmäßigen Abständen aufglimmen.*"},
    FEAR = {"Die Vorstellungskraft ist ein bemerkenswert unfreundliches Werkzeug.", "*öffnet die Hand und entlässt einen zitternden Schatten.*"},
    LIFE_TAP = {"Meine persönliche Buchhaltung kennt heute keine Rücklagen.", "*hält einen roten Lichtfunken dicht an die eigene Brust.*"},
    DRAIN_LIFE = {"Die Bilanz verschiebt sich zu meinen Gunsten.", "*sammelt einen roten Energiestrom in der geöffneten Hand.*"},
    DRAIN_SOUL = {"Ein Splitter voller Fragen, die niemand beantworten möchte.", "*beobachtet einen flüchtigen Schimmer im Seelensplitter.*"},
    LIFE_FUNNEL = {"%p, wir teilen heute mehr als nur schlechte Gesellschaft.", "*leitet einen roten Lichtstrom zum eigenen Dämon.*"},
    SOUL_FIRE = {"Ein Feuer, das sogar der Schatten ernst nimmt.", "*hält eine schwere pulsierende Flamme zwischen beiden Händen.*"},
    HEALTHSTONE = {"Ein kleines Stück Vorsorge mit fragwürdigem Beipackzettel.", "*prüft den grünen Schimmer eines frisch geformten Steins.*"},
    SOULSTONE = {"Die Zukunft erhält einen Einspruch in Kristallform.", "*umschließt einen pulsierenden Kristall mit beiden Händen.*"},
    DEMON_ARMOR = {"Die Rüstung hat Charakter. Leider einen ziemlich schlechten.", "*zieht dunkle Schutzzeichen über die Schultern.*"},
    FEL_ARMOR = {"Die Kleiderordnung des Nethers ist erstaunlich großzügig.", "*betrachtet grüne Runen, die sich über die Robe legen.*"},
    SOUL_LINK = {"Gemeinsame Verantwortung. Der Dämon liest das Kleingedruckte noch.", "*prüft den dunklen Faden zum Begleiter.*"},
    DARK_PACT = {"Die Vertragsabteilung des Nethers hat wieder Überstunden.", "*zieht einen violetten Kraftstrom aus einem flackernden Siegel.*"},
    SUMMON_IMP = {"Bitte zuerst den Namen nennen und erst danach Beschwerden einreichen.", "*blickt erwartungsvoll auf einen winzigen grünen Lichtkreis.*"},
    SUMMON_VOIDWALKER = {"Groß, schweigsam, zuverlässig. Das Gegenteil meines Wichtels.", "*wartet, bis sich eine schwere blaue Silhouette aus dem Kreis erhebt.*"},
    SUMMON_SUCCUBUS = {"Wir hatten über Professionalität gesprochen. Erinnerst du dich?", "*hebt skeptisch eine Braue, während ein violettes Siegel aufleuchtet.*"},
    SUMMON_FELHUNTER = {"Heute gibt es Magie zum Frühstück. Bitte nicht mein Zauberbuch.", "*zieht das Zauberbuch vorsichtshalber näher an die Brust.*"},
    SUMMON_INFERNAL = {"Die Lieferung aus dem Nether ist etwas größer ausgefallen.", "*blickt zum Himmel, während grüne Glut den Kreis erhellt.*"},
    RITUAL_SUMMONING = {"Alle angekommen? Ich zähle lieber zweimal.", "*kontrolliert die leuchtenden Ränder des Beschwörungskreises.*"},
    UNENDING_BREATH = {"Die Luftfrage ist vorläufig geklärt.", "*betrachtet eine schwebende Blase aus fahlem Licht.*"},
    DETECT_INVISIBILITY = {"Unsichtbarkeit ist kein überzeugendes Alibi.", "*lässt einen violetten Schimmer über die Augen ziehen.*"},
    SEARING_PAIN = {"Die Antwort fällt heute unangenehm deutlich aus.", "*entlässt einen kurzen grellen Flammenstoß.*"},
    RAIN_OF_FIRE = {"Die Wettervorhersage wurde dämonisch überarbeitet.", "*hebt beide Hände unter einem Schauer grüner Funken.*"},
    HELLFIRE = {"Die Umgebung ist jetzt offiziell zu warm.", "*steht in einem flackernden Ring aus Fel-Feuer.*"},
    CONFLAGRATE = {"Die Glut hat ihre Geduld verloren.", "*lässt eine vorhandene Flamme plötzlich auflodern.*"},
    SHADOWBURN = {"Ein letzter Schatten, bevor das Licht wiederkehrt.", "*schnippt einen kalten dunklen Funken fort.*"},
    DEATH_COIL = {"Der Tod schickt gelegentlich eine sehr eilige Nachricht.", "*entlässt einen geisterhaften grünen Wirbel.*"},
    HOWL_OF_TERROR = {"Das war keine Gesangsprobe.", "*stößt einen Laut aus, dessen Echo in Schatten zerfällt.*"},
    BANISH = {"Für diesen Besuch ist die Sprechstunde beendet.", "*schließt ein fremdes Flimmern in einen schmalen Bannkreis.*"},
    ENSLAVE_DEMON = {"Die Verhandlung ist beendet. Die Runen haben entschieden.", "*hält ein schweres dämonisches Siegel unbeweglich in der Luft.*"},
    EYE_OF_KILROGG = {"Forschung aus sicherer Entfernung. Endlich eine vernünftige Erfindung.", "*folgt einem schwebenden Auge mit konzentriertem Blick.*"},
    SENSE_DEMONS = {"Die Nachbarschaft ist heute ungewöhnlich unterweltlich.", "*hält inne und lauscht einem kaum wahrnehmbaren Nether-Echo.*"},
    DRAIN_MANA = {"Magische Reserven sind eine Frage der Verteilung.", "*zieht einen blauen Lichtfaden in die Handfläche.*"},
    SIPHON_LIFE = {"Ein kleiner Strom genügt, solange er nicht versiegt.", "*hält einen roten Lichtfaden unter gleichmäßigem Zug.*"},
    CURSE_TONGUES = {"Die Aussprache lässt heute zu wünschen übrig.", "*verdreht eine schwebende Silbe zu einer unlesbaren Rune.*"},
    CURSE_ELEMENTS = {"Die Elemente sind heute ungewöhnlich nachtragend.", "*lässt verschiedenfarbige Runen um ein Fluchzeichen kreisen.*"},
    CURSE_SHADOW = {"Ein Schatten erkennt seinesgleichen.", "*zieht einen dunklen Schleier durch ein schwarzes Siegel.*"},
    CURSE_DOOM = {"Der Termin steht. Die Zukunft hat keinen Einspruch eingelegt.", "*zeichnet einen Kreis, der in langsamen Abständen dunkler wird.*"},
    CURSE_EXHAUSTION = {"Die Reisepläne haben gerade eine kleine Verzögerung erhalten.", "*lässt ein schwer wirkendes Fluchzeichen langsam absinken.*"},
    RITUAL_DOOM = {"Bitte keine spontanen Änderungen am Ablauf dieses Rituals.", "*betrachtet den düsteren Kreis mit ungewöhnlichem Ernst.*"},
    DEMONIC_SACRIFICE = {"Manche Pakte verlangen einen endgültigen Preis.", "*senkt den Blick, während ein dämonisches Siegel erlischt.*"},
    SHADOW_WARD = {"Die Nacht bleibt heute vor der Tür.", "*legt einen matten violetten Schutzkreis um die eigene Gestalt.*"},
    CREATE_FIRESTONE = {"Ein tragbarer Funke mit ausgeprägtem Temperament.", "*fasst eine glühende magische Essenz in einen Stein.*"},
    CREATE_SPELLSTONE = {"Eine kleine Reserve gegen große magische Unhöflichkeiten.", "*prüft den klaren Schimmer eines Zaubersteins.*"},
    BANE_OF_HAVOC = {"Das Chaos hat beschlossen, die Gesellschaft zu vergrößern.", "*zieht eine flackernde Verbindung zwischen zwei dunklen Zeichen.*"},
    INCINERATE = {"Die Flamme hat ihren Standpunkt ausführlich genug erklärt.", "*entlässt einen hellen Strom aus gebündeltem Feuer.*"},
    WRACK = {"Die Geduld des Fluches ist leider unerschöpflich.", "*betrachtet eine schleichend dunkler werdende Rune.*"},
    PORTAL_SUMMONING = {"Die Tür ist offen. Der Vermieter ist nicht eingeladen.", "*überprüft die Ränder eines wabernden Portals.*"},
    SPELL_LOCK = {"Dieser Vortrag wird ohne Zugabe beendet.", "*lässt eine angefangene Zauberrune abrupt erlöschen.*"},
    FEL_DOMINATION = {"Die Hierarchie ist jetzt eindeutig. Beschwerden bitte schriftlich.", "*richtet ein gebieterisch flackerndes Siegel auf.*"},
}
for key, lines in pairs(individual) do
    local entry = assert(root.texts[key],key)
    assert(entry.gruppe or entry.ziel,key)
    append(entry.gruppe,lines)
    if entry.ziel then append(entry.ziel,lines) end
end

-- Additional fictional ambient dialogue; %p is the existing demon placeholder.
local ambientVoices = {
    MURMUR = {"Ich habe keinen Pakt mit der Dunkelheit geschlossen. Wir befinden uns noch in Vertragsverhandlungen.", "%p, das ist mein Notizbuch. Nicht dein Speiseplan."},
    DISTURBED = {"Interessant. Der Schatten widerspricht der Lichtquelle.", "*dreht einen versiegelten Folianten um und betrachtet misstrauisch den Einband.*"},
    OUTBURST = {"DAS STAND NICHT IM VERTRAG!", "*schlägt das Zauberbuch zu, als hätte es gerade widersprochen.*"},
    DEMONIC_WHISPER = {"*wispert eine erfundene Beschwörungsformel und wartet auf ein Zeichen.*", "*murmelt %p eine kaum hörbare Folge kehliger Silben zu.*"},
}
for key,lines in pairs(ambientVoices) do append(root.ambient[key],lines) end
append(root.ambient.DEMONIC_SAY, {"Vresh akh'zel. Mor nath.", "Khel'var zhur. Azh neth."})
append(root.ambient.DEMONIC_YELL, {"KHEL'VAR AZH NETH!", "MOR ZHUR'AKH!"})
