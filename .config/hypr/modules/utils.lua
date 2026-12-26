-- Portable helper utilities for multi-machine Hyprland configs.
local M = {}

function M.shell_quote(value)
	return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

function M.home_dir()
	return os.getenv("HOME") or ""
end

function M.config_dir()
	local config = os.getenv("XDG_CONFIG_HOME")
	if config and config ~= "" then
		return config
	end
	return M.home_dir() .. "/.config"
end

function M.data_dir()
	local data = os.getenv("XDG_DATA_HOME")
	if data and data ~= "" then
		return data
	end
	return M.home_dir() .. "/.local/share"
end

function M.file_exists(path)
	if not path or path == "" then
		return false
	end
	local file = io.open(path, "r")
	if not file then
		return false
	end
	file:close()
	return true
end

function M.is_executable(path)
	if not path or path == "" then
		return false
	end
	local ok, _, code = os.execute("test -x " .. M.shell_quote(path) .. " >/dev/null 2>&1")
	return ok == true or code == 0
end

function M.has_cmd(cmd)
	if not cmd or cmd == "" then
		return false
	end
	-- Extract the executable token in case a full command with flags is passed.
	local bin = cmd:match("^%s*(%S+)")
	if not bin then
		return false
	end
	if bin:sub(1, 1) == "/" then
		return M.is_executable(bin)
	end
	local ok, _, code = os.execute("command -v " .. M.shell_quote(bin) .. " >/dev/null 2>&1")
	if ok == true or code == 0 then
		return true
	end
	-- Display managers do not always include ~/.local/bin in PATH at config load.
	local local_bin = M.home_dir() .. "/.local/bin/" .. bin
	return M.home_dir() ~= "" and M.is_executable(local_bin)
end

function M.resolve_cmd(bin)
	if not bin or bin == "" then
		return nil
	end
	if bin:sub(1, 1) == "/" then
		return M.is_executable(bin) and bin or nil
	end
	local ok, _, code = os.execute("command -v " .. M.shell_quote(bin) .. " >/dev/null 2>&1")
	if ok == true or code == 0 then
		return bin
	end
	local local_bin = M.home_dir() .. "/.local/bin/" .. bin
	if M.home_dir() ~= "" and M.is_executable(local_bin) then
		return local_bin
	end
	return nil
end

function M.first_cmd(candidates, fallback)
	for _, candidate in ipairs(candidates) do
		local bin = type(candidate) == "table" and candidate.bin or candidate
		local resolved = M.resolve_cmd(bin)
		if resolved then
			if type(candidate) == "table" then
				return candidate.cmd
			end
			return resolved
		end
	end
	return fallback
end

function M.first_existing_dir(candidates, marker_file, fallback)
	for _, dir in ipairs(candidates) do
		if dir and dir ~= "" and M.file_exists(dir .. "/" .. marker_file) then
			return dir
		end
	end
	return fallback
end

function M.user_dirs()
	local home = M.home_dir()
	local dirs = {}
	local file = io.open(M.config_dir() .. "/user-dirs.dirs", "r")
	if not file then
		return dirs
	end
	for line in file:lines() do
		local name, value = line:match('^XDG_(%u+)_DIR="(.*)"$')
		if name then
			local rest = value:match("^%$HOME(.*)$")
			dirs[name] = (rest and (home .. rest) or value):gsub("\\(.)", "%1")
		end
	end
	file:close()
	return dirs
end

-- Wrap a command so it only starts once per user session.
-- Uses `pgrep -u "$(id -u)" -f` when the process name exceeds Linux's 15-char
-- TASK_COMM_LEN limit (e.g. polkit-gnome-authentication-agent-1), where
-- `pgrep -x` would always fail to match and respawn duplicates.
function M.exec_once_guarded(proc_name, cmd)
	local matcher
	if #proc_name > 15 then
		matcher = "pgrep -u \"$(id -u)\" -f " .. M.shell_quote(proc_name)
	else
		matcher = "pgrep -u \"$(id -u)\" -x " .. M.shell_quote(proc_name)
	end
	return matcher .. " >/dev/null 2>&1 || (" .. cmd .. ")"
end

return M
