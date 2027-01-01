import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import qs.config
import qs.components

Panel {
    id: root
    name: "hint"
    kind: "modal"
    contentWidth: Theme.px(640)
    contentHeight: Theme.px(560)

    readonly property string file: Config.expand("~/.config/hypr/configs/keybinds.lua")
    property var entries: []

    readonly property var names: ({
        super: "Super", shift: "Shift", ctrl: "Ctrl", alt: "Alt", "return": "↵", space: "Space", tab: "Tab",
        left: "←", right: "→", up: "↑", down: "↓", print: "PrtSc", "delete": "Del", escape: "Esc",
        bracketleft: "[", bracketright: "]", minus: "−", equal: "=", comma: ",", period: ".", slash: "/",
        semicolon: ";", apostrophe: "'", grave: "`", backslash: "\\", mouse_down: "Scroll ↓", mouse_up: "Scroll ↑",
        "mouse:272": "Left click", "mouse:273": "Right click"
    })

    function keyLabel(k) {
        const n = names[k.toLowerCase()]
        if (n) return n
        if (/^xf86/i.test(k)) return k.slice(4).replace(/([a-z])([A-Z])/g, "$1 $2")
        return k.length === 1 ? k.toUpperCase() : k
    }

    function parse(src) {
        const out = []
        let category = "General"
        for (const line of src.split("\n")) {
            const head = line.match(/^--\/\s*(.*?)\s*(?:\(.*\))?\s*$/)
            if (head) { category = head[1]; continue }
            const m = line.match(/^hl\.bind\(\s*((?:mainMod|"[^"]*")(?:\s*\.\.\s*(?:mainMod|"[^"]*"))*)\s*,.*\)\s*--\s*(\S.*?)\s*$/)
            if (!m) continue
            const rawKeys = m[1].split("..").map(s => s.trim()).map(s => s === "mainMod" ? "SUPER" : s.slice(1, -1)).join("")
            const keys = rawKeys.split(/\s*\+\s*/).filter(k => k).map(keyLabel)
            out.push({ category: category, keys: keys, keyText: keys.join(" + "), desc: m[2] })
        }
        return out
    }

    FileView {
        path: root.file
        watchChanges: true
        printErrors: false
        onFileChanged: reload()
        onLoaded: root.entries = root.parse(text())
        onLoadFailed: root.entries = []
    }

    ColumnLayout {
        spacing: Theme.px(12)

        SearchField {
            id: search
            Layout.fillWidth: true
            icon: Theme.icon.keyboard
            placeholderText: "Filter keybinds (e.g. OpenCode, WebUI, workspace, screenshot)..."
            focus: true
            Keys.onDownPressed: list.incrementCurrentIndex()
            Keys.onUpPressed: list.decrementCurrentIndex()
        }

        ListView {
            id: list
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: Theme.px(4)
            highlightMoveDuration: Theme.animFast
            highlightResizeDuration: Theme.animFast
            highlight: Rectangle { radius: Theme.radiusSmall; color: Theme.layerHigh }

            model: ScriptModel {
                values: {
                    const q = search.text.trim().toLowerCase()
                    if (!q) return root.entries
                    return root.entries.filter(e =>
                        e.desc.toLowerCase().includes(q) ||
                        e.keyText.toLowerCase().includes(q) ||
                        e.category.toLowerCase().includes(q)
                    )
                }
            }
            Connections { target: search; function onTextChanged() { list.currentIndex = 0 } }

            delegate: Item {
                id: rowItem
                required property var modelData
                width: ListView.view.width
                implicitHeight: Theme.px(40)

                StateLayer { id: hover; radius: Theme.radiusSmall; onClicked: list.currentIndex = index }

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: Theme.px(12)
                    anchors.rightMargin: Theme.px(12)
                    spacing: Theme.px(12)

                    StyledText {
                        Layout.fillWidth: true
                        text: modelData.desc
                        elide: Text.ElideRight
                    }

                    Row {
                        spacing: Theme.px(4)
                        Repeater {
                            model: modelData.keys
                            Rectangle {
                                required property string modelData
                                implicitWidth: Math.max(Theme.px(26), cap.implicitWidth + Theme.px(12))
                                implicitHeight: Theme.px(24)
                                radius: Theme.radiusTiny
                                color: Theme.layerHigh
                                StyledText {
                                    id: cap
                                    anchors.centerIn: parent
                                    text: modelData
                                    font.pixelSize: Theme.fontSmall
                                    font.weight: Font.Medium
                                    color: Theme.primary
                                }
                            }
                        }
                    }
                }
            }

            ColumnLayout {
                anchors.centerIn: parent
                visible: !list.count
                spacing: Theme.gap
                Icon { Layout.alignment: Qt.AlignHCenter; text: Theme.icon.keyboard; font.pixelSize: Theme.px(40); color: Theme.alpha(Theme.on_surface_variant, 0.6) }
                StyledText { Layout.alignment: Qt.AlignHCenter; text: "No matching keybinds"; color: Theme.on_surface_variant }
            }
        }

        RowLayout {
            Layout.leftMargin: Theme.px(4)
            Hints { keys: [["↑↓", "scroll"], ["esc", "close"]] }
            Item { Layout.fillWidth: true }
            StyledText {
                text: `${list.count} shortcut${list.count === 1 ? "" : "s"}`
                color: Theme.on_surface_variant
                font.pixelSize: Theme.fontSmall
            }
        }
    }
}
