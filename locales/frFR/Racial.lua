-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Racial warlock RP text variants; other spells use general Texts.lua pools.

local _, addon = ...

addon.localeData.frFR.racial = {
    Gnome = {
        SHADOW_BOLT = {
            ziel = { "Appareil calibre, %s. Lancement du trait de l'ombre.", "*ajuste une petite rune et projette un trait de l'ombre sur %s.*" },
            gruppe = { "Début des mesures. Énergie d'ombre, échantillon un.", "*vérifie l'affichage d'un instrument vacillant.*" },
        },
        CORRUPTION = {
            ziel = { "Votre courbe de decomposition promet beaucoup, %s.", "*memorise une formule tout en corrompant %s.*" },
            gruppe = { "La courbe de décomposition me plaît. Le terme effet secondaire moins.", "*note la décoloration progressive d'une rune.*" },
        },
        IMMOLATE = {
            ziel = { "Reaction thermique en cours, %s.", "*projette une etincelle verdatre vers %s.*" },
            gruppe = { "Écart thermique détecté. Sourcils toujours présents.", "*observe une flamme verte à travers une lentille noircie.*" },
        },
        FEAR = {
            ziel = { "Petite demonstration de panique irrationnelle, %s !", "*tapote un instrument grave de runes et designe %s.*" },
            gruppe = { "Le sujet semble mécontent du dispositif expérimental.", "*note une réaction étonnamment forte dans le protocole.*" },
        },
        DRAIN_LIFE = {
            ziel = { "Transfert de vie de %s vers moi. Excellent !", "*observe l'energie sombre qui passe de %s a sa main.*" },
            gruppe = { "Le bilan énergétique est positif. De mon côté de l'équation.", "*suit le courant rouge à l'aide d'une petite échelle graduée.*" },
        },
        CURSE_RECKLESSNESS = {
            ziel = { "Le courage est utile, %s. La temerite est plus instructive.", "*trace un minuscule symbole de malediction vers %s.*" },
            gruppe = { "La variable de préservation de soi a été temporairement supprimée.", "*raye une entrée d'un minuscule tableau expérimental.*" },
        },
    },
    Human = {
        SHADOW_BOLT = {
            ziel = { "Les ombres vous jugeront, %s.", "*designe %s et invoque les tenebres.*" },
            gruppe = { "L'académie n'aurait jamais approuvé cette formule.", "*lit une ligne interdite et concentre une impulsion sombre.*" },
        },
        CORRUPTION = {
            ziel = { "Votre force se fletrira, %s.", "*lance a voix basse une ancienne malediction sur %s.*" },
            gruppe = { "Les livres interdits ont parfois des conséquences fort durables.", "*referme un vieux livre sur un sceau qui pâlit lentement.*" },
        },
    },
    Orc = {
        SHADOW_BOLT = {
            ziel = { "Puissance du Neant ! Ecrase %s !", "*projette une ombre sur %s dans un cri de guerre.*" },
            gruppe = { "La puissance du Néant sert ma volonté, non l'inverse.", "*projette le poing en avant et libère un trait d'ombre compact.*" },
        },
        CORRUPTION = {
            ziel = { "Deperissez, %s. Lentement.", "*serre le poing et maudit %s.*" },
            gruppe = { "Même une forteresse tombe lorsque ses fondations s'effritent.", "*comprime un signe sombre jusqu'à l'apparition de fines fissures.*" },
        },
    },
    Scourge = {
        SHADOW_BOLT = {
            ziel = { "Je connais deja la mort, %s. Voici les ombres.", "*leve une main osseuse et projette les tenebres sur %s.*" },
            gruppe = { "Mes mains sont froides. Le résultat le sera aussi.", "*rassemble une lumière d'ombre froide entre ses doigts osseux.*" },
        },
        CORRUPTION = {
            ziel = { "Votre chair se decomposera aussi, %s.", "*trace une marque maudite devant %s.*" },
            gruppe = { "La décomposition est une science dont j'ai l'expérience pratique.", "*observe une rune qui se décompose avec un intérêt professionnel.*" },
        },
    },
    BloodElf = {
        SHADOW_BOLT = {
            ziel = { "Meme les tenebres peuvent etre elegantes, %s.", "*forme une rune d'ombre parfaite et la dirige vers %s.*" },
            gruppe = { "Même la magie interdite mérite une exécution impeccable.", "*aligne précisément trois points de lumière sombre.*" },
        },
        CORRUPTION = {
            ziel = { "Votre force sert maintenant un art plus raffine, %s.", "*dessine une rune de corruption devant %s.*" },
            gruppe = { "Une imperfection minuscule peut détruire un motif entier.", "*observe un léger écart dans un signe maudit ouvragé.*" },
        },
    },
    Troll = {
        SHADOW_BOLT = {
            ziel = { "Les ombres ont faim de vous, %s.", "*fait un geste vif et menacant vers %s.*" },
            gruppe = { "Un rythme sombre que même les loas ne peuvent ignorer.", "*libère un trait d'ombre au rythme d'une cadence murmurée.*" },
        },
        CORRUPTION = {
            ziel = { "Une longue et vilaine malediction pour vous, %s.", "*sourit et trace un signe maudit devant %s.*" },
            gruppe = { "Certaines malédictions dansent longtemps après le silence du tambour.", "*fait pulser un signe maudit au rythme d'une mélodie lente.*" },
        },
    },
}

-- Distinct imp summoning voices for the six existing racial profiles.
local racial = addon.localeData.frFR.racial
racial.Gnome.SUMMON_IMP = {gruppe={"Le service du personnel du Néant a approuvé ma demande.", "*vérifie un minuscule protocole d'invocation et hausse les sourcils avec attente.*"}}
racial.Human.SUMMON_IMP = {gruppe={"La dernière page du volume était scellée pour une raison.", "*ouvre prudemment une page scellée et trace un petit cercle.*"}}
racial.Orc.SUMMON_IMP = {gruppe={"Un diablotin est petit. Sa mission ne l'est pas.", "*pose un signe impérieux au sol.*"}}
racial.Scourge.SUMMON_IMP = {gruppe={"Enfin une compagnie qui ne se plaint pas des mains froides.", "*tapote le bord du cercle d'un doigt osseux.*"}}
racial.BloodElf.SUMMON_IMP = {gruppe={"Une entrée convenable, s'il te plaît. Même les démons peuvent garder leur maintien.", "*corrige une fine rune au bord du petit portail.*"}}
racial.Troll.SUMMON_IMP = {gruppe={"Petit esprit, j'espère que tu apportes de bonnes histoires.", "*appelle le Néant par un bref tapotement rythmé.*"}}
