--------------------------------------------------------
-- Classes - Sound Effect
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
    An effect that spawns a sound effect vehicle asset and plays it.
]]
---@class SoundEffect: Effect
---@field New fun(self: SoundEffect, soundEffectType: string, position: SWMatrix, duration: number?): SoundEffect
Addon.Classes.SoundEffect = Noir.Class("SoundEffect", Addon.Classes.Effect)

--[[
    Initializes `SoundEffect` class instances.
]]
---@param soundEffectType string The sound effect type to play
---@param position SWMatrix The position of the effect
---@param duration number|nil The duration to keep the sound effect alive for (seconds, defaults to duration in config)
function Addon.Classes.SoundEffect:Init(soundEffectType, position, duration)
    self:InitFrom(Addon.Classes.Effect, ("Sound (%s)"):format(soundEffectType), position)

    --[[
        The asset tag.
    ]]
    self.ASSET_TAG = "SoundEffect"

    --[[
        The button name to play sound.
    ]]
    self.BUTTON_NAME = "Play"

    --[[
        The sound effect type to play.
    ]]
    self.SoundEffectType = soundEffectType

    --[[
        The duration to keep the sound effect alive for (seconds).
    ]]
    self.Duration = duration or Config.Effects.SoundEffectDuration

    --[[
        The spawned sound effect vehicle.
    ]]
    ---@type NoirVehicle|nil
    self.Vehicle = nil
end

--[[
    Called upon the effect starting.
]]
function Addon.Classes.SoundEffect:OnStart()
    local asset = Addon.Assets:Find(
        {self.ASSET_TAG},
        {
            ["SoundEffectType"] = self.SoundEffectType
        }
    )[1]

    if not asset then
        error(
            "Addon.Classes.SoundEffect:OnStart()",
            "Failed to find sound effect asset of type %s.",
            self.SoundEffectType
        )
    end

    self.Vehicle = asset:SpawnVehicle(self:GetPosition())
    Addon.Janitor:DisposeVehicle(self.Vehicle)

    self.Closet:Add(self.Vehicle)

    self:PlaySoundWhenLoaded()
end

--[[
    Returns the primary body of the spawned sound effect vehicle.
]]
---@return NoirBody
function Addon.Classes.SoundEffect:GetPrimaryBody()
    local primaryBody = self.Vehicle and self.Vehicle.PrimaryBody

    if not primaryBody then
        error("Addon.Classes.SoundEffect:_GetPrimaryBody()", "Primary body nil.")
    end

    return primaryBody
end

--[[
    Plays the sound effect once the spawned sound effect vehicle has loaded.
]]
function Addon.Classes.SoundEffect:PlaySoundWhenLoaded()
    local primaryBody = self:GetPrimaryBody()

    if primaryBody.Loaded then
        self:PlaySound()
        return
    end

    self.Closet:Add(primaryBody.OnLoad:Once(function()
        self:PlaySound()
    end))
end

--[[
    Plays the sound effect and schedules the effect to complete.
]]
function Addon.Classes.SoundEffect:PlaySound()
    if not self:HasStarted() then
        return
    end

    local primaryBody = self:GetPrimaryBody()
    primaryBody:PressButton(self.BUTTON_NAME)

    self.Closet:Add(Noir.Services.TaskService:AddTimeTask(function()
        if not self:HasStarted() then
            return
        end

        self:Complete()
    end, self.Duration))
end

--[[
    Called upon the effect completing.
]]
function Addon.Classes.SoundEffect:OnComplete() end