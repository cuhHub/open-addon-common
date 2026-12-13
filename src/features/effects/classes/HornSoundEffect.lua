--------------------------------------------------------
-- Classes - Horn Sound Effect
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
    An effect that plays a horn sound.
]]
---@class HornSoundEffect: SoundEffect
---@field New fun(self: HornSoundEffect, position: SWMatrix, duration: number?): HornSoundEffect
Addon.Classes.HornSoundEffect = Noir.Class("HornSoundEffect", Addon.Classes.SoundEffect)

--[[
    Initializes `HornSoundEffect` class instances.
]]
---@param position SWMatrix The position of the effect
---@param duration number|nil The duration to keep the sound effect alive for, in seconds
function Addon.Classes.HornSoundEffect:Init(position, duration)
    self:InitFrom(Addon.Classes.SoundEffect, "Horn", position, duration)
end