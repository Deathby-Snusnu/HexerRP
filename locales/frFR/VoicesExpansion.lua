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
append(root.texts.SOULSTONE.ziel, { "Au cas où l'avenir déciderait d'être impoli.", "*tient prudemment une pierre sombre entre deux doigts.*" })
append(root.texts.FEAR.gruppe, { "La peur était déjà là. Je n'ai fait que la présenter.", "*murmure une syllabe qui fait reculer jusqu'aux ombres.*" })
append(root.ambient.MURMUR, { "J'ai dit non. Combien de fois faut-il le répéter en démoniaque ?", "*lance un regard sévère vers un coin apparemment vide.*" })
append(root.ambient.DEMONIC_WHISPER, { "*murmure que son diablotin réclame des vacances.*", "*murmure une suite de syllabes rauques inventées dans les ombres.*" })
append(root.ambient.DISTURBED, { "Ce n'était pas une malédiction. Juste une demande ferme.", "*examine avec méfiance le sceau gravé sur une petite pierre.*" })

-- Distinct original speech and actions for every existing general key.
local individual = {
    SHADOW_BOLT = {"La nuit dispose aujourd'hui d'un service de livraison.", "*condense une ombre en sphère vacillante.*"},
    IMMOLATE = {"La théorie était froide. Le résultat est nettement plus chaud.", "*fait jaillir une étincelle verte.*"},
    CORRUPTION = {"Tout ce qui croît lentement n'est pas une plante.", "*observe une rune sombre dont les contours s'étendent lentement.*"},
    CURSE_WEAKNESS = {"La force est manifestement une qualité passagère.", "*laisse un signe maudit terne s'affaisser.*"},
    CURSE_RECKLESSNESS = {"La prudence a été rayée du programme du jour.", "*déséquilibre une rune noire.*"},
    OMEN_AGONY = {"Les prévisions sont défavorables. Pour les autres.", "*trace un présage qui pulse lentement.*"},
    CURSE_AGONY = {"Le temps achèvera le reste de mon travail.", "*fait luire un cercle sombre à intervalles irréguliers.*"},
    FEAR = {"L'imagination est un instrument remarquablement hostile.", "*ouvre la main et libère une ombre tremblante.*"},
    LIFE_TAP = {"Ma comptabilité personnelle n'a aucune réserve aujourd'hui.", "*tient une étincelle rouge près de sa poitrine.*"},
    DRAIN_LIFE = {"Le bilan évolue en ma faveur.", "*recueille un courant rouge dans sa paume ouverte.*"},
    DRAIN_SOUL = {"Un fragment plein de questions auxquelles nul ne veut répondre.", "*observe une lueur fugace dans le fragment d'âme.*"},
    LIFE_FUNNEL = {"%p, aujourd'hui nous partageons plus qu'une mauvaise compagnie.", "*dirige un courant rouge vers son démon.*"},
    SOUL_FIRE = {"Un feu que même l'ombre prend au sérieux.", "*tient une flamme dense et pulsante entre ses mains.*"},
    HEALTHSTONE = {"Une petite précaution à la notice douteuse.", "*examine la lueur verte d'une pierre fraîchement formée.*"},
    SOULSTONE = {"L'avenir reçoit une objection sous forme de cristal.", "*entoure un cristal pulsant de ses mains.*"},
    DEMON_ARMOR = {"L'armure a du caractère. Hélas, plutôt mauvais.", "*trace des signes protecteurs sombres sur ses épaules.*"},
    FEL_ARMOR = {"Le Néant a un code vestimentaire remarquablement permissif.", "*observe des runes vertes se poser sur sa robe.*"},
    SOUL_LINK = {"Responsabilité partagée. Le démon lit encore les petits caractères.", "*examine le fil sombre reliant le compagnon.*"},
    DARK_PACT = {"Le service des contrats du Néant fait encore des heures supplémentaires.", "*tire un courant violet d'un sceau vacillant.*"},
    SUMMON_IMP = {"Donne d'abord ton nom, puis dépose tes réclamations.", "*regarde avec attente un minuscule cercle vert.*"},
    SUMMON_VOIDWALKER = {"Grand, silencieux, fiable. L'inverse de mon diablotin.", "*attend qu'une lourde silhouette bleue émerge du cercle.*"},
    SUMMON_SUCCUBUS = {"Nous avions parlé de professionnalisme. Tu te souviens ?", "*hausse un sourcil sceptique tandis qu'un sceau violet s'illumine.*"},
    SUMMON_FELHUNTER = {"De la magie au petit déjeuner. Pas mon grimoire, s'il te plaît.", "*rapproche prudemment le grimoire de sa poitrine.*"},
    SUMMON_INFERNAL = {"La livraison du Néant est un peu plus volumineuse que prévu.", "*lève les yeux tandis que des braises vertes éclairent le cercle.*"},
    RITUAL_SUMMONING = {"Tout le monde est arrivé ? Je préfère compter deux fois.", "*vérifie les contours lumineux du cercle d'invocation.*"},
    UNENDING_BREATH = {"La question de l'air est provisoirement réglée.", "*observe une bulle flottante de lumière pâle.*"},
    DETECT_INVISIBILITY = {"L'invisibilité n'est pas un alibi convaincant.", "*laisse une lueur violette traverser ses yeux.*"},
    SEARING_PAIN = {"La réponse du jour est désagréablement claire.", "*libère une brève poussée de flammes éclatantes.*"},
    RAIN_OF_FIRE = {"Les prévisions météo ont été révisées par les démons.", "*lève les mains sous une pluie d'étincelles vertes.*"},
    HELLFIRE = {"Les environs sont officiellement trop chauds.", "*se tient dans un anneau de feu gangrené.*"},
    CONFLAGRATE = {"La braise a perdu patience.", "*fait soudainement bondir une flamme existante.*"},
    SHADOWBURN = {"Une dernière ombre avant le retour de la lumière.", "*chasse une étincelle sombre et froide.*"},
    DEATH_COIL = {"La mort envoie parfois un message très urgent.", "*libère un tourbillon vert spectral.*"},
    HOWL_OF_TERROR = {"Ce n'était pas une répétition de chant.", "*émet un son dont l'écho se brise en ombres.*"},
    BANISH = {"Les heures de visite sont terminées pour cet invité.", "*enferme un scintillement étranger dans un cercle de bannissement.*"},
    ENSLAVE_DEMON = {"Les négociations sont terminées. Les runes ont tranché.", "*maintient un lourd sceau démoniaque immobile dans l'air.*"},
    EYE_OF_KILROGG = {"La recherche à distance. Enfin une invention raisonnable.", "*suit un œil flottant d'un regard concentré.*"},
    SENSE_DEMONS = {"Le voisinage est inhabituellement infernal aujourd'hui.", "*s'immobilise et écoute un faible écho du Néant.*"},
    DRAIN_MANA = {"Les réserves magiques sont une question de répartition.", "*attire un fil bleu dans sa paume.*"},
    SIPHON_LIFE = {"Un petit courant suffit tant qu'il ne tarit pas.", "*maintient un fil rouge sous une tension régulière.*"},
    CURSE_TONGUES = {"La prononciation laisse à désirer aujourd'hui.", "*tord une syllabe flottante en rune illisible.*"},
    CURSE_ELEMENTS = {"Les éléments sont inhabituellement rancuniers aujourd'hui.", "*fait tourner des runes multicolores autour d'un signe maudit.*"},
    CURSE_SHADOW = {"Une ombre reconnaît ses semblables.", "*tire un voile sombre à travers un sceau noir.*"},
    CURSE_DOOM = {"Le rendez-vous est fixé. L'avenir n'a formulé aucune objection.", "*trace un cercle qui s'assombrit lentement par intervalles.*"},
    CURSE_EXHAUSTION = {"Les projets de voyage viennent de subir un léger retard.", "*laisse descendre lentement un signe maudit pesant.*"},
    RITUAL_DOOM = {"Pas de modification spontanée au déroulement de ce rituel, merci.", "*contemple le cercle sinistre avec un sérieux inhabituel.*"},
    DEMONIC_SACRIFICE = {"Certains pactes exigent un prix définitif.", "*baisse les yeux tandis qu'un sceau démoniaque s'éteint.*"},
    SHADOW_WARD = {"La nuit reste aujourd'hui devant la porte.", "*place un cercle protecteur violet autour de sa silhouette.*"},
    CREATE_FIRESTONE = {"Une étincelle portative au tempérament bien marqué.", "*enferme une essence magique rougeoyante dans une pierre.*"},
    CREATE_SPELLSTONE = {"Une petite réserve contre les grandes impolitesses magiques.", "*examine la lueur limpide d'une pierre de sort.*"},
    BANE_OF_HAVOC = {"Le chaos a décidé d'agrandir la compagnie.", "*trace un lien vacillant entre deux signes sombres.*"},
    INCINERATE = {"La flamme a suffisamment expliqué son point de vue.", "*libère un courant lumineux de feu concentré.*"},
    WRACK = {"La patience de la malédiction est hélas inépuisable.", "*observe une rune qui s'assombrit progressivement.*"},
    PORTAL_SUMMONING = {"La porte est ouverte. Le propriétaire n'est pas invité.", "*examine les bords d'un portail ondoyant.*"},
    SPELL_LOCK = {"Cette conférence se termine sans rappel.", "*éteint brusquement une rune de sort inachevée.*"},
    FEL_DOMINATION = {"La hiérarchie est désormais claire. Réclamations par écrit, merci.", "*dresse un sceau vacillant et impérieux.*"},
}
for key, lines in pairs(individual) do
    local entry = assert(root.texts[key],key)
    assert(entry.gruppe or entry.ziel,key)
    append(entry.gruppe,lines)
    if entry.ziel then append(entry.ziel,lines) end
end

-- Additional fictional ambient dialogue; %p is the existing demon placeholder.
local ambientVoices = {
    MURMUR = {"Je n'ai conclu aucun pacte avec les ténèbres. Nous négocions encore le contrat.", "%p, c'est mon carnet. Pas ton menu."},
    DISTURBED = {"Intéressant. L'ombre contredit la source lumineuse.", "*retourne un volume scellé et examine sa couverture avec méfiance.*"},
    OUTBURST = {"CE N'ÉTAIT PAS DANS LE CONTRAT !", "*referme brusquement le grimoire comme s'il venait de protester.*"},
    DEMONIC_WHISPER = {"*murmure une incantation inventée et attend un signe.*", "*murmure à %p une suite de syllabes gutturales à peine audible.*"},
}
for key,lines in pairs(ambientVoices) do append(root.ambient[key],lines) end
append(root.ambient.DEMONIC_SAY, {"Vresh akh'zel. Mor nath.", "Khel'var zhur. Azh neth."})
append(root.ambient.DEMONIC_YELL, {"KHEL'VAR AZH NETH!", "MOR ZHUR'AKH!"})
