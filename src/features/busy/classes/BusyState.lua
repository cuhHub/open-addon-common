--------------------------------------------------------
-- Classes - Busy State
--------------------------------------------------------

--[[
    Copyright (C) 2026 cuhHub

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
]]

-------------------------------
-- // Main
-------------------------------

--[[
    Represents a player's busy state.
]]
---@class BusyState: NoirClass
---@field New fun(self: BusyState, player: NoirPlayer): BusyState
Addon.Classes.BusyState = Noir.Class("BusyState")

--[[
    Initializes new `BusyState` instances.
]]
---@param player NoirPlayer The player this is for
function Addon.Classes.BusyState:Init(player)
    --[[
        The player this is for.
    ]]
    self.Player = player

    --[[
        The reasons this player is busy, indexed by reason.
    ]]
    ---@type table<string, boolean>
    self.Reasons = {}
end

--[[
    Returns the player this is for.
]]
---@return NoirPlayer
function Addon.Classes.BusyState:GetPlayer()
    return self.Player
end

--[[
    Returns all busy reasons.
]]
---@return table<string, boolean>
function Addon.Classes.BusyState:GetReasons()
    return self.Reasons
end

--[[
    Adds a busy reason.
]]
---@param reason string The reason to add
function Addon.Classes.BusyState:AddReason(reason)
    if self:IsBusyFor(reason) then
        error("Addon.Classes.BusyState:AddReason()", "Reason '%s' is already added.", reason)
    end

    self.Reasons[reason] = true
end

--[[
    Removes a busy reason.
]]
---@param reason string The reason to remove
function Addon.Classes.BusyState:RemoveReason(reason)
    if not self:IsBusyFor(reason) then
        error("Addon.Classes.BusyState:RemoveReason()", "Reason '%s' is not added.", reason)
    end

    self.Reasons[reason] = nil
end

--[[
    Returns if the player is busy for any reason.
]]
---@return boolean
function Addon.Classes.BusyState:IsBusy()
    return next(self:GetReasons()) ~= nil
end

--[[
    Returns if the player is busy for a specific reason.
]]
---@param reason string The reason to check
---@return boolean
function Addon.Classes.BusyState:IsBusyFor(reason)
    return self:GetReasons()[reason] == true
end