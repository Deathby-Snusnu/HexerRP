-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...

-- A missing/invalid setting keeps the historical personal-first behavior.
function addon.GetPersonalTextChance()
    local chance = type(addon.db) == "table" and addon.db.personalTextChance
    if type(chance) ~= "number" or chance ~= chance or chance < 0 or chance > 100
        or chance ~= math.floor(chance) then return 100 end
    return chance
end

-- Selection only: never send chat, bypass a gate or change a pool.
-- In mixed mode, an unavailable preferred source falls back to the other.
function addon.SelectPersonalOrStandard(personal, standard)
    local chance = addon.GetPersonalTextChance()
    if chance == 0 then return standard() end
    if chance == 100 or math.random(100) <= chance then
        local line = personal()
        if line then return line end
        return standard()
    end
    local line = standard()
    if line then return line end
    return personal()
end

-- Multiword command leaves existing custom PERSONAL keys callable.
function addon.HandlePersonalChanceCommand(command, argument, slash)
    if command ~= "personal" then return false end
    local op, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    if op:lower() ~= "chance" then return false end
    if type(addon.db) ~= "table" then return true end
    local L = addon.Console.L
    if value ~= "" then
        local chance = tonumber(value)
        if not chance or chance ~= chance or chance < 0 or chance > 100
            or chance ~= math.floor(chance) then
            addon.Notify(L("Benutzung: ", "Usage: ", "Utilisation : ") .. slash .. " personal chance 0-100", "error")
            return true
        end
        addon.db.personalTextChance = chance
    end
    addon.Notify(string.format(L("Persönliche Textpriorität: %d%%", "Personal text priority: %d%%",
        "Priorité des textes personnels : %d%%"), addon.GetPersonalTextChance()))
    return true
end



-- Optional locale-specific, per-character overrides. Do not initialize,
-- migrate or delete stored maps: missing/malformed values simply fall back.
function addon.GetLocalizedPersonalTexts()
    local db = addon.db
    if type(db) ~= "table" or type(db.personalTextsByLocale) ~= "table" then return nil end
    local lang = addon.GetOutputLanguage and addon.GetOutputLanguage() or db.outputLanguage
    if lang ~= "deDE" and lang ~= "enUS" and lang ~= "frFR" then lang = "deDE" end
    local pools = db.personalTextsByLocale[lang]
    if type(pools) == "table" then return pools end
end

function addon.GetPersonalTextKeys()
    local result = {}
    local function collect(pools)
        if type(pools) ~= "table" then return end
        for key, pool in pairs(pools) do
            if type(key) == "string" and key:match("^[A-Z][A-Z0-9_]*$") and type(pool) == "table" then
                result[key] = true
            end
        end
    end
    collect(addon.db and addon.db.personalTexts)
    collect(addon.GetLocalizedPersonalTexts())
    return result
end

local function readableName(value)
    if type(issecretvalue) == "function" and issecretvalue(value) then return nil end
    if type(value) == "string" and value ~= "" and not value:find("[%c|]") then return value end
end

