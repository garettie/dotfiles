import Quickshell
import Quickshell.Io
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

    // Dux's own "settings set" refuses lists such as the bar layout, so charm-theme changes its look through this.
    IpcHandler {
        target: "charm"

        function ping(): string {
            return "ok";
        }

        function set(json: string): string {
            try {
                const values = JSON.parse(json);
                const unknown = Object.keys(values).filter(key => !SettingsData.hasSetting(key));
                if (unknown.length > 0)
                    return "unknown settings: " + unknown.join(", ");
                for (const key in values) {
                    if (JSON.stringify(SettingsData[key]) !== JSON.stringify(values[key]) && !SettingsData.set(key, values[key]))
                        return "refused " + key;
                }
                return "ok";
            } catch (e) {
                return "error: " + e;
            }
        }
    }
}
