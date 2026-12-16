-- Main entry point: load the configuration modules in order.
-- Wiki: https://wiki.hypr.land/configuring/

require("modules.monitors")
require("modules.autostart")
require("modules.env")
require("modules.permissions")
require("modules.appearance")
require("modules.animations")
require("modules.layouts")
require("modules.misc")
require("modules.input")
require("modules.keybinds")
require("modules.rules")
