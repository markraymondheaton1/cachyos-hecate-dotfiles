import QtQuick
import Quickshell.Io
import qs.config
import qs.components

Pill {
    id: root
    widget: "capslock"
    property bool capsOn: false

    visible: capsOn
    icon: Theme.icon.keyboard
    label: "CAPS LOCK"
    fg: "#ffffff"
    color: "#ff2a2a"
    tooltip: "Caps Lock is ON (Dareu EK98 Pro)"

    Process {
        id: checkCaps
        command: ["sh", "-c", "hyprctl devices -j | grep -q '\"capsLock\": true' && echo 1 || echo 0"]
        stdout: SplitParser {
            onRead: data => { root.capsOn = (data.trim() === "1") }
        }
    }

    Timer {
        interval: 250
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!checkCaps.running) checkCaps.running = true
        }
    }
}
