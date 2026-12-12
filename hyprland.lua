-- Weyland-Yutani — Hyprland 0.55+ (Lua) theme surface.
-- Art direction: the Nostromo's MU-TH-UR terminals. Smoked slab consoles,
-- squared bezels, teal phosphor CRTs, hazard-yellow focus. Everything
-- is corporate hardware: blunt, dense, mechanical. Nothing bounces.
-- Theme-scoped: visual values only. Layout, binds, and input stay upstream.

-- Palette (mirrors colors.toml)
local data_teal = "56b997" -- telemetry / information / links
local phosphor = "45a86f" -- live CRT phosphor (success/live)
local hazard = "d8c638" -- focus / warning / sealed systems
local ash = "748077" -- unpowered chassis grey
local panel = "151a16" -- lighter_bg: console panel plastic
local void = "0a0c0a" -- bg

-- The focused window is a powered console: hazard status lamp into teal
-- telemetry. Unfocused windows are switched-off monitors.
local active_border_color = {
	colors = { "rgba(" .. hazard .. "ee)", "rgba(" .. data_teal .. "ee)" },
	angle = 90,
}
local inactive_border_color = "rgba(" .. ash .. "88)"

-- A locked group is a sealed container: hazard stripe, do not tamper.
local locked_border_color = {
	colors = { "rgba(" .. hazard .. "ee)", "rgba(" .. data_teal .. "ee)" },
	angle = 90,
}

hl.config({
	general = {
		-- Ship interiors are cramped. Windows sit close, like racked equipment.
		gaps_in = 12,
		gaps_out = 24,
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
			border_locked_active = locked_border_color,
			border_locked_inactive = inactive_border_color,
		},

		-- Groupbar tabs as cargo-manifest labels: squared, monospaced, dense.
		groupbar = {
			font_family = "monospace",
			font_size = 11,
			font_weight_active = "bold",
			font_weight_inactive = "normal",
			height = 22,
			indicator_height = 0,
			gradient_rounding = 0,
			gradients = true,
			text_color = "rgba(" .. hazard .. "ff)",
			text_color_inactive = "rgba(" .. ash .. "ff)",
			col = {
				active = "rgba(" .. data_teal .. "cc)",
				inactive = "rgba(" .. panel .. "cc)",
				locked_active = "rgba(" .. hazard .. "cc)",
				locked_inactive = "rgba(" .. panel .. "cc)",
			},
		},
	},

	decoration = {
		-- A restrained radius softens the equipment frames without turning them into glass UI.
		rounding = 6,

		-- Unfocused windows power down a step, like monitors left running
		-- in an empty mess hall.
		dim_inactive = true,
		dim_strength = 0.18,

		-- Dark CRT glass: a little grain (phosphor noise), low brightness,
		-- barely any color bleed.
		blur = {
			enabled = true,
			size = 4,
			passes = 2,
			noise = 0.07,
			contrast = 1.05,
			brightness = 0.6,
			vibrancy = 0.20,
			popups = true,
		},

		-- The focused window glows instead of casting a drop shadow:
		-- centered green phosphor bleed, like screen light on a dark console.
		shadow = {
			enabled = true,
			range = 18,
			render_power = 4,
			offset = "0 0",
			color = "rgba(" .. phosphor .. "38)",
			color_inactive = "rgba(" .. void .. "66)",
		},
	},

	animations = {
		enabled = true,
	},
})

-- Motion language: servos and relays, not springs. Sharp mechanical
-- deceleration in; phosphor persistence out (quick drop, lingering trail).
hl.curve("wyServo", { type = "bezier", points = { { 0.20, 1.00 }, { 0.40, 1.00 } } })
hl.curve("wyRelay", { type = "bezier", points = { { 0.40, 0.00 }, { 0.60, 1.00 } } })
hl.curve("wyPhosphor", { type = "bezier", points = { { 0.20, 0.60 }, { 0.60, 1.00 } } })
hl.curve("wyLinear", { type = "bezier", points = { { 0.00, 0.00 }, { 1.00, 1.00 } } })

hl.animation({ leaf = "global", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "wyServo" })
-- Idle scan: the active border's gradient sweeps slowly, a system that is
-- never quite asleep. Costs continuous redraw on the focused border;
-- set enabled = false here if running on battery.
hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "wyLinear", style = "loop" })
hl.animation({ leaf = "windows", enabled = true, speed = 3, bezier = "wyServo", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.5, bezier = "wyServo", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.2, bezier = "wyPhosphor", style = "popin 90%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3, bezier = "wyServo" })
hl.animation({ leaf = "fade", enabled = true, speed = 3, bezier = "wyServo" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 2.5, bezier = "wyServo" })
-- CRT afterglow: closing windows decay a beat slower than they arrive.
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.6, bezier = "wyPhosphor" })
hl.animation({ leaf = "layers", enabled = true, speed = 3, bezier = "wyServo" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "wyServo", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.8, bezier = "wyPhosphor", style = "fade" })
-- Workspaces move like a cargo bay door: constant-speed mechanical travel.
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.5, bezier = "wyRelay", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3, bezier = "wyServo", style = "slidevert" })

-- System overlays are readouts, not glass: keep them crisp and full-power.
hl.window_rule({
	name = "weyland-yutani-walker-readout",
	no_blur = true,
	no_dim = true,
	match = { class = "^(walker)$" },
})

hl.window_rule({
	name = "weyland-yutani-swayosd-readout",
	no_blur = true,
	no_dim = true,
	match = { class = "^(swayosd)$" },
})

-- Video feeds stay at full signal even when unfocused.
hl.window_rule({
	name = "weyland-yutani-media-full-signal",
	no_dim = true,
	opacity = "1.0 override 1.0 override",
	match = {
		class = "(brave|chromium|google-chrome|firefox).*",
		title = ".*(YouTube|Netflix|Prime Video|Hulu|Twitch).*",
	},
})
