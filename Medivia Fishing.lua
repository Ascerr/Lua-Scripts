--[[
    Script Name:        Medivia Fishing
    Description:        Use rod on water then wait x time in seconds and finish fishing with pseudo space press.
    Author:             Ascer - example
]]


local DELAY = 29                                -- how many seconds to wait before press space
local ROD = 2580                                -- fishing rod id
local POS = {x = 31764, y = 32121, z = 7}       -- position where put rod on map

-- DON'T EDIT BELOW THIS LINE

local mode = false
local fishingTime = 0
Module.New("Medivia Fishing", function()
    if Self.isConnected() then
        if not mode then
            Self.UseItemWithGround(ROD, POS.x, POS.y, POS.z, 0)
            fishingTime = os.clock()
            mode = true
        else
            if os.clock() - fishingTime >= DELAY then
                mediviaFinishFishing()
                mode = false
                wait(1500, 2000)
            else    
                print("Press space for: " .. math.floor(DELAY - (os.clock() - fishingTime)))
            end
        end    
    end    
end)
