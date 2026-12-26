-- Portable session environment variables for Hyprland + Tide Island.
local utils = require("modules.utils")

local home = os.getenv("HOME") or ""
local dirs = utils.user_dirs()
local captures = dirs.SCREENSHOTS or (dirs.PICTURES or home) .. "/Screenshots"

-- Cursor sizing
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Desktop / session identification (needed by portals, Quickshell, and Tide Island)
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Wayland toolkit defaults (with X11 fallback for older apps)
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- Set Qt platform theme only when installed on this machine.
if utils.has_cmd("qt6ct") then
	hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
end

-- Set XIM modifier for fcitx5 only when installed.
if utils.has_cmd("fcitx5") then
	hl.env("XMODIFIERS", "@im=fcitx")
	hl.env("QT_IM_MODULE", "fcitx")
end

-- Default screenshot output folder shared with hyprshot.
if captures ~= "" and captures ~= "/Screenshots" then
	hl.env("HYPRSHOT_DIR", captures)
end
