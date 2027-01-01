hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_SCALE_FACTOR_ROUNDING_POLICY", "Round")

local config_home = os.getenv("XDG_CONFIG_HOME")
if not config_home or config_home == "" then
	local home = os.getenv("HOME")
	if home and home ~= "" then
		config_home = home .. "/.config"
	end
end

local function has_shell(path)
	if not path or path == "" then
		return false
	end
	local shell = io.open(path .. "/shell.qml", "r")
	if not shell then
		return false
	end
	shell:close()
	return true
end

-- Honor an explicit path first, then prefer the checkout beside this config,
-- and finally use the packaged installation.
local configured_path = os.getenv("TIDE_ISLAND_QML_PATH")
if has_shell(configured_path) then
	hl.env("TIDE_ISLAND_QML_PATH", configured_path)
elseif config_home and has_shell(config_home .. "/qml") then
	hl.env("TIDE_ISLAND_QML_PATH", config_home .. "/qml")
elseif has_shell("/usr/share/tide-island") then
	hl.env("TIDE_ISLAND_QML_PATH", "/usr/share/tide-island")
else
	-- Clear a stale inherited override; the launcher can then use its install
	-- prefix fallback instead of trying to load a path without shell.qml.
	hl.env("TIDE_ISLAND_QML_PATH", "")
end

hl.bind("Print", function()
    hl.exec_cmd("flameshot gui")
end)
