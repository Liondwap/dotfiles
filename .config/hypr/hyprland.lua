-- ~/.config/hypr/hyprland.lua

local terminal = "kitty"
local menu = "rofi -show drun"
local mod = "SUPER"

-- 1. Мониторы
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = 1,
})

-- 2. Основная конфигурация
hl.config({
	input = {
		kb_layout = "us,ru",
		kb_options = "grp:alt_shift_toggle",
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = true,
			disable_while_typing = true,
		},
	},

	ecosystem = {
		no_update_news = true,
		no_donation_nag = true,
	},

	animations = {
		enabled = false,
	},

	decoration = {
		rounding = 12,
		blur = {
			enabled = false,
		},
		shadow = {
			enabled = false,
		},
	},

	general = {
		gaps_in = 4,
		gaps_out = 8,
		border_size = 0,
		["col.active_border"] = "rgb(cba6f7)",
		["col.inactive_border"] = "rgb(313244)",
		layout = "dwindle",
		allow_tearing = true,
	},

	dwindle = {
		force_split = 2,
		preserve_split = true,
	},

	misc = {
		disable_hyprland_logo = true,
	},
})

-- 3. Автозапуск (exec-once)
hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	hl.exec_cmd("mako")
	hl.exec_cmd("swaybg -i ~/Downloads/wallpaper.jpg -m fill")
	hl.exec_cmd("kanshi")
end)

-- 4. Бинды: управление окнами и приложения
hl.bind(mod .. " + W", hl.dsp.window.close())
hl.bind(mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- Фокус (hjkl)
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "d" }))

-- Перемещение окон (hjkl + SHIFT)
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r" }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))

-- Воркспейсы 1-9
for i = 1, 9 do
	hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = tostring(i) }))
	hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = tostring(i) }))
end

-- Скриншоты и утилиты
hl.bind(mod .. " + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind("Print", hl.dsp.exec_cmd("grim - | wl-copy"))
hl.bind(mod .. " + Tab", hl.dsp.focus({ workspace = "previous" }))
hl.bind(mod .. " + P", hl.dsp.exec_cmd("~/scripts/vpn_toggle.sh"))

-- Перемещение и изменение размера окон мышью (SUPER + ЛКМ / ПКМ)
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Фикс фокуса пустых служебных XWayland-окон при перетаскивании (Wine и др.)
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})
