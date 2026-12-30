--[[
    Script Name:        Elderan Tempus Control
    Description:        Recast spell when no more healing ticks 0 of 10. 
    Required:           1. Bot release 2026-12-30 or later
                        2. After login to game cast spell to gain full 10 ticks otherway bot won't recognize it.
    Author:             Ascer - example
]]

local spellName = 'exura tempus "Tibia Player'         -- name of spell to use for your character or friend
local minMana = 350                                 -- minimal mana points needs to cast spell
local minSelfHealthPercent = 50                     -- min self character health percent to cast spell (use mostly if you healing friends else set 0)


-- DON'T EDIT BELOW THIS LINE


Module.New("Elderan Tempus Control", function()
    if Self.isConnected() then
        if Self.Mana() > minMana and Self.HealthPercent() > minSelfHealthPercent then
            if selfTempus() <= 0 then
                Self.Say(spellName)
                wait(1000, 1500)
            end    
        end 
    end    
end)