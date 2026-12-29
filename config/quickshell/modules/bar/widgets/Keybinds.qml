import QtQuick
import Quickshell
import qs.config
import qs.components

Pill {
    widget: "keybinds"
    icon: "\udb80\udf0c"
    label: "Hint!"
    tooltip: "Click to view Hyprland keybinds"
    border.width: 1
    border.color: Theme.alpha(Theme.primary, 0.55)
    gradient: Gradient {
        orientation: Gradient.Horizontal
        GradientStop { position: 0.0; color: Theme.alpha(Theme.primary, 0.25) }
        GradientStop { position: 1.0; color: Theme.alpha(Theme.tertiary, 0.25) }
    }
    onClicked: Quickshell.execDetached(["bash", "-c", "~/.config/hecate/scripts/keybind-hint.sh"])
}
