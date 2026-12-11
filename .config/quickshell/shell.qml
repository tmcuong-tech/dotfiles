import Quickshell
import Quickshell.Io

ShellRoot {
    id: root

    // Keep single instances; windows toggle visibility via IPC/properties.
    Bar {}
    Notifications {}
    Lockscreen { id: lockscreen }
    Launcher { id: launcher }
    PowerMenu { id: powerMenu }
    WallpaperPicker { id: wallpaperPicker }

    IpcHandler {
        target: "lock"
        function activate(): void { lockscreen.locked = true }
    }

    IpcHandler {
        target: "launcher"
        function toggle(): void { launcher.isOpen = !launcher.isOpen }
        function open(): void { launcher.isOpen = true }
        function close(): void { launcher.isOpen = false }
    }

    IpcHandler {
        target: "power"
        function toggle(): void { powerMenu.isOpen = !powerMenu.isOpen }
        function open(): void { powerMenu.isOpen = true }
        function close(): void { powerMenu.isOpen = false }
    }

    IpcHandler {
        target: "wallpaper"
        function toggle(): void { wallpaperPicker.isOpen = !wallpaperPicker.isOpen }
        function open(): void { wallpaperPicker.isOpen = true }
        function close(): void { wallpaperPicker.isOpen = false }
    }
}
