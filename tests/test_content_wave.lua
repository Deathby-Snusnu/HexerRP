-- SPDX-License-Identifier: MPL-2.0
local addon={}
for line in io.lines("HexerRP.toc") do
    local path=line:gsub("\\","/")
    if path:match("^locales/.*%.lua$") then assert(loadfile(path))("HexerRP",addon) end
end
local function count(t) local n=0 for _ in pairs(t) do n=n+1 end return n end
local function valid(s)
    assert(type(s)=="string" and #s>0 and #s<=255 and not s:find("[%c|]"),s)
    assert((s:sub(1,1)=="*")==(s:sub(-1)=="*"),s)
    assert(not s:gsub("%%[sp%%]",""):find("%%"),s)
end
for _,lang in ipairs({"deDE","enUS","frFR"}) do
    local d=addon.localeData[lang]
    assert(count(d.texts)==56)
    assert(count(d.racial)==6)
    local seen={gruppe={},ziel={}}
    for key,entry in pairs(d.texts) do
        assert(addon.localeData.deDE.texts[key],key)
        assert(entry.gruppe or entry.ziel,key)
        for _,kind in ipairs({"gruppe","ziel"}) do
            local pool=entry[kind]
            if pool then
                assert(type(pool)=="table" and #pool>=2,key)
                for i=#pool-1,#pool do
                    local s=pool[i];valid(s)
                    assert(not s:find("%s",1,true),key)
                    assert(not seen[kind][s],key);seen[kind][s]=true
                end
                assert(pool[#pool]:sub(1,1)=="*",key)
            end
        end
    end
    for race,entries in pairs(d.racial) do
        assert(entries.SUMMON_IMP,race)
        local unique={}
        for key,entry in pairs(entries) do
            assert(#entry.gruppe>=2,race.."/"..key)
            for _,s in ipairs(entry.gruppe) do
                valid(s);assert(not unique[s],race.."/"..key);unique[s]=true
                assert(not s:find("%s",1,true),s)
            end
        end
    end
    for _,key in ipairs({"MURMUR","DISTURBED","OUTBURST","DEMONIC_WHISPER","DEMONIC_SAY","DEMONIC_YELL"}) do
        local p=d.ambient[key];assert(#p>=2,key)
        valid(p[#p]);valid(p[#p-1])
        if key=="DEMONIC_WHISPER" then
            assert(p[#p]:sub(1,1)=="*" and p[#p-1]:sub(1,1)=="*")
        end
    end
end
print("HexerRP: 56 ability families, six racial profiles and six ambient categories")