-- Validate each localized line before random selection. Legacy class pools
-- keep their established rendering and routing unchanged.
local function choosePersonalLine(pool, target, pet)
    if type(pool) ~= "table" then return nil end
    target, pet = readableName(target), readableName(pet)
    local valid = {}
    local function choose(lines, name)
        if type(lines) ~= "table" then return nil end
        valid = {}
        for _, line in ipairs(lines) do
            if type(line) == "string" and not line:find("[%c|]") then
                local missing = false
                local value = line:gsub("%%([%%a-zA-Z])", function(token)
                    if token == "%" then return "%" end
                    if token == "s" and name then return name end
                    if token == "p" and pet then return pet end
                    missing = true
                    return ""
                end)
                local first, last = value:sub(1,1) == "*", value:sub(-1) == "*"
                local payload = first and last and value:sub(2,-2) or value
                payload = payload:match("^%s*(.-)%s*$")
                if not missing and first == last and payload ~= "" and (first and #payload or #value) <= 255
                    and not value:find("[%c|]") and payload:sub(1,1) ~= "/" then
                    valid[#valid+1] = value
                end
            end
        end
        if #valid > 0 then return valid[math.random(#valid)] end
    end
    return choose(pool, target) or (target and choose(pool.ziel, target))
        or choose(pool.gruppe, target) or choose(pool.ziel, target)
end

function addon.GetLocalizedPersonalText(key, target, pet)
    local pools = addon.GetLocalizedPersonalTexts()
    return pools and choosePersonalLine(pools[key], target, pet) or nil
end

-- Protected WoW clients may return secret strings for unit names.
-- Use a safe placeholder before comparison or text interpolation.
local function SafeUnitName(unit)
    local name = UnitName(unit)
    if type(issecretvalue) == "function" and issecretvalue(name) then
        local placeholders = {
            deDE = { pet = "Euer Begleiter", player = "Ihr", target = "das Ziel" },
            enUS = { pet = "your companion", player = "you", target = "the target" },
            frFR = { pet = "votre compagnon", player = "vous", target = "la cible" },
        }
        local names = placeholders[addon.GetOutputLanguage()] or placeholders.deDE
        return names[unit] or names.target
    end
    return name
end


local SELF_ONLY = {
    LIFE_TAP=true, DARK_PACT=true, DEMON_ARMOR=true, FEL_ARMOR=true,
    DEMON_SKIN=true, AMPLIFY_CURSE=true,
    SOUL_LINK=true, UNENDING_BREATH=true, DETECT_INVISIBILITY=true,
    SUMMON_IMP=true, SUMMON_VOIDWALKER=true, SUMMON_SUCCUBUS=true,
    SUMMON_FELHUNTER=true, SUMMON_INFERNAL=true, RITUAL_SUMMONING=true,
}
local FRIENDLY_OR_SELF = { HEALTHSTONE=true, SOULSTONE=true }
local DEMON_ONLY = { LIFE_FUNNEL=true }

-- Target categories only for the new action keys; old keys are unchanged.
local EXTRA_TARGET_MODES = {
    SEARING_PAIN = "E",
    CONFLAGRATE = "E",
    SHADOWBURN = "E",
    DEATH_COIL = "E",
    BANISH = "E",
    ENSLAVE_DEMON = "E",
    DRAIN_MANA = "E",
    SIPHON_LIFE = "E",
    CURSE_TONGUES = "E",
    CURSE_ELEMENTS = "E",
    CURSE_SHADOW = "E",
    CURSE_DOOM = "E",
    CURSE_EXHAUSTION = "E",
    BANE_OF_HAVOC = "E",
    INCINERATE = "E",
    WRACK = "E",
    SPELL_LOCK = "E",
    RAIN_OF_FIRE = "S",
    HELLFIRE = "S",
    HOWL_OF_TERROR = "S",
    EYE_OF_KILROGG = "S",
    SENSE_DEMONS = "S",
    RITUAL_DOOM = "S",
    DEMONIC_SACRIFICE = "S",
    SHADOW_WARD = "S",
    CREATE_FIRESTONE = "S",
    CREATE_SPELLSTONE = "S",
    PORTAL_SUMMONING = "S",
    FEL_DOMINATION = "S",
}

local function ResolveTargetName(key)
    local mode = EXTRA_TARGET_MODES[key]
    if mode == "S" then return nil end
    if mode == "E" then
        if UnitExists("target") and type(UnitCanAttack) == "function"
            and UnitCanAttack("player", "target") then
            return SafeUnitName("target")
        end
        return nil
    end
    if SELF_ONLY[key] or DEMON_ONLY[key] then return nil end
    if FRIENDLY_OR_SELF[key] then
        if UnitExists("target") and UnitCanAssist("player", "target") then return SafeUnitName("target") end
        return SafeUnitName("player")
    end
    if UnitExists("target") then return SafeUnitName("target") end
end

function addon.GetDemonName()
    return UnitExists("pet") and SafeUnitName("pet") or nil
end

local function ChooseArray(pool, targetName, demonName)
    if type(pool) ~= "table" or #pool == 0 then return nil end
    local usable = {}
    for _, text in ipairs(pool) do
        if type(text) == "string" and text ~= "" then
            local needsTarget = text:find("%s",1,true) ~= nil
            local needsPet = text:find("%p",1,true) ~= nil
            if (not needsTarget or targetName) and (not needsPet or demonName) then
                usable[#usable+1] = text
            end
        end
    end
    if #usable == 0 then return nil end
    local text = usable[math.random(#usable)]
    if targetName then text = text:gsub("%%s", function() return targetName end) end
    if demonName then text = text:gsub("%%p", function() return demonName end) end
    return text
end

function addon.ChooseText(pool, targetName, demonName)
    if type(pool) ~= "table" then return nil end
    if #pool > 0 then return ChooseArray(pool, targetName, demonName) end
    if targetName then
        local text = ChooseArray(pool.ziel, targetName, demonName)
        if text then return text end
    end
    local text = ChooseArray(pool.gruppe, targetName, demonName)
    if text then return text end
    return ChooseArray(pool.ziel, targetName, demonName)
end

function addon.BuildText(key)
    local targetName = ResolveTargetName(key)
    local demonName = addon.GetDemonName()
    if DEMON_ONLY[key] and not demonName then return nil end
    local function personalText()
        local localized = addon.GetLocalizedPersonalText(key, targetName, demonName)
        if localized then return localized end
        local personal = addon.db.personalTexts[key]
        if personal then
            local text = addon.ChooseText(personal, targetName, demonName)
            if text then return text end
        end
    end
    local function standardText()
        local race = addon.GetPlayerRaceToken and addon.GetPlayerRaceToken() or select(2, UnitRace("player"))
        -- The standard branch retains the existing optional MusicRP gate.
        if addon.ChooseMusicText then
            local musicText = addon.ChooseMusicText(key, targetName, demonName, race)
            if musicText then return musicText end
        end
        -- UnitRace returns Scourge for Forsaken/Undead on classic clients.
        -- Racial texts override only their defined spells; every missing or
        -- currently unusable pool falls back to the general warlock texts.
        local lang = addon.GetOutputLanguage()
        local useRacialText = math.random(100) <= (addon.db and addon.db.racialTextChance or 40)
        for _, selection in ipairs({
            {lang, "racial", race},
            {lang, "texts", nil},
            {"deDE", "racial", race},
            {"deDE", "texts", nil},
        }) do
            local pool
            if selection[2] == "racial" and not useRacialText then
                pool = nil
            elseif selection[2] == "racial" then
                pool = addon.GetLocalePoolExact(selection[1], selection[2], selection[3], key)
            else
                pool = addon.GetLocalePoolExact(selection[1], selection[2], key)
            end
            local text = addon.ChooseText(pool, targetName, demonName)
            if text then return text end
        end
        return nil
    end
    return addon.SelectPersonalOrStandard(personalText, standardText)
end
