-- 27" Samsung LS27H70xE (Primary Bottom Monitor)
hl.monitor({
    output = "DP-1",
    mode = "3840x2160@60",
    position = "0x1440",
    scale = 1.5,
    vrr = 0
})

-- Samsung 4K TV #1 (Stacked Above DP-1)
hl.monitor({
    output = "HDMI-A-1",
    mode = "3840x2160@60",
    position = "0x0",
    scale = 1.5,
    vrr = 0
})

-- Samsung 4K TV #2 (Mirrors HDMI-A-1)
hl.monitor({
    output = "HDMI-A-2",
    mode = "3840x2160@60",
    position = "0x0",
    scale = 1.5,
    mirror = "HDMI-A-1",
    vrr = 0
})
