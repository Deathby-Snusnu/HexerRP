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
append(root.texts.SOULSTONE.ziel, { "Just in case the future decides to be rude.", "*holds a darkly glowing stone carefully between two fingers.*" })
append(root.texts.FEAR.gruppe, { "The fear was already there. I merely introduced it.", "*whispers a syllable from which even the shadows recoil.*" })
append(root.ambient.MURMUR, { "I said no. How often must I repeat that in demonic?", "*glares into a corner that appears to be empty.*" })
append(root.ambient.DEMONIC_WHISPER, { "*whispers that their imp demands more vacation.*", "*whispers a sequence of invented, harsh syllables into the shadows.*" })
append(root.ambient.DISTURBED, { "That wasn't a curse. That was a firm request.", "*inspects the seal on a small stone with suspicion.*" })

-- Distinct original speech and actions for every existing general key.
local individual = {
    SHADOW_BOLT = {"Night has a delivery service today.", "*condenses a shadow into a flickering sphere.*"},
    IMMOLATE = {"The theory was cold. The result is considerably warmer.", "*lets a green spark flare up.*"},
    CORRUPTION = {"Not everything that grows slowly is a plant.", "*watches a dark rune slowly spread at its edges.*"},
    CURSE_WEAKNESS = {"Strength is apparently a temporary quality.", "*lets a dull curse sigil collapse inward.*"},
    CURSE_RECKLESSNESS = {"Caution has been removed from today's curriculum.", "*turns a black rune out of balance.*"},
    OMEN_AGONY = {"The forecast is unfavorable. For others.", "*traces a slowly pulsing omen.*"},
    CURSE_AGONY = {"Time will finish the rest of my work.", "*lets a dark ring glow at irregular intervals.*"},
    FEAR = {"Imagination is a remarkably unfriendly instrument.", "*opens a hand and releases a trembling shadow.*"},
    LIFE_TAP = {"My personal accounts have no reserves today.", "*holds a red spark close to the chest.*"},
    DRAIN_LIFE = {"The balance is shifting in my favor.", "*gathers a red current in the open palm.*"},
    DRAIN_SOUL = {"A shard full of questions nobody wants to answer.", "*watches a fleeting glow inside the soul shard.*"},
    LIFE_FUNNEL = {"%p, today we share more than bad company.", "*guides a red current toward the demon.*"},
    SOUL_FIRE = {"A fire even shadow takes seriously.", "*holds a heavy pulsing flame between both hands.*"},
    HEALTHSTONE = {"A little precaution with a questionable leaflet.", "*examines the green glow of a newly formed stone.*"},
    SOULSTONE = {"The future receives an objection in crystal form.", "*cups a pulsing crystal in both hands.*"},
    DEMON_ARMOR = {"The armor has character. Unfortunately a rather bad one.", "*draws dark protective sigils over the shoulders.*"},
    FEL_ARMOR = {"The Nether has a remarkably permissive dress code.", "*examines green runes settling over the robe.*"},
    SOUL_LINK = {"Shared responsibility. The demon is still reading the fine print.", "*examines the dark thread leading to the companion.*"},
    DARK_PACT = {"The Nether's contract department is working overtime again.", "*draws a violet current from a flickering seal.*"},
    SUMMON_IMP = {"State your name first and file complaints afterwards.", "*looks expectantly at a tiny green circle of light.*"},
    SUMMON_VOIDWALKER = {"Large, quiet, reliable. The opposite of my imp.", "*waits for a heavy blue silhouette to rise from the circle.*"},
    SUMMON_SUCCUBUS = {"We discussed professionalism. Remember?", "*raises a skeptical eyebrow as a violet seal lights up.*"},
    SUMMON_FELHUNTER = {"Magic for breakfast today. Not my spellbook, please.", "*draws the spellbook closer as a precaution.*"},
    SUMMON_INFERNAL = {"The delivery from the Nether turned out rather large.", "*looks skyward as green embers illuminate the circle.*"},
    RITUAL_SUMMONING = {"Everyone here? I had better count twice.", "*checks the glowing edges of the summoning circle.*"},
    UNENDING_BREATH = {"The question of air is provisionally settled.", "*examines a floating bubble of pale light.*"},
    DETECT_INVISIBILITY = {"Invisibility is not a convincing alibi.", "*lets a violet shimmer pass over the eyes.*"},
    SEARING_PAIN = {"Today's answer is unpleasantly clear.", "*releases a brief glaring burst of flame.*"},
    RAIN_OF_FIRE = {"The weather forecast has been demonically revised.", "*raises both hands beneath a shower of green sparks.*"},
    HELLFIRE = {"The surroundings are now officially too warm.", "*stands in a flickering ring of fel fire.*"},
    CONFLAGRATE = {"The ember has lost its patience.", "*makes an existing flame flare suddenly.*"},
    SHADOWBURN = {"One last shadow before the light returns.", "*flicks away a cold dark spark.*"},
    DEATH_COIL = {"Death occasionally sends a very urgent message.", "*releases a ghostly green swirl.*"},
    HOWL_OF_TERROR = {"That was not a singing rehearsal.", "*utters a sound whose echo breaks into shadows.*"},
    BANISH = {"Visiting hours are over for this guest.", "*encloses an alien flicker within a narrow ward.*"},
    ENSLAVE_DEMON = {"Negotiations are over. The runes have decided.", "*holds a heavy demonic seal motionless in the air.*"},
    EYE_OF_KILROGG = {"Research from a safe distance. At last a sensible invention.", "*follows a floating eye with a focused gaze.*"},
    SENSE_DEMONS = {"The neighborhood is unusually infernal today.", "*pauses and listens to a faint echo of the Nether.*"},
    DRAIN_MANA = {"Magical reserves are a matter of distribution.", "*draws a blue thread of light into the palm.*"},
    SIPHON_LIFE = {"A small current suffices as long as it does not run dry.", "*holds a red thread of light under steady tension.*"},
    CURSE_TONGUES = {"Pronunciation leaves much to be desired today.", "*twists a floating syllable into an unreadable rune.*"},
    CURSE_ELEMENTS = {"The elements are unusually resentful today.", "*circles a curse sigil with runes of different colors.*"},
    CURSE_SHADOW = {"A shadow recognizes its own kind.", "*draws a dark veil through a black seal.*"},
    CURSE_DOOM = {"The appointment is set. The future has filed no objection.", "*draws a circle that darkens at slow intervals.*"},
    CURSE_EXHAUSTION = {"Travel plans have just acquired a slight delay.", "*lets a heavy-looking curse sigil sink slowly.*"},
    RITUAL_DOOM = {"Please make no spontaneous changes to this ritual's procedure.", "*regards the ominous circle with unusual solemnity.*"},
    DEMONIC_SACRIFICE = {"Some pacts demand a final price.", "*lowers the gaze as a demonic seal goes dark.*"},
    SHADOW_WARD = {"Night stays outside the door today.", "*sets a dull violet ward around the body.*"},
    CREATE_FIRESTONE = {"A portable spark with a pronounced temperament.", "*encases a glowing magical essence in a stone.*"},
    CREATE_SPELLSTONE = {"A small reserve against great magical discourtesies.", "*examines the clear glow of a spellstone.*"},
    BANE_OF_HAVOC = {"Chaos has decided to enlarge the company.", "*draws a flickering link between two dark signs.*"},
    INCINERATE = {"The flame has explained its position quite thoroughly.", "*releases a bright stream of concentrated fire.*"},
    WRACK = {"The curse's patience is unfortunately inexhaustible.", "*watches a rune gradually darken.*"},
    PORTAL_SUMMONING = {"The door is open. The landlord is not invited.", "*examines the edges of a wavering portal.*"},
    SPELL_LOCK = {"This lecture ends without an encore.", "*abruptly extinguishes an unfinished spell rune.*"},
    FEL_DOMINATION = {"The hierarchy is now clear. Complaints in writing, please.", "*raises a commanding flickering seal.*"},
}
for key, lines in pairs(individual) do
    local entry = assert(root.texts[key],key)
    assert(entry.gruppe or entry.ziel,key)
    append(entry.gruppe,lines)
    if entry.ziel then append(entry.ziel,lines) end
end

-- Additional fictional ambient dialogue; %p is the existing demon placeholder.
local ambientVoices = {
    MURMUR = {"I have made no pact with darkness. We are still negotiating the contract.", "%p, that is my notebook. Not your menu."},
    DISTURBED = {"Interesting. The shadow contradicts the light source.", "*turns a sealed tome over and studies its cover suspiciously.*"},
    OUTBURST = {"THAT WAS NOT IN THE CONTRACT!", "*snaps the spellbook shut as though it had just objected.*"},
    DEMONIC_WHISPER = {"*whispers an invented incantation and waits for a sign.*", "*murmurs a barely audible sequence of guttural syllables to %p.*"},
}
for key,lines in pairs(ambientVoices) do append(root.ambient[key],lines) end
append(root.ambient.DEMONIC_SAY, {"Vresh akh'zel. Mor nath.", "Khel'var zhur. Azh neth."})
append(root.ambient.DEMONIC_YELL, {"KHEL'VAR AZH NETH!", "MOR ZHUR'AKH!"})
