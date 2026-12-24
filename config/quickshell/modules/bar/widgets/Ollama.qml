import QtQuick
import Quickshell
import Quickshell.Io
import qs.config
import qs.components

Pill {
    id: root
    widget: "ollama"

    property string rawModel: ""
    property string shortLabel: ""
    property string details: ""

    visible: rawModel !== ""
    icon: Theme.icon.cpu ?? Theme.icon.monitor
    label: shortLabel
    fg: Config.color(widget, "color", Theme.primary)
    color: Config.color(widget, "background", Theme.alpha(Theme.primary, 0.16))
    tooltip: rawModel !== ""
        ? `Ollama Active: ${details}\nLeft-click: Unload from VRAM · Right-click: Open WebUI`
        : "Ollama idle"

    onClicked: {
        if (root.rawModel !== "") {
            Quickshell.execDetached([
                "sh", "-c",
                `ollama stop "${root.rawModel}" && notify-send -t 2500 "Ollama" "Unloaded ${root.rawModel} from VRAM"`
            ])
            root.rawModel = ""
        }
    }

    onRightClicked: Quickshell.execDetached([
        "sh", "-c",
        "uwsm app -- xdg-open http://localhost:8080"
    ])

    Process {
        id: pollOllama
        command: ["sh", "-c", "ollama ps 2>/dev/null | awk 'NR==2 {print $1 \"|\" $3 \" \" $4 \"|\" $5 \" \" $6}'"]
        stdout: SplitParser {
            onRead: data => {
                const line = data.trim()
                if (!line) {
                    root.rawModel = ""
                    root.shortLabel = ""
                    root.details = ""
                    return
                }
                const parts = line.split("|")
                const name = parts[0] || ""
                root.rawModel = name
                root.shortLabel = name
                    .replace("deepseek-r1:", "R1-")
                    .replace(":latest", "")
                    .toUpperCase()
                root.details = `${name} (${parts[1] || ""}, ${parts[2] || ""})`.replace(", )", ")")
            }
        }
    }

    Timer {
        interval: 2500
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!pollOllama.running) pollOllama.running = true
        }
    }
}
