--------------------------------------------------------
-- Classes - Weather Handler Context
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
    A class storing context for weather preset handlers.
]]
---@class WeatherHandlerContext: NoirClass
---@field New fun(self: WeatherHandlerContext, ticks: integer, seasonalEvent: SWEventIDEnum): WeatherHandlerContext
Addon.Classes.WeatherHandlerContext = Noir.Class("WeatherHandlerContext")

--[[
    Initializes new `WeatherHandlerContext` instances.
]]
---@param ticks integer The amount of ticks that have passed
---@param seasonalEvent SWEventIDEnum The seasonal event
function Addon.Classes.WeatherHandlerContext:Init(ticks, seasonalEvent)
    --[[
        The amount of ticks that have passed.
    ]]
    self.Ticks = ticks

    --[[
        The seasonal event.
    ]]
    self.SeasonalEvent = seasonalEvent
end