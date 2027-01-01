import qs.config
import qs.components

// Clickable "Hint!" pill that toggles the searchable Hyprland keybinds panel.
Pill {
    widget: "hint"
    panel: "hint"
    icon: Theme.icon.keyboard
    label: "Hint!"
    fg: Config.color(widget, "color", Theme.primary)
    tooltip: "Keybind Hints (Super + /)"
}
