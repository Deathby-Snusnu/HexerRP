-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.frFR
local function append(pool, additions)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
end
append(root.texts.SUMMON_IMP.gruppe, { "Tu as une tâche, pas un contrat avec ma patience.", "*trace un petit cercle du bout de sa botte et examine le diablotin.*" })
append(root.texts.SUMMON_VOIDWALKER.gruppe, { "Reste entre moi et les ennuis. C'est ta spécialité.", "*trace un sceau sombre d'où émerge une lourde silhouette.*" })
append(root.texts.CORRUPTION.gruppe, { "Certaines dettes deviennent pénibles avec le temps.", "*frotte le pouce contre ses doigts tandis qu'une poussière noire s'envole.*" })
append(root.texts.SOULSTONE.gruppe, { "Au cas où l'avenir déciderait d'être impoli.", "*tient prudemment une pierre sombre entre deux doigts.*" })
append(root.texts.FEAR.gruppe, { "La peur était déjà là. Je n'ai fait que la présenter.", "*murmure une syllabe qui fait reculer jusqu'aux ombres.*" })
append(root.ambient.MURMUR, { "J'ai dit non. Combien de fois faut-il le répéter en démoniaque ?", "*lance un regard sévère vers un coin apparemment vide.*" })
append(root.ambient.DEMONIC_WHISPER, { "La traduction est claire : mon diablotin réclame des vacances.", "*murmure une suite de syllabes rauques inventées dans les ombres.*" })
append(root.ambient.DISTURBED, { "Ce n'était pas une malédiction. Juste une demande ferme.", "*examine avec méfiance le sceau gravé sur une petite pierre.*" })
