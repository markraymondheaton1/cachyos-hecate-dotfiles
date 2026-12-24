--  _   _ _____ ____    _  _____ _____
-- | | | | ____/ ___|  / \|_   _| ____|     /\_/\
-- | |_| |  _|| |     / _ \ | | |  _|      ( o.o )
-- |  _  | |__| |___ / ___ \| | | |___      > ^ <
-- |_| |_|_____\____/_/   \_\_| |_____|
--
-- 🚀 MONITORS CONFIGURATION
-- -----------------------------------------
-- 📚 Wiki: https://wiki.hypr.land/Configuring/Monitors/
-- syntax monitor = name, resolution, position, scale
-- 💡 Quick Tips:
--    - Define monitor resolutions, scaling, and positions.
--    - Example: `monitor = eDP-1,1920x1080@60,0x0,1`
--    - Ensure names match `hyprctl monitors` output.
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
