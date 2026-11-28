-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.enUS
local function append(pool, additions)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
end
append(root.texts.SUMMON_IMP.gruppe, { "You get a task, not a contract for my patience.", "*draws a small circle with a boot and eyes the imp warily.*" })
append(root.texts.SUMMON_VOIDWALKER.gruppe, { "Stay between me and trouble. That's your specialty.", "*traces a dark seal from which a heavy shape emerges.*" })
append(root.texts.CORRUPTION.gruppe, { "Some debts only become unpleasant with time.", "*rubs thumb and finger together until dark dust drifts away.*" })
append(root.texts.SOULSTONE.gruppe, { "Just in case the future decides to be rude.", "*holds a darkly glowing stone carefully between two fingers.*" })
append(root.texts.FEAR.gruppe, { "The fear was already there. I merely introduced it.", "*whispers a syllable from which even the shadows recoil.*" })
append(root.ambient.MURMUR, { "I said no. How often must I repeat that in demonic?", "*glares into a corner that appears to be empty.*" })
append(root.ambient.DEMONIC_WHISPER, { "The translation is clear: my imp demands more vacation.", "*whispers a sequence of invented, harsh syllables into the shadows.*" })
append(root.ambient.DISTURBED, { "That wasn't a curse. That was a firm request.", "*inspects the seal on a small stone with suspicion.*" })
