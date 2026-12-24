--  _   _ _____ ____    _  _____ _____
-- | | | | ____/ ___|  / \|_   _| ____|     /\_/\
-- | |_| |  _|| |     / _ \ | | |  _|      ( o.o )
-- |  _  | |__| |___ / ___ \| | | |___      > ^ <
-- |_| |_|_____\____/_/   \_\_| |_____|
--
-- 🚀 MONITORS CONFIGURATION
-- -----------------------------------------

hl.monitor({
    output = "HDMI-A-1",
    mode = "3840x2160@60",
    position = "0x0",
    scale = 1.5,
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "3840x2160@60",
    position = "auto",
    scale = 1.5,
    mirror = "HDMI-A-1",
})

hl.monitor({
    output = "DP-3",
    mode = "3840x2160@60",
    position = "0x1440",
    scale = 1.5,
    bitdepth = 10,
    supports_hdr = 1,
    cm = "hdr",
    sdr_eotf = "srgb",
    sdrbrightness = 1.35,
    sdrsaturation = 1.35,
})

-- Primary workspaces (1-5) on DP-3 (bottom monitor), secondary (6-10) on HDMI-A-1 (top TV)
for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "DP-3", default = (i == 1) })
end
for i = 6, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-1", default = (i == 6) })
end
