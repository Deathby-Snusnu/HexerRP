-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local L = addon.Console.L

HexerRP = addon
addon.ready = false

function addon.TryText(key)
    if not addon.ready then addon.Notify(L("Noch nicht geladen.", "Not loaded yet.", "Pas encore chargé.")); return false end
    if not addon.isWarlock then addon.Notify(L("RP-Texte sind nur für Hexenmeister verfügbar.", "RP texts are only available for warlocks.", "Textes RP réservés aux démonistes.")); return false end
    if type(key)~="string" or key=="" then return false end

    -- A due ambient line gets the next real player-triggered RP action.
    -- This avoids protected chat calls from timers while keeping ambient random.
    if addon.FlushPendingAmbient and addon.FlushPendingAmbient() then return true end

    key=key:upper()
    local text=addon.BuildText(key)
    if not text then addon.Notify(L("Kein nutzbarer Text für ", "No usable text for ", "Aucun texte utilisable pour ")..key..L(" vorhanden.", " available.", " disponible.")); return false end
    if not addon.CooldownReady() then return false end
    if math.random(100)>addon.db.textChance then return false end
    if not addon.SendText(text) then return false end
    addon.StartCooldown()
    return true
end

local eventFrame=CreateFrame("Frame")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:SetScript("OnEvent", function()
    addon.InitializeDatabase()
    local _,class=UnitClass("player")
    addon.isWarlock=class=="WARLOCK"
    addon.ready=true
    addon.StartAmbientSystem()
    addon.Console.Login()
end)
