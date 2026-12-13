-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Racial warlock RP text variants; other spells use general Texts.lua pools.

local _, addon = ...

addon.localeData.enUS.racial = {
    Gnome = {
        SHADOW_BOLT = {
            ziel = { "The apparatus is calibrated, %s. Commencing shadow bolt.", "*adjusts a tiny rune and hurls a shadow bolt at %s.*" },
            gruppe = { "The measurements begin. Shadow energy, sample one.", "*checks the display of a flickering instrument.*" },
        },
        CORRUPTION = {
            ziel = { "Your decay curve looks promising, %s.", "*mentally records a formula while corrupting %s.*" },
            gruppe = { "I like the decay curve. The term side effect less so.", "*records the gradual discoloration of a rune.*" },
        },
        IMMOLATE = {
            ziel = { "Initiating the thermal reaction, %s.", "*flicks a green spark towards %s.*" },
            gruppe = { "Thermal deviation detected. Eyebrows still present.", "*examines a green flame through a soot-darkened lens.*" },
        },
        FEAR = {
            ziel = { "A practical demonstration of irrational panic, %s!", "*taps a rune-etched instrument and points at %s.*" },
            gruppe = { "The test subject appears dissatisfied with the apparatus.", "*notes an unexpectedly strong reaction in the experimental record.*" },
        },
        DRAIN_LIFE = {
            ziel = { "Life-energy transfer from %s to me. Excellent!", "*studies the dark energy flowing from %s into one hand.*" },
            gruppe = { "The energy balance is positive. For my side of the equation.", "*tracks the red current against a tiny measuring scale.*" },
        },
        CURSE_RECKLESSNESS = {
            ziel = { "Courage is useful, %s. Recklessness yields better experimental data.", "*sketches a tiny curse sigil towards %s.*" },
            gruppe = { "The self-preservation variable has been temporarily removed.", "*crosses out an entry in a tiny experimental chart.*" },
        },
    },
    Human = {
        SHADOW_BOLT = {
            ziel = { "The shadows shall judge you, %s.", "*points steadily at %s and summons darkness.*" },
            gruppe = { "The academy would never have approved this formula.", "*reads a forbidden line and gathers a dark pulse.*" },
        },
        CORRUPTION = {
            ziel = { "Your strength will wither, %s.", "*quietly places an ancient curse of corruption on %s.*" },
            gruppe = { "Forbidden books sometimes have remarkably lasting consequences.", "*closes an old book over a slowly fading seal.*" },
        },
    },
    Orc = {
        SHADOW_BOLT = {
            ziel = { "Power of the Nether! Crush %s!", "*hurls shadow at %s with a harsh battle cry.*" },
            gruppe = { "The Nether's power serves my will, not the reverse.", "*thrusts a fist forward and releases a compact shadow bolt.*" },
        },
        CORRUPTION = {
            ziel = { "Wither, %s. Slowly.", "*clenches a fist and curses %s.*" },
            gruppe = { "Even a fortress falls when its foundations crumble.", "*compresses a dark sign until fine cracks appear.*" },
        },
    },
    Scourge = {
        SHADOW_BOLT = {
            ziel = { "Death and I are acquainted, %s. Now meet the shadows.", "*raises a bony hand and casts darkness at %s.*" },
            gruppe = { "My hands are cold. The result will be too.", "*gathers cold shadowlight between bony fingers.*" },
        },
        CORRUPTION = {
            ziel = { "Your flesh will decay too, %s.", "*draws a cold curse sign before %s.*" },
            gruppe = { "Decay is a science in which I have practical experience.", "*studies a decaying rune with professional interest.*" },
        },
    },
    BloodElf = {
        SHADOW_BOLT = {
            ziel = { "Even darkness can be elegant, %s.", "*shapes a flawless shadow rune and aims it at %s.*" },
            gruppe = { "Even forbidden magic deserves flawless execution.", "*aligns three dark points of light precisely.*" },
        },
        CORRUPTION = {
            ziel = { "Your strength now serves a finer art, %s.", "*traces an elegant corruption sigil before %s.*" },
            gruppe = { "One tiny imperfection can destroy an entire pattern.", "*observes a tiny deviation in an ornate curse sigil.*" },
        },
    },
    Troll = {
        SHADOW_BOLT = {
            ziel = { "The shadows are hungry for you, %s.", "*makes a quick, threatening gesture towards %s.*" },
            gruppe = { "A dark beat even the loa cannot ignore.", "*releases a shadow bolt to a murmured rhythm.*" },
        },
        CORRUPTION = {
            ziel = { "A long, nasty curse for you, %s.", "*grins and traces a curse mark before %s.*" },
            gruppe = { "Some curses dance long after the drum falls silent.", "*lets a curse sigil pulse to a slow melody.*" },
        },
    },
}

-- Distinct imp summoning voices for the six existing racial profiles.
local racial = addon.localeData.enUS.racial
racial.Gnome.SUMMON_IMP = {gruppe={"The Nether's personnel department approved my request.", "*checks a tiny summoning record and raises the eyebrows expectantly.*"}}
racial.Human.SUMMON_IMP = {gruppe={"The final page of the tome was sealed for a reason.", "*carefully opens a sealed page and traces a small circle.*"}}
racial.Orc.SUMMON_IMP = {gruppe={"An imp is small. Its task is not.", "*places a commanding sign on the ground.*"}}
racial.Scourge.SUMMON_IMP = {gruppe={"At last, company that does not complain about cold hands.", "*taps the circle's edge with a bony finger.*"}}
racial.BloodElf.SUMMON_IMP = {gruppe={"A proper entrance, please. Even demons can show composure.", "*adjusts a delicate rune at the edge of the small portal.*"}}
racial.Troll.SUMMON_IMP = {gruppe={"Little spirit, I hope you bring good stories.", "*calls into the Nether with a brief rhythmic tapping.*"}}
