--------------------------------------------------------
-- Services - Busy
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
    A service for tracking why players are busy (e.g. surveying, missions).
]]
---@class Busy: NoirService
Addon.Busy = Noir.Services:CreateService(
    "Busy",
    false,
    "A service for tracking why players are busy (e.g. surveying, missions).",
    "A service for tracking why players are busy (e.g. surveying, missions).",
    {"Cuh4"}
)

--[[
    Called when the service is initialized.
]]
function Addon.Busy:ServiceInit()
    --[[
        A table of player busy states, indexed by peer ID.
    ]]
    ---@type table<integer, BusyState>
    self.BusyStates = {}
end

--[[
    Called when the service is started.
]]
function Addon.Busy:ServiceStart()
    --[[
        A connection to `PlayerService`'s `OnJoin` event.
    ]]
    ---@param player NoirPlayer
    self.OnJoinConnection = Noir.Services.PlayerService.OnJoin:Connect(function(player)
        self:CreateBusyState(player)
    end)

    --[[
        A connection to `PlayerService`'s `OnLeave` event.
    ]]
    ---@param player NoirPlayer
    self.OnLeaveConnection = Noir.Services.PlayerService.OnLeave:Connect(function(player)
        self:RemoveBusyState(player)
    end)

    for _, player in pairs(Noir.Services.PlayerService:GetPlayers(true)) do
        self:CreateBusyState(player)
    end
end

--[[
    Creates the busy state for a player.
]]
---@param player NoirPlayer The player
---@return BusyState
function Addon.Busy:CreateBusyState(player)
    local state = Addon.Classes.BusyState:New(player)
    self.BusyStates[player.ID] = state

    Addon.Logger:Info("Busy: Created busy state for player %s (%s)", player.Name, player.Steam)

    return state
end

--[[
    Returns all busy states, indexed by peer ID.
]]
---@return table<integer, BusyState>
function Addon.Busy:GetBusyStates()
    return self.BusyStates
end

--[[
    Returns the busy state for a player, if any.
]]
---@param player NoirPlayer The player
---@return BusyState|nil
function Addon.Busy:GetBusyState(player)
    return self:GetBusyStates()[player.ID]
end

--[[
    Removes the busy state for a player.
]]
---@param player NoirPlayer The player
function Addon.Busy:RemoveBusyState(player)
    self.BusyStates[player.ID] = nil

    Addon.Logger:Info("Busy: Removed busy state for player %s (%s)", player.Name, player.Steam)
end

--[[
    Marks a player as busy for a reason.
]]
---@param player NoirPlayer The player
---@param reason string The reason
function Addon.Busy:MarkBusy(player, reason)
    local state = self:GetBusyState(player)

    if not state then
        error("Addon.Busy:MarkBusy()", "Player has no busy state.")
    end

    state:AddReason(reason)

    Addon.Logger:Info("Busy: Marked player %s (%s) as busy for '%s'", player.Name, player.Steam, reason)
end

--[[
    Unmarks a player as busy for a reason.
]]
---@param player NoirPlayer The player
---@param reason string The reason
function Addon.Busy:UnmarkBusy(player, reason)
    local state = self:GetBusyState(player)

    if not state then
        error("Addon.Busy:UnmarkBusy()", "Player has no busy state.")
    end

    state:RemoveReason(reason)

    Addon.Logger:Info("Busy: Unmarked player %s (%s) as busy for '%s'", player.Name, player.Steam, reason)
end

--[[
    Returns if a player is busy for any reason.
]]
---@param player NoirPlayer The player
---@return boolean
function Addon.Busy:IsBusy(player)
    local state = self:GetBusyState(player)

    if not state then
        return false
    end

    return state:IsBusy()
end

--[[
    Returns if a player is busy for a specific reason.
]]
---@param player NoirPlayer The player
---@param reason string The reason
---@return boolean
function Addon.Busy:IsBusyFor(player, reason)
    local state = self:GetBusyState(player)

    if not state then
        return false
    end

    return state:IsBusyFor(reason)
end