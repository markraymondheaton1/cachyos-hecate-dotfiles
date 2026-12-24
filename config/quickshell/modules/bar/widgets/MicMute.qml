import QtQuick
import Quickshell
import Quickshell.Io
import qs.config
import qs.components

Pill {
    id: root
    widget: "micmute"
    property bool muted: false

    visible: muted
    icon: Theme.icon.micOff
    label: "MIC MUTED"
    fg: "#111111"
    color: "#ff9f0a"
    tooltip: "Microphone is MUTED · Left-click to unmute"

    onClicked: {
        Quickshell.execDetached(["wpctl", "set-mute", "@DEFAULT_AUDIO_SOURCE@", "0"])
        root.muted = false
    }

    Process {
        id: checkMic
        command: ["sh", "-c", "wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2>/dev/null | grep -q 'MUTED' && echo 1 || echo 0"]
        stdout: SplitParser {
            onRead: data => { root.muted = (data.trim() === "1") }
        }
    }

    Timer {
        interval: 400
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!checkMic.running) checkMic.running = true
        }
    }
}
