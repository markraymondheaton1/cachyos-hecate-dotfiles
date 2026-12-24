import QtQuick
import Quickshell
import Quickshell.Io
import qs.config
import qs.components

Pill {
    id: root
    widget: "gpu"

    property string util: "0"
    property string vramUsed: "0.0"
    property string vramTotal: "16.0"
    property string tempF: "—"
    property string powerW: "—"
    property string gpuName: "RTX 5080"

    icon: Theme.icon.monitor
    label: `${util}% · ${vramUsed}G · ${tempF}°F`
    tooltip: `${gpuName}: ${util}% Load · ${vramUsed}/${vramTotal} GB VRAM · ${tempF}°F · ${powerW}W\nLeft-click: nvtop · Right-click: btop`

    onClicked: Quickshell.execDetached([
        "sh", "-c",
        "uwsm app -- kitty --hold -e nvtop"
    ])

    onRightClicked: Quickshell.execDetached([
        "sh", "-c",
        "uwsm app -- kitty -e btop"
    ])

    Process {
        id: pollGpu
        command: [
            "nvidia-smi",
            "--query-gpu=name,utilization.gpu,memory.used,memory.total,temperature.gpu,power.draw",
            "--format=csv,noheader,nounits"
        ]
        stdout: SplitParser {
            onRead: data => {
                const p = data.trim().split(",").map(s => s.trim())
                if (p.length >= 6) {
                    root.gpuName = p[0].replace("NVIDIA GeForce ", "")
                    root.util = p[1]
                    root.vramUsed = (parseFloat(p[2]) / 1024).toFixed(1)
                    root.vramTotal = (parseFloat(p[3]) / 1024).toFixed(0)
                    const c = parseFloat(p[4])
                    root.tempF = isNaN(c) ? "—" : Math.round(c * 9 / 5 + 32).toString()
                    const w = parseFloat(p[5])
                    root.powerW = isNaN(w) ? "—" : Math.round(w).toString()
                }
            }
        }
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            if (!pollGpu.running) pollGpu.running = true
        }
    }
}
