-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local L = addon.Console.L

addon.channels = { AUTO=true, SAY=true, YELL=true, EMOTE=true, PARTY=true, RAID=true, INSTANCE_CHAT=true }

local function ResolveChannel(channel)
    if not addon.channels[channel] then return nil end
    local inInstance = type(IsInGroup) == "function" and LE_PARTY_CATEGORY_INSTANCE
        and IsInGroup(LE_PARTY_CATEGORY_INSTANCE)
    local inRaid = type(IsInRaid) == "function" and IsInRaid(LE_PARTY_CATEGORY_HOME)
    local inGroup = type(IsInGroup) == "function" and IsInGroup(LE_PARTY_CATEGORY_HOME)
    if channel == "AUTO" then
        if inInstance then return "INSTANCE_CHAT" end
        if inRaid then return "RAID" end
        if inGroup then return "PARTY" end
        return "SAY"
    end
    if channel == "PARTY" and not inGroup
        or channel == "RAID" and not inRaid
        or channel == "INSTANCE_CHAT" and not inInstance then return nil end
    return channel
end

function addon.GetChatChannel()
    return ResolveChannel(addon.db and addon.db.chatChannel)
end

local function PrepareText(text)
    local a, b = text:sub(1,1)=="*", text:sub(-1)=="*"
    if a ~= b then addon.Notify(L("Text nicht gesendet: fehlerhafte Emote-Markierung.", "Text not sent: invalid emote markup.", "Texte non envoyé : balisage d’emote incorrect.")); return nil,nil end
    if a and b then
        local t=text:sub(2,-2):match("^%s*(.-)%s*$")
        if not t or t=="" then return nil,nil end
        return t,true
    end
    return text,false
end

function addon.SendText(text, forcedChannel)
    if type(text) ~= "string" or text == "" then return false end
    local message,isEmote=PrepareText(text)
    if not message then return false end
    if #message>255 or message:find("[\r\n]") or message:find("|",1,true) then
        addon.Notify(L("Text nicht gesendet: ungültiges Chatformat.", "Text not sent: invalid chat format.", "Texte non envoyé : format de chat invalide."))
        return false
    end
    local channel
    if isEmote then channel = "EMOTE"
    elseif forcedChannel ~= nil then channel = ResolveChannel(forcedChannel)
    else channel = addon.GetChatChannel() end
    if not channel then return false end
    if not C_ChatInfo or type(C_ChatInfo.SendChatMessage)~="function" then
        addon.Notify(L("Dieser Client stellt keine unterstützte Chat-API bereit.", "This client provides no supported chat API.", "Ce client ne fournit pas d’API de chat compatible."))
        return false
    end
    local languageID
    if not forcedChannel and (channel == "SAY" or channel == "YELL") then
        local rpChat = _G.RPChatMod
        if type(rpChat) == "table" and type(rpChat.GetChatLanguageID) == "function" then
            languageID = rpChat.GetChatLanguageID(channel)
        end
    end
    C_ChatInfo.SendChatMessage(message, channel, languageID)
    return true
end
