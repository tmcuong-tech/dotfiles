hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

local config_home = os.getenv("XDG_CONFIG_HOME")
if not config_home or config_home == "" then
	config_home = (os.getenv("HOME") or "") .. "/.config"
end
local shell = io.open(config_home .. "/qml/shell.qml", "r")
if shell then
	shell:close()
	hl.env("TIDE_ISLAND_QML_PATH", config_home .. "/qml")
	return
end

-- The package installation uses this path when no local QML checkout exists.
local installed_shell = io.open("/usr/share/tide-island/shell.qml", "r")
if installed_shell then
	installed_shell:close()
	hl.env("TIDE_ISLAND_QML_PATH", "/usr/share/tide-island")
end
