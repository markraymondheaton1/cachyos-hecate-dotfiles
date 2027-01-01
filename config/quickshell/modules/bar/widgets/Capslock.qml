import QtQuick
import Quickshell.Io
import qs.config
import qs.components

// Bright red-orange Caps Lock warning badge for Dareu EK98 Pro.
// Stays completely hidden when off; appears immediately when any keyboard Caps Lock LED is active.
Pill {
    id: root
    widget: "capslock"
    property bool capsOn: false

    visible: capsOn
    icon: "  "
    label: "CAPS LOCK"
    fg: "#FFFFFF"
    color: "#FF3B30"
    tooltip: "Caps Lock is ON (Dareu EK98 Pro)"

    Process {
        id: checkProc
        command: ["sh", "-c", "grep -q '^1$' /sys/class/leds/*::capslock/brightness 2>/dev/null && echo 1 || echo 0"]
        stdout: SplitParser {
            onRead: data => {
                root.capsOn = (data.trim() === "1")
            }
        }
    }

    Timer {
        interval: 200
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!checkProc.running) checkProc.running = true
    }
}
