-- Dark Academia: optional window motion and shape for Hyprland.
--
-- A study at night. The focused window sits under the lamp and the rest fall
-- into shadow; shadows are warm and long, like a candle's; corners are a book
-- cover's, barely worn; and switching workspaces is turning a page, unhurried.
--
-- Omarchy never loads Lua from a theme installed with `omarchy theme install`,
-- so this file is opt-in. See "Window motion" in the README for the three
-- lines that load it only while Dark Academia is active.
--
-- The border colours repeat `hyprland_active_border` and
-- `hyprland_inactive_border` from colors.toml, so the file also works as a
-- theme's own hyprland.lua. A glass toggle loaded after it (such as the dock's)
-- replaces the blur below with its own; that is expected.

---@diagnostic disable-next-line: undefined-global
local hl = hl
---@diagnostic disable-next-line: undefined-global
local o = o

-- Old gold fading into sealing wax, on the diagonal: a book's gilded edge.
local active_border_color = { colors = { "rgba(d8b46aff)", "rgba(8e3b2fff)" }, angle = 135 }
-- Leather in the shadows.
local inactive_border_color = "rgba(3b2b21cc)"

hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 14,
    border_size = 2,

    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    -- A cover's corner: rounded, but only just.
    rounding = 6,
    rounding_power = 2.0,

    -- The lamp: the focused window in full light, the rest a little dimmed.
    dim_inactive = true,
    dim_strength = 0.14,

    active_opacity = 1.0,
    inactive_opacity = 1.0,

    -- Candle shadow: warm, long, falling downwards.
    shadow = {
      enabled = true,
      range = 28,
      render_power = 3,
      offset = { 0, 8 },
      color = "rgba(060302d9)",
      color_inactive = "rgba(06030299)",
    },

    -- For translucent windows: a soft blur with a little grain, like paper.
    blur = {
      enabled = true,
      size = 6,
      passes = 3,
      noise = 0.03,
      contrast = 1.0,
      brightness = 0.72,
      vibrancy = 0.12,
      vibrancy_darkness = 0.3,
      new_optimizations = true,
      xray = false,
      popups = true,
    },
  },

  misc = { background_color = "rgb(0b0806)" },
})

-- Motion: no bounce, no hurry.
--
--   quill   leaves quickly and settles softly: windows appearing or moving
--   ember   dies down slowly: whatever is leaving
--   page    starts slow, turns and lands: switching workspaces
hl.curve("darkAcademiaQuill", { type = "bezier", points = { { 0.25, 0.1 }, { 0.25, 1.0 } } })
hl.curve("darkAcademiaEmber", { type = "bezier", points = { { 0.4, 0.0 }, { 0.6, 1.0 } } })
hl.curve("darkAcademiaPage", { type = "bezier", points = { { 0.65, 0.0 }, { 0.35, 1.0 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "darkAcademiaQuill", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "darkAcademiaEmber", style = "popin 92%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, bezier = "darkAcademiaQuill", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 6, bezier = "darkAcademiaQuill" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3, bezier = "darkAcademiaQuill" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3, bezier = "darkAcademiaEmber" })
-- The lamp follows the focus: the shadow comes and goes slowly.
hl.animation({ leaf = "fadeDim", enabled = true, speed = 5, bezier = "darkAcademiaEmber" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 5, bezier = "darkAcademiaEmber" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.5, bezier = "darkAcademiaPage", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4, bezier = "darkAcademiaPage", style = "slidevert" })

-- Nearly opaque windows: this is a study, not a greenhouse. Browsers and media
-- players already leave this tag in Omarchy's own config.
o.window({ tag = "default-opacity" }, { opacity = "0.98 0.96" })
-- Terminals stay fully opaque, so the text keeps its contrast.
o.window({ tag = "terminal" }, { opacity = "1.0 1.0" })
