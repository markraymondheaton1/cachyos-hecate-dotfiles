-- 🚀 MONITORS CONFIGURATION
-- -----------------------------------------

hl.monitor({
    output = "HDMI-A-1",
    mode = "3840x2160@60.0",
    position = "7958x3588",
    scale = 1.5,
    vrr = 0,
})

hl.monitor({
    output = "DP-1",
    mode = "3840x2160@60.0",
    position = "7958x5028",
    scale = 1.5,
    vrr = 0,
    bitdepth = 10,
    supports_hdr = 1,
    cm = "hdr",
    sdr_eotf = "srgb",
    sdrbrightness = 1.35,
    sdrsaturation = 1.35,
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "3840x2160@60.0",
    position = "5398x3588",
    scale = 1.5,
    mirror = "HDMI-A-1",
    vrr = 0,
})

-- Primary workspaces (1-5) on DP-1 (bottom monitor), secondary (6-10) on HDMI-A-1 (top TV)
for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "DP-1", default = (i == 1) })
end
for i = 6, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-1", default = (i == 6) })
end
