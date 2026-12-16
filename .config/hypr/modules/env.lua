-- https://wiki.hypr.land/configuring/core/environment-variables/
local existingPath = os.getenv("PATH") or ""
local systemPath = "/usr/local/bin:/usr/bin:/bin:/usr/local/sbin:/usr/sbin:/sbin"
hl.env("PATH", systemPath .. (existingPath ~= "" and ":" .. existingPath or ""))

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
