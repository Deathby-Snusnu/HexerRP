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
append(root.texts.SOULSTONE.gruppe, { "Nur für den Fall, dass die Zukunft unhöflich wird.", "*hält einen dunkel schimmernden Stein behutsam zwischen zwei Fingern.*" })
append(root.texts.FEAR.gruppe, { "Die Furcht war schon da. Ich habe sie nur vorgestellt.", "*flüstert eine Silbe, vor der selbst die Schatten zurückweichen.*" })
append(root.ambient.MURMUR, { "Ich habe Nein gesagt. Wie oft muss ich das noch in Dämonisch wiederholen?", "*blickt streng in eine Ecke, in der offenbar niemand steht.*" })
append(root.ambient.DEMONIC_WHISPER, { "Die Übersetzung ist eindeutig: Mein Wichtel fordert mehr Urlaub.", "*flüstert eine Folge erfundener, rauer Silben in den Schatten.*" })
append(root.ambient.DISTURBED, { "Das war kein Fluch. Das war eine deutliche Bitte.", "*prüft misstrauisch das Siegel auf einem kleinen Stein.*" })
