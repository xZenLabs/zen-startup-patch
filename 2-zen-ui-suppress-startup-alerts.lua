-- Zen UI - Surpress startup alerts
-- Suppresses KOReader first-run dialogs: the quickstart guide and the color
-- rendering popup. This is a priority-2 (late) userpatch so it runs after
-- G_reader_settings is loaded but before reader.lua evaluates the dialog
-- conditions. A priority-1 (early) patch runs too early -- G_reader_settings
-- is still nil at that point. Each key is only set when absent, so an existing
-- user choice is left untouched.
if G_reader_settings then
    if not G_reader_settings:has("quickstart_shown_version") then
        G_reader_settings:saveSetting("quickstart_shown_version", 2021070000)
    end
    -- The color popup only fires on color-screen devices, so only seed the
    -- key there; mirrors the Device:hasColorScreen() guard in reader.lua.
    if not G_reader_settings:has("color_rendering") then
        local Device = require("device")
        if Device:hasColorScreen() then
            G_reader_settings:makeTrue("color_rendering")
        end
    end
end
