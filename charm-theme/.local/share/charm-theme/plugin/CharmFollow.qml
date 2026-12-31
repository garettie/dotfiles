import Quickshell
import QtQuick
import qs.Common
import qs.Modules.Plugins

// Installed by charm-theme. "follow" does nothing unless the new wallpaper is one of the Charm ones.
PluginComponent {
    Connections {
        target: SessionData
        function onWallpaperPathChanged() {
            Quickshell.execDetached([Quickshell.env("HOME") + "/.local/bin/charm-theme", "follow"]);
        }
    }
}
