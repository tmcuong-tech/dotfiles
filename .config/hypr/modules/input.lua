-- Input, pointer, plugin guard, and touchpad gestures.
hl.config({
	input = {
		-- Leave keyboard layout at Hyprland's default. Set a per-host
		-- layout in custom/input.lua when the machine needs a specific one.

		follow_mouse = 1,
		sensitivity = 0, -- range -1.0 to 1.0; 0 means unmodified

		repeat_delay = 300,
		repeat_rate = 40,

		touchpad = {
			natural_scroll = true,
			-- Chromium/Electron scroll speed is adjusted per window in windowrules.lua.
			scroll_factor = 1.0,
		},

		accel_profile = "flat",
	},

	cursor = {
		-- Hide after 5 s idle rather than on key press.
		inactive_timeout = 5,
	},
})

if hl.plugin and hl.plugin.dynamic_cursors ~= nil then
	hl.config({
		plugin = {
			dynamic_cursors = {
				mode = "none",
				shake = {
					enabled = true,
					threshold = 4.0,
					base = 3.0,
					speed = 0.0,
					influence = 0.0,
					timeout = 500,
				},
			},
		},
	})
end

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})
