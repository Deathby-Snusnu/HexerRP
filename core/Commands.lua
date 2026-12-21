-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local L = addon.Console.L

-- Dynamic text-key listing, including keys added through RP Text Studio.
-- "list": usable for this character; "list racial": racial keys for this race;
-- "list all": all races/classes, with source labels.
local function ShowDynamicList(mode, kind)
    if mode ~= "" and mode ~= "racial" and mode ~= "all" then
        addon.Notify(L("Benutzung: /", "Usage: /", "Utilisation : /") .. kind .. " list [racial|all]")
        return
    end
    local race = addon.GetPlayerRaceToken and addon.GetPlayerRaceToken() or select(2, UnitRace("player"))
    local _, class = UnitClass("player")
    local found = {}
    local function Add(key, source)
        if type(key) ~= "string" then return end
        if not found[key] then found[key] = {} end
        found[key][source] = true
    end
    local function Flat(pool, source)
        if type(pool) ~= "table" then return end
        for key, val in pairs(pool) do
            if type(val) == "table" then Add(key, source) end
        end
    end
    local function Racial(pool, source)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for raceKey, values in pairs(pool) do Flat(values, source .. ":" .. raceKey) end
        else
            Flat(pool[race], source .. ":" .. tostring(race))
        end
    end
    local function Class(pool, source)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for classKey, values in pairs(pool) do Flat(values, source .. ":" .. classKey) end
        else
            Flat(pool[class], source .. ":" .. tostring(class))
        end
    end
    local function RaceClass(pool)
        if type(pool) ~= "table" then return end
        if mode == "all" then
            for raceKey, classes in pairs(pool) do
                for classKey, values in pairs(classes) do
                    Flat(values, L("Rasse+Klasse:", "Race+Class:", "Race+Classe :") .. raceKey .. "/" .. classKey)
                end
            end
        else
            local classes = pool[race]
            if type(classes) == "table" then Flat(classes[class], L("Rasse+Klasse:", "Race+Class:", "Race+Classe :") .. tostring(race) .. "/" .. tostring(class)) end
        end
    end
    local lang = addon.GetOutputLanguage and addon.GetOutputLanguage() or "deDE"
    for _, locale in ipairs({lang, "deDE"}) do
        local data = addon.localeData and addon.localeData[locale]
        if type(data) == "table" then
            if mode ~= "racial" then
                if kind == "prp" then
                    for _, tableName in ipairs({"Blessings", "Auras", "Seals", "Abilities"}) do Flat(data[tableName], tableName) end
                    if type(data.GreaterBlessings) == "table" then
                        for key, val in pairs(data.GreaterBlessings) do
                            if type(val) == "table" then Add("GREATER_" .. key, "GreaterBlessings") end
                        end
                    end
                elseif kind == "rc" then
                    Flat(data.generalTexts, L("Allgemein", "General", "Général"))
                    Class(data.classTexts, L("Klasse", "Class", "Classe"))
                    RaceClass(data.raceClassTexts)
                else
                    Flat(data.texts, L("Allgemein", "General", "Général"))
                end
            end
            if kind == "prp" then Racial(data.Racial, L("Rasse", "Race", "Race"))
            elseif kind == "rc" then Racial(data.raceTexts, L("Rasse", "Race", "Race"))
            else Racial(data.racial, L("Rasse", "Race", "Race")) end
        end
    end
    if mode ~= "racial" and type(addon.db) == "table" then Flat(addon.db.personalTexts, L("Persönlich", "Personal", "Personnel")) end
    if mode ~= "racial" and addon.GetLocalizedPersonalTexts then Flat(addon.GetLocalizedPersonalTexts(), L("Persönlich", "Personal", "Personnel")) end
    local keys = {}
    for key in pairs(found) do keys[#keys + 1] = key end
    table.sort(keys)
    addon.Notify(L("Textschlüssel (", "Text keys (", "Clés de texte (") .. (mode == "" and L("aktuell", "current", "actuel") or mode) .. "): " .. #keys)
    if #keys == 0 then addon.Notify(L("Keine passenden Textschlüssel gefunden.", "No matching text keys found.", "Aucune clé de texte correspondante.")) end
    for _, key in ipairs(keys) do
        if mode == "all" then
            local sources = {}
            for source in pairs(found[key]) do sources[#sources + 1] = source end
            table.sort(sources)
            addon.Notify(key .. " [" .. table.concat(sources, ", ") .. "]")
        else
            addon.Notify(key)
        end
    end
end

local function ShowHelp()
    addon.Notify(L("HexerRP Befehle:", "HexerRP commands:", "Commandes HexerRP :"))
    addon.CommandHelp("/wrp")
    addon.Notify("/wrp personal chance [0-100]")
    addon.Notify("/wrp help | /wrp list [racial|all] | /wrp status")
    addon.Notify(L("/wrp <schlüssel>", "/wrp <key>", "/wrp <clé>"))
    addon.Notify("/wrp language deDE|enUS|frFR")
    addon.Notify("/wrp channel AUTO|SAY|YELL|EMOTE|PARTY|RAID|INSTANCE_CHAT")
    addon.Notify("/wrp chance 0-100 | /wrp cooldown 0-3600")
    addon.Notify("/wrp music on|off|status|chance 0-100")
    addon.Notify("/wrp ambient on|off")
    addon.Notify("/wrp ambient test murmur|disturbed|outburst|demonic")
    addon.Notify("/wrp ambient chance 0-100")
    addon.Notify("/wrp ambient interval MIN MAX")
    addon.Notify("/wrp ambient combat on|off")
    addon.Notify(L("Ambient-Timer merkt Texte vor; Ausgabe bei der nächsten /wrp Aktion.", "Ambient timer queues texts; output on the next /wrp action.", "Le minuteur met les textes en attente ; sortie à la prochaine action /wrp."))
end

local function SetLanguage(argument)
    local aliases = {
        de = "deDE",
        dede = "deDE",
        en = "enUS",
        enus = "enUS",
        fr = "frFR",
        frfr = "frFR",
    }
    local language = aliases[(argument or ""):lower()] or argument
    if not addon.outputLanguages[language] then
        addon.Notify(L("Sprachen: deDE, enUS, frFR", "Languages: deDE, enUS, frFR", "Langues : deDE, enUS, frFR"))
        return
    end

    local ok = addon.SetOutputLanguage(language)
    if ok then
        addon.Notify(L("Ausgabesprache: ", "Output language: ", "Langue de sortie : ") .. language)
    else
        addon.Notify(L("Sprachdateien nicht geladen: ", "Language files not loaded: ", "Fichiers de langue non chargés : ") .. tostring(language))
    end
end

local function SetAmbientChance(argument)
    local value = tonumber(argument)
    if addon.ValidNumber(value, 100, 0) then
        addon.db.ambientChance = value
        addon.Notify(L("Ambient-Chance: ", "Ambient chance: ", "Chance ambiante : ") .. value .. "%")
    end
end

local function SetAmbientInterval(argument)
    local minimum, maximum = argument:match("^(%d+)%s+(%d+)$")
    minimum, maximum = tonumber(minimum), tonumber(maximum)
    if minimum and maximum and minimum >= 30 and maximum >= minimum and maximum <= 7200 then
        addon.db.ambientMinInterval = minimum
        addon.db.ambientMaxInterval = maximum
        addon.ResetAmbientTimer()
        addon.Notify(L("Ambient-Intervall: ", "Ambient interval: ", "Intervalle ambiant : ") .. minimum .. "-" .. maximum .. "s")
        return
    end
    addon.Notify(L("Benutzung: /wrp ambient interval 30 7200", "Usage: /wrp ambient interval 30 7200", "Utilisation : /wrp ambient interval 30 7200"))
end

local function SetAmbientCombat(argument)
    local value = argument:lower()
    if value == "on" then
        addon.db.ambientInCombat = true
    elseif value == "off" then
        addon.db.ambientInCombat = false
    else
        addon.Notify("/wrp ambient combat on|off")
        return
    end
    addon.Notify(L("Ambient im Kampf: ", "Ambient in combat: ", "Ambiance en combat : ") .. (addon.db.ambientInCombat and L("an", "on", "actif") or L("aus", "off", "inactif")))
end

local function ShowAmbientStatus()
    addon.Notify(string.format(
        L("Ambient: %s | Chance %d%% | Intervall %d-%ds | Kampf %s | Vorgemerkt %s", "Ambient: %s | Chance %d%% | Interval %d-%ds | Combat %s | Pending %s", "Ambiance : %s | Chance %d%% | Intervalle %d-%ds | Combat %s | En attente %s"),
        addon.db.ambientEnabled and L("an", "on", "actif") or L("aus", "off", "inactif"),
        addon.db.ambientChance,
        addon.db.ambientMinInterval,
        addon.db.ambientMaxInterval,
        addon.db.ambientInCombat and L("an", "on", "actif") or L("aus", "off", "inactif"),
        (addon.HasPendingAmbient and addon.HasPendingAmbient()) and L("ja", "yes", "oui") or L("nein", "no", "non")
    ))
end

local function TestAmbient(argument)
    local category = argument ~= "" and argument:upper() or nil
    if category and category ~= "MURMUR" and category ~= "DISTURBED"
        and category ~= "OUTBURST" and category ~= "DEMONIC"
        and category ~= "DEMONIC_SAY" and category ~= "DEMONIC_YELL"
        and category ~= "DEMONIC_WHISPER" then
        addon.Notify("Test: murmur, disturbed, outburst, demonic, demonic_say, demonic_yell, demonic_whisper")
        return
    end
    addon.TryAmbient(category, true)
end

local function AmbientCommand(argument)
    local command, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    command = (command or ""):lower()
    value = value or ""

    if command == "on" then
        addon.db.ambientEnabled = true
        addon.ResetAmbientTimer()
        addon.Notify(L("Ambient-RP: an", "Ambient RP: on", "RP ambiant : actif"))
    elseif command == "off" then
        addon.db.ambientEnabled = false
        addon.ResetAmbientTimer()
        addon.Notify(L("Ambient-RP: aus", "Ambient RP: off", "RP ambiant : inactif"))
    elseif command == "test" then
        TestAmbient(value)
    elseif command == "chance" then
        SetAmbientChance(value)
    elseif command == "interval" then
        SetAmbientInterval(value)
    elseif command == "combat" then
        SetAmbientCombat(value)
    else
        ShowAmbientStatus()
    end
end

local function ShowTextList()
    local keys = {}
    for key in pairs(addon.texts) do
        keys[#keys + 1] = key
    end
    table.sort(keys)
    for _, key in ipairs(keys) do
        addon.Notify(key .. " - " .. tostring(addon.texts[key].name or key))
    end
end

local function SetNumber(command, argument)
    local maximum = command == "chance" and 100 or 3600
    local value = tonumber(argument)
    if addon.ValidNumber(value, maximum, 0) then
        local key = command == "chance" and "textChance" or "cooldown"
        addon.db[key] = value
        addon.Notify(command .. ": " .. value)
    end
end

local function SetChannel(argument)
    local channel = argument:upper()
    if addon.channels[channel] then
        addon.db.chatChannel = channel
        addon.Notify(L("Chatkanal: ", "Chat channel: ", "Canal : ") .. channel)
    else
        addon.Notify(L("Kanäle: AUTO, SAY, YELL, EMOTE, PARTY, RAID, INSTANCE_CHAT", "Channels: AUTO, SAY, YELL, EMOTE, PARTY, RAID, INSTANCE_CHAT", "Canaux : AUTO, SAY, YELL, EMOTE, PARTY, RAID, INSTANCE_CHAT"))
    end
end

local function MusicCommand(argument)
    local operation, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    operation = (operation or ""):lower()
    if operation == "on" or operation == "off" then
        addon.db.musicEnabled = operation == "on"
    elseif operation == "chance" then
        local n = tonumber(value)
        if not addon.ValidNumber(n, 100, 0) then
            addon.Notify(L("Benutzung: /wrp music chance 0-100", "Usage: /wrp music chance 0-100", "Utilisation : /wrp music chance 0-100"))
            return
        end
        addon.db.musicChance = n
    elseif operation ~= "" and operation ~= "status" then
        addon.Notify(L("Benutzung: /wrp music on|off|status|chance 0-100", "Usage: /wrp music on|off|status|chance 0-100", "Utilisation : /wrp music on|off|status|chance 0-100"))
        return
    end
    addon.Notify(string.format(L("MusicRP: %s | Chance %d%%", "MusicRP: %s | Chance %d%%", "MusicRP : %s | Chance %d%%"), addon.db.musicEnabled and L("an", "on", "actif") or L("aus", "off", "inactif"), addon.db.musicChance))
end

local function HandleCommand(message)
    if not addon.ready then
        addon.Notify(L("Noch nicht geladen.", "Not loaded yet.", "Pas encore chargé."))
        return
    end

    local command, argument = (message or ""):match("^%s*(%S+)%s*(.-)%s*$")
    command = command and command:lower() or "help"
    argument = argument or ""

    if addon.HandlePersonalChanceCommand and addon.HandlePersonalChanceCommand(command, argument, "/wrp") then return end
    if addon.HandleCommandQuery(command, argument, "/wrp") then return end
    if command == "help" or command == "?" then
        ShowHelp()
    elseif command == "list" then
        ShowDynamicList(argument:lower(), "wrp")
    elseif command == "status" then
        addon.CommandStatus()
    elseif command == "debug" and argument == "" then
        addon.CommandDebug("WARLOCK")
    elseif command == "language" or command == "lang" then
        SetLanguage(argument)
    elseif command == "ambient" then
        AmbientCommand(argument)
    elseif command == "music" then
        MusicCommand(argument)
    elseif command == "chance" or command == "cooldown" then
        SetNumber(command, argument)
    elseif command == "channel" then
        SetChannel(argument)
    elseif argument ~= "" then
        addon.Notify(L("Unbekannter Befehl: ", "Unknown command: ", "Commande inconnue : ") .. tostring(command))
        ShowHelp()
    else
        addon.TryText(command)
    end
end

SLASH_HEXERRP1 = "/wrp"
SLASH_HEXERRP2 = "/hexerrp"
SlashCmdList.HEXERRP = HandleCommand
