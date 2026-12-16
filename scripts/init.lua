
local variant = Tracker.ActiveVariantUID

-- Items
require("scripts/items_import")

-- Logic
ScriptHost:LoadScript("scripts/utils.lua")
ScriptHost:LoadScript("scripts/logic.lua")
require("scripts/graph_logic/logic_main")

-- Maps
Tracker:AddMaps("maps/maps.json")  

-- Layout
require("scripts/layouts_import")

-- Locations
require("scripts/locations_import")

require("scripts/autotracking")

function OnFrameHandler()
    ScriptHost:RemoveOnFrameHandler("load handler")
    -- stuff
    ScriptHost:AddWatchForCode("StateChanged", "*", StateChanged)
    ScriptHost:AddOnLocationSectionChangedHandler("location_section_change_handler", LocationHandler)
    CreateLuaManualStorageItem("manual_location_storage")
    ForceUpdate()
end
require("scripts/luaitems")
require("scripts/watches")
ScriptHost:AddOnFrameHandler("load handler", OnFrameHandler)
