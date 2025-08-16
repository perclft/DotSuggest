local addonName, addon = ...
local frame = CreateFrame("Frame")
local spellSuggestions = {}

-- Warlock DOT spells to track
local DOT_SPELLS = {
    ["Corruption"] = {
        id = 172,
        duration = 18,
        icon = "Interface\\Icons\\Spell_Shadow_AbominationExplosion"
    },
    ["Curse of Agony"] = {
        id = 980,
        duration = 24,
        icon = "Interface\\Icons\\Spell_Shadow_CurseOfSargeras"
    },
    ["Immolate"] = {
        id = 348,
        duration = 15,
        icon = "Interface\\Icons\\Spell_Fire_Immolation"
    },
    ["Siphon Life"] = {
        id = 18265,
        duration = 30,
        icon = "Interface\\Icons\\Spell_Shadow_Requiem"
    }
}

-- Define the order in which to suggest spells
local SUGGESTION_ORDER = {"Immolate", "Curse of Agony", "Corruption"}

-- Create the suggestion frame
local suggestionFrame = CreateFrame("Frame", nil, UIParent)
suggestionFrame:SetSize(50, 50)
suggestionFrame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
suggestionFrame:SetMovable(true)
suggestionFrame:EnableMouse(true)
suggestionFrame:RegisterForDrag("LeftButton")
suggestionFrame:SetScript("OnDragStart", suggestionFrame.StartMoving)
suggestionFrame:SetScript("OnDragStop", suggestionFrame.StopMovingOrSizing)

local icon = suggestionFrame:CreateTexture(nil, "OVERLAY")
icon:SetAllPoints()
icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

-- Function to check active DOTs on target
local function CheckTargetDOTs()
    local target = UnitGUID("target")
    if not target then 
        return {} -- Return empty table instead of nil
    end
    
    local activeDOTs = {}
    for spellName, spellInfo in pairs(DOT_SPELLS) do
        local i = 1
        while true do
            local name, _, _, _, duration, expires, caster = UnitAura("target", i, "HARMFUL")
            if not name then break end
            if name == spellName and caster == "player" then
                -- expires is not available in Classic, so calculate manually
                if duration and duration > 0 then
                    activeDOTs[spellName] = GetTime() + duration
                else
                    activeDOTs[spellName] = 0
                end
                break
            end
            i = i + 1
        end
    end
    return activeDOTs
end

-- Function to suggest next spell
local function SuggestNextSpell()
    local activeDOTs = CheckTargetDOTs()
    if not activeDOTs then
        suggestionFrame:Hide()
        return
    end
    
    local currentTime = GetTime()
    local foundSuggestion = false
    
    -- Find spells that are about to expire or not applied, in the defined order
    for _, spellName in ipairs(SUGGESTION_ORDER) do
        local spellInfo = DOT_SPELLS[spellName]
        if spellInfo then
            if not activeDOTs[spellName] or (activeDOTs[spellName] - currentTime) < 3 then
                icon:SetTexture(spellInfo.icon)
                suggestionFrame:Show()
                foundSuggestion = true
                break
            end
        end
    end
    
    if not foundSuggestion then
        suggestionFrame:Hide()
    end
end

-- Register events
frame:RegisterEvent("UNIT_AURA")
frame:RegisterEvent("PLAYER_TARGET_CHANGED")

frame:SetScript("OnEvent", function(self, event, ...)
    if event == "UNIT_AURA" then
        local unit = ...
        if unit == "target" then
            SuggestNextSpell()
        end
    elseif event == "PLAYER_TARGET_CHANGED" then
        SuggestNextSpell()
    end
end)

-- Slash command to toggle the frame
SLASH_DOTSUGGEST1 = "/dotsuggest"
SLASH_DOTSUGGEST2 = "/ds"
SlashCmdList["DOTSUGGEST"] = function(msg)
    if msg == "reset" then
        suggestionFrame:ClearAllPoints()
        suggestionFrame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    else
        suggestionFrame:SetShown(not suggestionFrame:IsShown())
    end
end
