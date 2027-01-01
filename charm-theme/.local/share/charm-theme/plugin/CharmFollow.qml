import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.Services
import "drawing.js" as Drawing
import "jump.js" as Jump

// Installed by charm-theme. Picking a Charm wallpaper animates it into place and switches the theme ("charm-theme follow").
// Dux can only fade between two pictures, so a layer just above its wallpaper shows the same picture as a drawing that can move, and goes away again.
PluginComponent {
    id: root

    property string current: ""                                 // "green", "purple-raw", ... or "" for any other wallpaper
    property string next: ""                                    // picked while an animation was running
    property var own: []                                        // wallpapers you replaced with a picture of your own: those can't be animated
    property string from: "green"
    property string to: "green"
    property real now: 0
    readonly property int length: Jump.times(from, to).length
    // The bar, gaps and corners change as the cat lands. "follow" needs this long to get there.
    readonly property int lead: 90
    property bool showing: false
    property int wait: 50                                       // before the animation starts: until the layer is on screen, or the picker is gone

    Component.onCompleted: current = nameOf(SessionData.wallpaperPath) // set once, a binding would already hold the new one in changed()

    function nameOf(path) {
        const found = String(path).match(/\/dms\/charm\/wallpapers\/charm-([a-z]+)(-raw)?\.png$/);
        return found && found[1] in Drawing.colours ? found[1] + (found[2] ?? "") : "";
    }

    function follow() {
        Quickshell.execDetached([Quickshell.env("HOME") + "/.local/bin/charm-theme", "follow"]);
    }

    function changed() {
        const path = SessionData.wallpaperPath;
        if (!path)
            return; // charm-theme clears the wallpaper for a moment to make Dux load a changed picture
        const name = nameOf(path), drawn = name && current && !own.includes(name) && !own.includes(current) && !SessionData.perMonitorWallpaper;
        listOwn.running = true;
        if (!drawn) {
            motion.stop();
            showing = false;
            next = "";
            current = name;
            follow();
        } else if (motion.running && now < length) {
            next = name;
        } else if (name !== current) {
            animate(name);
        }
    }

    // The wallpaper pickers, in Dux's settings and its dashboard, would be right in front of the animation.
    function closePickers() {
        const settings = PopoutService.settingsModal?.visible ?? false, dash = PopoutService.dankDashPopout?.dashVisible ?? false;
        if (settings)
            PopoutService.closeSettings();
        if (dash)
            PopoutService.closeDankDash();
        return settings || dash;
    }

    function animate(name) {
        motion.stop();
        wait = closePickers() ? 150 : 50;
        from = current;
        to = name;
        current = name;
        now = 0;
        showing = true;
        motion.start();
    }

    function arrived() {
        const name = next;
        next = "";
        if (name && name !== current)
            animate(name);
    }

    Connections {
        target: SessionData
        function onWallpaperPathChanged() {
            root.changed();
        }
    }

    SequentialAnimation {
        id: motion
        PauseAnimation { duration: root.wait }
        ParallelAnimation {
            NumberAnimation { target: root; property: "now"; from: 0; to: root.length; duration: root.length }
            SequentialAnimation {
                PauseAnimation { duration: Math.max(0, Jump.times(root.from, root.to).landing - root.lead) }
                ScriptAction { script: root.follow() }
            }
        }
        ScriptAction { script: Qt.callLater(root.arrived) }
        PauseAnimation { duration: SessionData.wallpaperTransitionDuration + 800 } // Dux is still fading underneath
        ScriptAction { script: root.showing = false }
    }

    Process {
        id: listOwn
        running: true
        command: ["ls", Quickshell.env("HOME") + "/.local/share/charm-theme/wallpapers"]
        stdout: StdioCollector {
            onStreamFinished: root.own = text.split("\n").filter(f => f.endsWith(".png")).map(f => f.slice(0, -4))
        }
    }

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: layer
            required property var modelData
            screen: modelData
            visible: root.showing
            color: Drawing.back
            WlrLayershell.layer: WlrLayer.Background
            WlrLayershell.namespace: "dms:charm-wallpaper"
            WlrLayershell.exclusionMode: ExclusionMode.Ignore
            anchors { top: true; bottom: true; left: true; right: true }
            mask: Region {} // clicks go through to Dux's wallpaper

            CharmDrawing {
                anchors.centerIn: parent
                scale: Math.max(layer.width / width, layer.height / height)
                from: root.from
                to: root.to
                now: root.now
            }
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
