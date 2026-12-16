local config = [==[
$font = Noto Sans

general {
    hide_cursor = true
}

background {
    monitor =
    path = screenshot
    color = rgba(10, 20, 20, 0.35)
    blur_passes = 3
    blur_size = 8
    noise = 0.02
    contrast = 0.9
    brightness = 0.78
    vibrancy = 0.12
}

label {
    monitor =
    text = cmd[update:1000] date +"%-I:%M%p"
    color = rgb(224, 232, 241)
    font_size = 68
    font_family = $font
    halign = center
    valign = center
    position = 0, 70
}

label {
    monitor =
    text = cmd[update:60000] echo "Hi there, $(id -un)"
    color = rgba(220, 230, 235, 0.88)
    font_size = 12
    font_family = $font
    halign = center
    valign = center
    position = 0, -25
}

input-field {
    monitor =
    size = 230, 32
    outline_thickness = 1
    rounding = 16
    inner_color = rgba(10, 18, 19, 0.58)
    outer_color = rgba(190, 215, 216, 0.22)
    font_color = rgb(238, 242, 245)
    font_family = $font
    placeholder_text = Input Password...
    fade_on_empty = false
    dots_size = 0.22
    dots_spacing = 0.3
    position = 0, -80
    halign = center
    valign = center
}
]==]

local escapedConfig = config:gsub("'", "'\\''")
return "tmp=$(mktemp) || exit 1; printf '%s' '"
	.. escapedConfig
	.. "' > \"$tmp\" || { rm -f \"$tmp\"; exit 1; }; hyprlock --config \"$tmp\"; result=$?; rm -f \"$tmp\"; exit $result"
