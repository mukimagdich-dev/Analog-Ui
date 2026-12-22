-- analog ui 1.0.0, example + docs are in the repo
-- dm @mukimagdich on dc for issues and bug reports, ty
local reference = cloneref or function(x)
	return x
end
local function service(name)
	return reference(game:GetService(name))
end

local Players = service("Players")
local UserInputService = service("UserInputService")
local TweenService = service("TweenService")
local RunService = service("RunService")
local HttpService = service("HttpService")
local TextService = service("TextService")
local SoundService = service("SoundService")

local env = getgenv and getgenv() or _G
local FOLDER = "Analog"
local canStore = (writefile and readfile and isfile and isfolder and makefolder) and true or false

local Analog = {
	Version = "1.0.0",
	Flags = {},
	Themes = {},
	ThemeName = "Silver",
	Settings = {},
	Windows = {},
}
Analog.Options = Analog.Flags

local rgb, hex = Color3.fromRGB, Color3.fromHex
local BLACK, WHITE = Color3.new(0, 0, 0), Color3.new(1, 1, 1)

Analog.Themes.Silver = {
	Metal = rgb(208, 207, 202),
	MetalHi = rgb(255, 255, 253),
	MetalLo = rgb(118, 117, 112),
	Ink = rgb(38, 38, 40),
	InkDim = rgb(84, 83, 80),
	Emboss = rgb(255, 255, 255),
	EmbossT = 0.25,
	Wood = "Walnut",
	Material = "Brushed",
	Panel = rgb(255, 255, 253),
	PanelT = 0.45,
	Glass = rgb(5, 17, 27),
	GlassLit = rgb(12, 52, 80),
	Lit = rgb(176, 232, 255),
	LitDim = rgb(70, 132, 164),
	Needle = rgb(255, 62, 40),
	Lamp = rgb(255, 66, 36),
	Cap = rgb(226, 225, 221),
	CapInk = rgb(40, 40, 42),
	Paper = rgb(244, 233, 204),
	PaperInk = rgb(44, 36, 28),
}
Analog.Themes.Midnight = {
	Metal = rgb(58, 58, 61),
	MetalHi = rgb(132, 132, 136),
	MetalLo = rgb(16, 16, 18),
	Ink = rgb(232, 228, 218),
	InkDim = rgb(186, 181, 170),
	Emboss = rgb(0, 0, 0),
	EmbossT = 0.2,
	Wood = "Ebony",
	Material = "Brushed",
	Panel = rgb(22, 22, 24),
	PanelT = 0.5,
	Glass = rgb(24, 11, 2),
	GlassLit = rgb(84, 40, 6),
	Lit = rgb(255, 190, 92),
	LitDim = rgb(160, 104, 42),
	Needle = rgb(255, 70, 44),
	Lamp = rgb(255, 150, 36),
	Cap = rgb(82, 82, 86),
	CapInk = rgb(240, 236, 226),
	Paper = rgb(246, 226, 178),
	PaperInk = rgb(50, 34, 18),
}
Analog.Themes.Studio = {
	Metal = rgb(232, 226, 210),
	MetalHi = rgb(255, 254, 248),
	MetalLo = rgb(150, 143, 126),
	Ink = rgb(52, 48, 42),
	InkDim = rgb(104, 97, 84),
	Emboss = rgb(255, 255, 255),
	EmbossT = 0.2,
	Wood = "Oak",
	Material = "Brushed",
	Glass = rgb(228, 206, 150),
	GlassLit = rgb(255, 242, 206),
	Lit = rgb(44, 34, 22),
	LitDim = rgb(128, 106, 72),
	Needle = rgb(232, 84, 20),
	Lamp = rgb(80, 220, 96),
	Cap = rgb(240, 236, 226),
	CapInk = rgb(52, 48, 42),
	Paper = rgb(250, 246, 234),
	PaperInk = rgb(52, 48, 42),
}

Analog.Themes.Champagne = {
	Metal = rgb(216, 199, 164),
	MetalHi = rgb(255, 248, 226),
	MetalLo = rgb(128, 108, 74),
	Ink = rgb(50, 39, 25),
	InkDim = rgb(98, 80, 54),
	Emboss = rgb(255, 250, 234),
	EmbossT = 0.3,
	Wood = "Cherry",
	Material = "Brushed",
	Panel = rgb(255, 250, 234),
	PanelT = 0.5,
	Glass = rgb(3, 18, 11),
	GlassLit = rgb(12, 62, 38),
	Lit = rgb(176, 255, 200),
	LitDim = rgb(72, 142, 96),
	Needle = rgb(255, 88, 36),
	Lamp = rgb(255, 160, 44),
	Cap = rgb(234, 220, 190),
	CapInk = rgb(50, 39, 25),
	Paper = rgb(248, 236, 204),
	PaperInk = rgb(50, 39, 25),
}
Analog.Themes.Racing = {
	Metal = rgb(36, 66, 51),
	MetalHi = rgb(112, 150, 128),
	MetalLo = rgb(9, 21, 15),
	Ink = rgb(238, 233, 214),
	InkDim = rgb(182, 192, 174),
	Emboss = rgb(0, 0, 0),
	EmbossT = 0.3,
	Wood = "Walnut",
	Material = "Crinkle",
	Panel = rgb(12, 27, 20),
	PanelT = 0.5,
	Glass = rgb(222, 200, 146),
	GlassLit = rgb(255, 242, 206),
	Lit = rgb(40, 34, 22),
	LitDim = rgb(126, 108, 74),
	Needle = rgb(230, 72, 28),
	Lamp = rgb(255, 92, 44),
	Cap = rgb(226, 218, 196),
	CapInk = rgb(44, 42, 34),
	Paper = rgb(246, 236, 208),
	PaperInk = rgb(44, 42, 34),
}
Analog.Themes.Carbon = {
	Metal = rgb(62, 63, 67),
	MetalHi = rgb(140, 142, 148),
	MetalLo = rgb(12, 12, 14),
	Ink = rgb(240, 240, 242),
	InkDim = rgb(182, 183, 188),
	Emboss = rgb(0, 0, 0),
	EmbossT = 0.2,
	Wood = "Black lacquer",
	Material = "Carbon",
	Panel = rgb(14, 14, 16),
	PanelT = 0.3,
	Glass = rgb(20, 2, 4),
	GlassLit = rgb(92, 8, 14),
	Lit = rgb(255, 176, 168),
	LitDim = rgb(176, 64, 62),
	Needle = rgb(255, 255, 255),
	Lamp = rgb(255, 44, 44),
	Cap = rgb(74, 75, 80),
	CapInk = rgb(244, 244, 246),
	Paper = rgb(232, 232, 230),
	PaperInk = rgb(30, 30, 32),
}

local WOODS = {
	Walnut = { rgb(58, 29, 14), rgb(144, 82, 44) },
	Ebony = { rgb(18, 15, 13), rgb(66, 53, 46) },
	Cherry = { rgb(84, 30, 16), rgb(178, 84, 46) },
	Oak = { rgb(136, 96, 56), rgb(214, 172, 118) },
	["Black lacquer"] = { rgb(17, 17, 19) },
	["White lacquer"] = { rgb(232, 230, 224) },
}
local MATERIALS = { Brushed = "brushed.png", Crinkle = "crinkle.png", Carbon = "carbon.png", Satin = false }
local KNOBS = {
	Finish = false,
	Aluminium = rgb(226, 225, 221),
	Brass = rgb(212, 170, 92),
	Copper = rgb(206, 128, 90),
	Gunmetal = rgb(92, 95, 102),
	Bakelite = rgb(64, 42, 34),
	Ivory = rgb(238, 228, 202),
}
local FONTS = {
	["Builder Sans"] = "BuilderSans",
	Roboto = "Roboto",
	["Source Sans"] = "SourceSansPro",
	Titillium = "TitilliumWeb",
	Ubuntu = "Ubuntu",
	Jura = "Jura",
}

-- defaults for the settings tab
local FACTORY = {
	Font = "Builder Sans",
	Texture = 100,
	Shadow = 100,
	Screws = true,
	Cabinet = "Wide",
	Scale = 100,
	Dim = 0,
	Animations = true,
	Speed = 100,
	Opening = "Slide",
	SmoothDrag = true,
	Sounds = true,
	Volume = 40,
	Pitch = 100,
	Receipts = "Right",
	ReceiptTime = 100,
	Lock = false,
	Remember = true,
	Spacing = 2,
	Corner = 100,
	Gloss = 100,
	Glow = 100,
	Panels = 100,
	Knobs = "Finish",
	Switches = "Lever",
	Reflections = true,
	RowLight = true,
	Lift = true,
	Tooltips = true,
	Bounce = 100,
	PageChange = "Slide",
	Plate = false,
	Binds = false,
	Looks = {},
}
local settings = Analog.Settings
for key, value in FACTORY do
	settings[key] = value
end
settings.Windows, settings.Looks = {}, {}

local scriptFinish

local function fontOf(weight)
	local family = FONTS[settings.Font] or "BuilderSans"
	return Font.new("rbxasset://fonts/families/" .. family .. ".json", weight)
end

local function compose()
	local source = scriptFinish
	if settings.Finish then
		source = Analog.Themes[settings.Finish] or source
	end
	source = source or Analog.Themes.Silver
	local t = table.clone(Analog.Themes.Silver)
	for key, value in source do
		t[key] = value
	end
	if settings.Metal then
		local metal = settings.Metal
		local dark = metal.R * 0.3 + metal.G * 0.59 + metal.B * 0.11 < 0.5
		t.Metal = metal
		t.MetalHi = metal:Lerp(WHITE, if dark then 0.42 else 0.85)
		t.MetalLo = metal:Lerp(BLACK, if dark then 0.7 else 0.45)
		t.Ink = if dark then metal:Lerp(rgb(250, 248, 240), 0.92) else metal:Lerp(BLACK, 0.84)
		t.InkDim = if dark then metal:Lerp(rgb(250, 248, 240), 0.7) else metal:Lerp(BLACK, 0.64)
		t.Emboss = if dark then BLACK else WHITE
		t.EmbossT = if dark then 0.25 else 0.35
		t.Panel = if dark then metal:Lerp(BLACK, 0.62) else metal:Lerp(WHITE, 0.85)
		t.PanelT = 0.48
		t.Cap = if dark then metal:Lerp(WHITE, 0.14) else metal:Lerp(WHITE, 0.42)
		t.CapInk = if dark then rgb(244, 242, 236) else metal:Lerp(BLACK, 0.84)
	end
	if settings.Dial then
		local h, sat = settings.Dial:ToHSV()
		t.Glass, t.GlassLit = Color3.fromHSV(h, sat * 0.95, 0.09), Color3.fromHSV(h, sat * 0.95, 0.34)
		t.Lit, t.LitDim = Color3.fromHSV(h, sat * 0.45, 1), Color3.fromHSV(h, sat * 0.68, 0.62)
	end
	t.Lamp = settings.Lamp or t.Lamp
	t.Needle = settings.Needle or t.Needle
	t.Wood = settings.Wood or t.Wood
	t.Material = settings.Material or t.Material
	t.Body, t.Bold = fontOf(Enum.FontWeight.Medium), fontOf(Enum.FontWeight.Bold)
	t.Texture, t.Shadow = settings.Texture / 100, settings.Shadow / 100
	t.Screws = settings.Screws
	t.Knob = KNOBS[settings.Knobs] or t.Cap
	t.PanelT = 1 - (1 - t.PanelT) * settings.Panels / 100
	t.Corner, t.Gloss, t.Glow, t.Spacing =
		settings.Corner / 100, settings.Gloss / 100, settings.Glow / 100, settings.Spacing
	t.Cheek = if settings.Cabinet == "Slim" then 6 else 17
	return t
end

local theme
local painted = {}

local function resolve(source)
	if type(source) == "function" then
		return source(theme)
	end
	return theme[source]
end

local function paint(instance, props)
	local entry = painted[instance]
	if not entry then
		entry = {}
		painted[instance] = entry
	end
	for property, source in props do
		entry[property] = source
		instance[property] = resolve(source)
	end
	return instance
end

local function repaint()
	for instance, props in painted do
		for property, source in props do
			instance[property] = resolve(source)
		end
	end
end

local mirrors = {}

local function discard(instance)
	for _, child in instance:GetDescendants() do
		painted[child] = nil
		mirrors[child] = nil
	end
	painted[instance] = nil
	instance:Destroy()
end

theme = compose()

local Spring = {}
Spring.__index = Spring
local moving, stepper = {}, nil

local function spring(initial, hz, damping, apply, precision)
	local self = setmetatable({
		Value = initial,
		Goal = initial,
		Velocity = 0,
		Hz = hz,
		Damping = damping,
		Apply = apply,
		Precision = precision or 0.001,
	}, Spring)
	apply(initial)
	return self
end

function Spring:Snap(value)
	self.Value, self.Goal, self.Velocity = value, value, 0
	moving[self] = nil
	self.Apply(value)
end

function Spring:_step(delta)
	local w = math.pi * 2 * self.Hz * settings.Speed / 100
	local z = math.min(1 - (1 - self.Damping) * settings.Bounce / 100, 1)
	local d, v = self.Value - self.Goal, self.Velocity
	if z >= 1 then
		local decay, slope = math.exp(-w * delta), v + w * d
		d, v = (d + slope * delta) * decay, (v - slope * w * delta) * decay
	else
		local wd = w * math.sqrt(1 - z * z)
		local decay, c, sn = math.exp(-z * w * delta), math.cos(wd * delta), math.sin(wd * delta)
		local b = (v + z * w * d) / wd
		d, v = decay * (d * c + b * sn), decay * ((b * wd - z * w * d) * c - (d * wd + z * w * b) * sn)
	end
	if math.abs(d) < self.Precision and math.abs(v) < self.Precision * 20 then
		self:Snap(self.Goal)
	else
		self.Value, self.Velocity = self.Goal + d, v
		self.Apply(self.Value)
	end
end

function Spring:To(goal)
	if not settings.Animations then
		if goal ~= self.Goal or moving[self] then
			self:Snap(goal)
		end
		return
	end
	if goal == self.Goal then
		return
	end
	self.Goal = goal
	moving[self] = true
	if not stepper then
		stepper = RunService.RenderStepped:Connect(function(delta)
			-- lag spikes would skip the whole anim
			delta = math.min(delta, 1 / 30)
			for item in table.clone(moving) do
				if moving[item] then
					item:_step(delta)
				end
			end
			if not next(moving) then
				stepper:Disconnect()
				stepper = nil
			end
		end)
	end
end

local function mix(a, b, alpha)
	return a + (b - a) * alpha
end

local MICHROMA = Font.new("rbxasset://fonts/families/Michroma.json")
local MONO = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium)

local px, scale = UDim2.fromOffset, UDim2.fromScale

local function new(class, props, parent)
	local instance = Instance.new(class)
	if instance:IsA("GuiObject") then
		instance.BorderSizePixel = 0
		if class ~= "Frame" then
			instance.BackgroundTransparency = 1
		end
	end
	if class == "TextButton" then
		instance.AutoButtonColor = false
		instance.Text = ""
	end
	for property, value in props do
		instance[property] = value
	end
	instance.Parent = parent
	return instance
end

local function round(parent, radius, themed)
	if themed then
		return paint(new("UICorner", {}, parent), {
			CornerRadius = function(t)
				return UDim.new(0, math.round(radius * t.Corner))
			end,
		})
	end
	return new("UICorner", { CornerRadius = if radius == "full" then UDim.new(1, 0) else UDim.new(0, radius) }, parent)
end

-- old clients dont have UIShadow
local hasShadow = pcall(function()
	Instance.new("UIShadow"):Destroy()
end)

local function shade(parent, y, blur, transparency, color, inset, x)
	if not hasShadow then
		return nil
	end
	return new("UIShadow", {
		Color = color or BLACK,
		Transparency = transparency,
		BlurRadius = UDim.new(0, blur),
		Offset = px(x or 0, y),
		Inset = inset or false,
	}, parent)
end

local function raise(parent, strength)
	strength = strength or 1
	shade(parent, 1, 1, 1 - 0.75 * strength, WHITE, true)
	shade(parent, -2, 2, 1 - 0.38 * strength, BLACK, true)
end

local function sink(parent)
	shade(parent, 2, 4, 0.35, BLACK, true)
	local lip = shade(parent, 1, 0, 0.5)
	if lip then
		paint(lip, { Color = "MetalHi" })
	end
end

local function stroke(parent, color, transparency, thickness)
	return new("UIStroke", {
		Color = color,
		Transparency = transparency or 0,
		Thickness = thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, parent)
end

local function text(parent, content, props)
	local label = new("TextLabel", {
		Text = content,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		Size = scale(1, 1),
	}, nil)
	if not (props and props.FontFace) then
		paint(label, { FontFace = "Body" })
	end
	for property, value in props or {} do
		if property == "FontFace" and type(value) == "string" then
			paint(label, { FontFace = value })
		else
			label[property] = value
		end
	end
	label.Parent = parent
	return label
end

local function engrave(parent, content, props, key)
	local label = text(parent, content, props)
	paint(label, { TextColor3 = key or "Ink" })
	local edge = shade(label, 1, 0, 0.3)
	if edge then
		edge.Mode = Enum.ApplyShadowMode.Text
		paint(edge, { Color = "Emboss", Transparency = "EmbossT" })
	end
	return label
end

local function warning(t)
	local needle = t.Needle
	return if needle.R * 0.3 + needle.G * 0.59 + needle.B * 0.11 > 0.62 then rgb(206, 40, 30) else needle
end

local function sequence(...)
	local colors, points = { ... }, {}
	for i, color in colors do
		points[i] = ColorSequenceKeypoint.new((i - 1) / (#colors - 1), color)
	end
	return ColorSequence.new(points)
end

local function spun(parent)
	parent.BackgroundColor3 = WHITE
	local gradient = new("UIGradient", { Type = Enum.GradientType.Conical, Rotation = 20 }, parent)
	mirrors[gradient] = true
	return paint(gradient, {
		Color = function(t)
			local hi = t.Knob:Lerp(WHITE, 0.55)
			local mid = t.Knob:Lerp(BLACK, 0.12)
			local lo = t.Knob:Lerp(BLACK, 0.42)
			return sequence(hi, mid, lo, mid, hi, mid, lo, mid, hi)
		end,
	})
end

local function tween(instance, duration, goal, style, direction, done)
	if not settings.Animations then
		for property, value in goal do
			instance[property] = value
		end
		if done then
			done()
		end
		return
	end
	local info = TweenInfo.new(
		duration * 100 / settings.Speed,
		style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out
	)
	local track = TweenService:Create(instance, info, goal)
	if done then
		track.Completed:Once(done)
	end
	track:Play()
end

local function report(err)
	warn("[Analog] callback error: " .. tostring(err) .. "\n" .. debug.traceback())
end

local function fire(callback, ...)
	if callback then
		task.spawn(xpcall, callback, report, ...)
	end
end

-- tiny png writer so nothing has to be uploaded
local crcTable = table.create(256)
for n = 0, 255 do
	local c = n
	for _ = 1, 8 do
		c = if bit32.band(c, 1) == 1 then bit32.bxor(0xEDB88320, bit32.rshift(c, 1)) else bit32.rshift(c, 1)
	end
	crcTable[n] = c
end

local function encodePng(width, height, channels, pixel)
	local rowSize = width * channels + 1
	local rawSize = rowSize * height
	local blocks = math.ceil(rawSize / 65535)
	local dataSize = 2 + blocks * 5 + rawSize + 4
	local out = buffer.create(8 + 25 + 12 + dataSize + 12)
	local at = 0
	local function u8(v)
		buffer.writeu8(out, at, v)
		at += 1
	end
	local function u32(v)
		buffer.writeu32(out, at, bit32.byteswap(v))
		at += 4
	end
	local function chunk(name, size, body)
		u32(size)
		local start = at
		buffer.writestring(out, at, name)
		at += 4
		body()
		local crc = 0xFFFFFFFF
		for i = start, at - 1 do
			crc = bit32.bxor(crcTable[bit32.band(bit32.bxor(crc, buffer.readu8(out, i)), 255)], bit32.rshift(crc, 8))
		end
		u32(bit32.bnot(crc))
	end

	buffer.writestring(out, 0, "\137PNG\r\n\26\n")
	at = 8
	chunk("IHDR", 13, function()
		u32(width)
		u32(height)
		u8(8)
		u8(if channels == 1 then 0 else 2)
		u8(0)
		u8(0)
		u8(0)
	end)
	chunk("IDAT", dataSize, function()
		local raw = buffer.create(rawSize)
		local a, b = 1, 0
		for y = 0, height - 1 do
			local base = y * rowSize
			b = (b + a) % 65521
			for x = 0, width - 1 do
				local c1, c2, c3 = pixel(x, y)
				local offset = base + 1 + x * channels
				for channel = 1, channels do
					local value = if channel == 1 then c1 elseif channel == 2 then c2 else c3
					value = math.clamp(math.round(value), 0, 255)
					buffer.writeu8(raw, offset + channel - 1, value)
					a = (a + value) % 65521
					b = (b + a) % 65521
				end
			end
		end
		u8(0x78)
		u8(0x01)
		for block = 0, blocks - 1 do
			local from = block * 65535
			local size = math.min(65535, rawSize - from)
			u8(if block == blocks - 1 then 1 else 0)
			buffer.writeu16(out, at, size)
			buffer.writeu16(out, at + 2, 65535 - size)
			at += 4
			buffer.copy(out, at, raw, from, size)
			at += size
		end
		u32(b * 65536 + a)
	end)
	chunk("IEND", 0, function() end)
	return buffer.tostring(out)
end

local function encodeWav(duration, sample)
	local rate = 22050
	local count = math.floor(rate * duration)
	local out = buffer.create(44 + count * 2)
	buffer.writestring(out, 0, "RIFF")
	buffer.writeu32(out, 4, 36 + count * 2)
	buffer.writestring(out, 8, "WAVEfmt ")
	buffer.writeu32(out, 16, 16)
	buffer.writeu16(out, 20, 1)
	buffer.writeu16(out, 22, 1)
	buffer.writeu32(out, 24, rate)
	buffer.writeu32(out, 28, rate * 2)
	buffer.writeu16(out, 32, 2)
	buffer.writeu16(out, 34, 16)
	buffer.writestring(out, 36, "data")
	buffer.writeu32(out, 40, count * 2)
	for i = 0, count - 1 do
		buffer.writei16(out, 44 + i * 2, math.round(math.clamp(sample(i / rate), -1, 1) * 30000))
	end
	return buffer.tostring(out)
end

local generators = {}

generators["brushed.png"] = function()
	local size, random = 256, Random.new(7)
	local rows = table.create(size)
	for y = 0, size - 1 do
		local noise, row = table.create(size), table.create(size)
		for x = 1, size do
			noise[x] = random:NextNumber(-1, 1)
		end
		local sum, reach = 0, 26
		for x = 1, reach do
			sum += noise[x]
		end
		for x = 1, size do
			row[x] = sum / reach
			sum += noise[(x + reach - 1) % size + 1] - noise[x]
		end
		rows[y] = { base = random:NextNumber(-1, 1), row = row }
	end
	return encodePng(size, size, 1, function(x, y)
		local row = rows[y]
		return 240 + row.base * 5 + row.row[x + 1] * 26
	end)
end

generators["crinkle.png"] = function()
	local size, random = 128, Random.new(11)
	local height = table.create(size * size)
	for i = 1, size * size do
		height[i] = random:NextNumber(-1, 1)
	end
	for _ = 1, 2 do
		local blurred = table.create(size * size)
		for y = 0, size - 1 do
			for x = 0, size - 1 do
				local sum = 0
				for dy = -1, 1 do
					for dx = -1, 1 do
						sum += height[(y + dy) % size * size + (x + dx) % size + 1]
					end
				end
				blurred[y * size + x + 1] = sum / 9
			end
		end
		height = blurred
	end
	return encodePng(size, size, 1, function(x, y)
		local here = height[y * size + x + 1]
		local lower = height[(y + 1) % size * size + (x + 1) % size + 1]
		return 222 + (here - lower) * 190
	end)
end

generators["carbon.png"] = function()
	local size, cell = 64, 8
	return encodePng(size, size, 1, function(x, y)
		local column, row = x // cell, y // cell
		local warp = (column + row) % 4 < 2
		local across = (if warp then x else y) % cell
		local along = if warp then (y + column * cell) % (cell * 2) else (x + row * cell) % (cell * 2)
		local thread = if across % 2 == 0 then 0 else 9
		local sheen = math.sin((along + 0.5) / (cell * 2) * math.pi)
		return (if warp then 196 else 138) + sheen * 48 - thread - (if across == 0 then 34 else 0)
	end)
end

local function wood(dark, light)
	local width, height, random = 128, 512, Random.new(21)
	local fleck = {}
	for i = 1, 900 do
		local x, y, length =
			random:NextInteger(0, width - 1), random:NextInteger(0, height - 1), random:NextInteger(5, 22)
		for j = 0, length do
			fleck[((y + j) % height) * width + x] = random:NextNumber(0.62, 0.86)
		end
	end
	local tau = math.pi * 2
	return encodePng(width, height, 3, function(x, y)
		local angle = y / height * tau
		local cx, cy = math.cos(angle), math.sin(angle)
		-- noise on a circle = tiles vertically
		local drift = math.noise(cx * 0.6, cy * 0.6, x * 0.01) * 14
		local rings = math.sin((x + drift) * 0.2 + math.noise(cx, cy, 5) * 1.5)
		local fine = math.noise(cx * 5, cy * 5, (x + drift) * 0.9)
		local tone = math.clamp(0.5 + rings * 0.17 + fine * 0.6, 0, 1) * (fleck[y * width + x] or 1)
		local color = dark:Lerp(light, tone)
		return color.R * 255, color.G * 255, color.B * 255
	end)
end
for name, colors in WOODS do
	if colors[2] then
		generators["wood-" .. string.lower(name) .. ".png"] = function()
			return wood(colors[1], colors[2])
		end
	end
end

local function burst(t, start, decay, frequency, random)
	if t < start then
		return 0
	end
	local age = t - start
	return math.exp(-age * decay) * (random:NextNumber(-1, 1) * 0.55 + math.sin(age * frequency * math.pi * 2) * 0.45)
end

generators["switch.wav"] = function()
	local random = Random.new(3)
	return encodeWav(0.08, function(t)
		return burst(t, 0, 420, 2600, random) * 0.55 + burst(t, 0.017, 230, 1450, random) * 0.9
	end)
end
generators["press.wav"] = function()
	local random = Random.new(4)
	return encodeWav(0.09, function(t)
		return burst(t, 0, 160, 420, random) * 0.7 + burst(t, 0.004, 480, 1900, random) * 0.35
	end)
end
generators["tick.wav"] = function()
	local random = Random.new(5)
	return encodeWav(0.03, function(t)
		return burst(t, 0, 620, 3100, random) * 0.55
	end)
end

local assets = {}

local function asset(name)
	if assets[name] ~= nil then
		return assets[name] or nil
	end
	assets[name] = false
	if canStore and getcustomasset then
		local ok, id = pcall(function()
			local folder = FOLDER .. "/cache-v2"
			if not isfolder(FOLDER) then
				makefolder(FOLDER)
			end
			if not isfolder(folder) then
				makefolder(folder)
			end
			local path = folder .. "/" .. name
			if not isfile(path) then
				writefile(path, generators[name]())
			end
			return getcustomasset(path)
		end)
		if ok and id then
			assets[name] = id
		end
	end
	return assets[name] or nil
end

local voices, lastTick = {}, 0

local function play(name)
	if not settings.Sounds or settings.Volume <= 0 then
		return
	end
	if name == "tick" then
		if os.clock() - lastTick < 0.035 then
			return
		end
		lastTick = os.clock()
	end
	local voice = voices[name]
	if voice == nil then
		local id = asset(name .. ".wav")
		voice = if id then new("Sound", { SoundId = id }, nil) else false
		voices[name] = voice
	end
	if voice then
		voice.Volume = settings.Volume / 100 * (if name == "tick" then 0.5 else 1)
		voice.PlaybackSpeed = settings.Pitch / 100
		pcall(SoundService.PlayLocalSound, SoundService, voice)
	end
end

local function texture(parent, source, tile, tint, corner)
	local image =
		new("ImageLabel", { Name = "Texture", ScaleType = Enum.ScaleType.Tile, Size = scale(1, 1), ZIndex = 0 }, parent)
	if type(tile) == "function" then
		paint(image, { TileSize = tile })
	else
		image.TileSize = tile
	end
	paint(image, {
		Image = function(t)
			local name = source(t)
			return name and asset(name) or ""
		end,
	})
	if tint then
		paint(image, {
			ImageColor3 = tint,
			ImageTransparency = function(t)
				return 1 - t.Texture
			end,
		})
	end
	if corner then
		round(image, corner, corner > 5)
	end
	return image
end

local function metalTexture(t)
	return MATERIALS[t.Material]
end
local function metalTile(t)
	return if t.Material == "Carbon" then px(32, 32) elseif t.Material == "Crinkle" then px(128, 128) else px(256, 256)
end

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

-- keeps tracking when the mouse leaves the object
local function draggable(window, object, begin, move, finish)
	window:_connect(object.InputBegan, function(input)
		if not isPress(input) then
			return
		end
		local start = Vector2.new(input.Position.X, input.Position.Y)
		local page = object:FindFirstAncestorOfClass("ScrollingFrame")
		if page then
			page.ScrollingEnabled = false
		end
		if begin then
			begin(start)
		end
		local moved, ended
		local function stop()
			moved:Disconnect()
			ended:Disconnect()
			if page then
				page.ScrollingEnabled = true
			end
			if finish then
				finish()
			end
		end
		moved = window:_connect(UserInputService.InputChanged, function(change)
			local touch = input.UserInputType == Enum.UserInputType.Touch
			if change == input or (not touch and change.UserInputType == Enum.UserInputType.MouseMovement) then
				move(Vector2.new(change.Position.X, change.Position.Y), start)
			end
		end)
		ended = window:_connect(UserInputService.InputEnded, function(change)
			if
				change == input
				or (
					isPress(change)
					and change.UserInputType == input.UserInputType
					and change.UserInputType ~= Enum.UserInputType.Touch
				)
			then
				stop()
			end
		end)
	end)
end

local function screw(parent, position, turn)
	local head = new("Frame", { Size = px(11, 11), Position = position, AnchorPoint = Vector2.new(0.5, 0.5) }, parent)
	round(head, "full")
	spun(head)
	stroke(head, BLACK, 0.45)
	shade(head, 1, 2, 0.45)
	local slot = new("Frame", {
		Size = px(9, 2),
		Position = scale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Rotation = turn,
		BackgroundColor3 = rgb(28, 28, 28),
	}, head)
	paint(head, { Visible = "Screws" })
	return slot
end

local function lamp(parent, position, size, color)
	local bulb = new("Frame", {
		Size = px(size, size),
		Position = position,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = WHITE,
	}, parent)
	round(bulb, "full")
	local ring = stroke(bulb, rgb(30, 30, 30), 0.1, 1.5)
	paint(ring, {
		Color = function(t)
			return t.MetalLo:Lerp(BLACK, 0.45)
		end,
	})
	local glow = shade(bulb, 0, 11, 1)
	local gradient = new("UIGradient", { Type = Enum.GradientType.Radial, Offset = Vector2.new(-0.12, -0.16) }, bulb)
	local api = { Lit = false, Color = color }
	local level = 0
	local function draw()
		local base = api.Color or theme.Lamp
		gradient.Color = sequence(
			base:Lerp(WHITE, 0.3):Lerp(BLACK, 0.35):Lerp(base:Lerp(WHITE, 0.82), level),
			base:Lerp(BLACK, 0.7):Lerp(base:Lerp(WHITE, 0.12), level),
			base:Lerp(BLACK, 0.82):Lerp(base, level)
		)
		if glow then
			glow.Color = base
			glow.Transparency = math.clamp(1 - 0.75 * level * theme.Glow, 0, 1)
		end
	end
	local filament = spring(0, 3.2, 1, function(value)
		level = math.clamp(value, 0, 1)
		draw()
	end)
	function api:Set(lit, newColor)
		api.Lit = lit
		if newColor then
			api.Color = newColor
			draw()
		end
		filament:To(if lit then 1 else 0)
	end
	paint(bulb, {
		BackgroundColor3 = function()
			draw()
			return WHITE
		end,
	})
	return api
end

local function display(parent, props)
	local glass = new("Frame", props, parent)
	round(glass, 4)
	paint(glass, { BackgroundColor3 = "Glass" })
	stroke(glass, BLACK, 0.35)
	sink(glass)
	return glass
end

local function displayText(parent, content, props, class)
	local label = new(class or "TextLabel", {
		Text = content,
		FontFace = MONO,
		TextSize = 13,
		Size = UDim2.new(1, -12, 1, 0),
		Position = px(6, 0),
	}, nil)
	if label:IsA("TextLabel") then
		label.TextTruncate = Enum.TextTruncate.AtEnd
	else
		label.ClipsDescendants = true
	end
	for property, value in props or {} do
		label[property] = value
	end
	label.Parent = parent
	paint(label, { TextColor3 = "Lit" })
	if label:IsA("TextBox") then
		local ring = new(
			"UIStroke",
			{ ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1.5, Transparency = 1 },
			parent
		)
		paint(ring, { Color = "Lit" })
		local focus = spring(0, 4, 1, function(value)
			ring.Transparency = 1 - 0.7 * value
		end)
		label.Focused:Connect(function()
			focus:To(1)
		end)
		label.FocusLost:Connect(function()
			focus:To(0)
		end)
	end
	return label
end

local shortNames = {
	LeftShift = "L-SHIFT",
	RightShift = "R-SHIFT",
	LeftControl = "L-CTRL",
	RightControl = "R-CTRL",
	LeftAlt = "L-ALT",
	RightAlt = "R-ALT",
	MouseButton1 = "MB1",
	MouseButton2 = "MB2",
	MouseButton3 = "MB3",
	Return = "ENTER",
	Backquote = "`",
	CapsLock = "CAPS",
	One = "1",
	Two = "2",
	Three = "3",
	Four = "4",
	Five = "5",
	Six = "6",
	Seven = "7",
	Eight = "8",
	Nine = "9",
	Zero = "0",
}

local function keyName(key)
	if key == "None" or key == nil then
		return "NONE"
	end
	return shortNames[key.Name] or string.upper(key.Name)
end

local function toKey(value)
	if typeof(value) == "EnumItem" then
		return value
	end
	if type(value) ~= "string" then
		return nil
	end
	for _, enum in { Enum.KeyCode, Enum.UserInputType } do
		local ok, item = pcall(function()
			return enum[value]
		end)
		if ok and item then
			return item
		end
	end
	return nil
end

local function keyCap(parent, props, size)
	local skirt = new("TextButton", props, parent)
	skirt.BackgroundTransparency = 0
	round(skirt, 6)
	paint(skirt, {
		BackgroundColor3 = function(t)
			return t.Cap:Lerp(BLACK, 0.3)
		end,
	})
	stroke(skirt, BLACK, 0.5)
	raise(skirt, 0.7)
	shade(skirt, 3, 4, 0.45)
	local rim = if size and size < 12 then 4 else 6
	local top = new(
		"Frame",
		{ Size = UDim2.new(1, -rim * 2, 1, -rim - 2), Position = px(rim, 2), BackgroundColor3 = WHITE },
		skirt
	)
	round(top, 4)
	paint(new("UIGradient", { Rotation = 90 }, top), {
		Color = function(t)
			return sequence(t.Cap:Lerp(BLACK, 0.08), t.Cap:Lerp(WHITE, 0.3))
		end,
	})
	shade(top, 1, 1, 0.4, WHITE, true)
	local legend =
		text(top, "", { TextXAlignment = Enum.TextXAlignment.Center, FontFace = "Bold", TextSize = size or 12 })
	paint(legend, { TextColor3 = "CapInk" })
	local plunge = spring(0, 12, 0.8, function(value)
		top.Position = px(rim, 2 + 2 * value)
	end, 0.01)
	return skirt, function(value)
		legend.Text = value
	end, function(down)
		plunge:To(if down then 1 else 0)
	end
end

local function keyBank(window, parent, props, names, onPick)
	local well = new("Frame", props, parent)
	round(well, 7, true)
	well.BackgroundColor3 = rgb(20, 20, 21)
	local lip = shade(well, 1, 0, 0.5)
	if lip then
		paint(lip, { Color = "MetalHi" })
	end
	local keys, picked = {}, nil
	local bank = { Instance = well }
	for i, name in names do
		local cap = new("TextButton", {
			Size = UDim2.new(1 / #names, -3, 1, -5),
			Position = UDim2.new((i - 1) / #names, 2, 0, 2),
			BackgroundTransparency = 0,
			BackgroundColor3 = WHITE,
		}, well)
		round(cap, 5, true)
		paint(new("UIGradient", { Rotation = 90 }, cap), {
			Color = function(t)
				return sequence(t.Cap:Lerp(WHITE, 0.35), t.Cap, t.Cap:Lerp(BLACK, 0.16))
			end,
		})
		raise(cap)
		local label = text(cap, tostring(name), {
			TextXAlignment = Enum.TextXAlignment.Center,
			FontFace = "Bold",
			TextSize = 13,
			Position = px(4, 2),
			Size = UDim2.new(1, -8, 1, -2),
			TextTruncate = Enum.TextTruncate.AtEnd,
		})
		paint(label, { TextColor3 = "CapInk" })
		local light = new(
			"Frame",
			{ Size = px(16, 2), Position = UDim2.new(0.5, 0, 0, 3), AnchorPoint = Vector2.new(0.5, 0) },
			cap
		)
		round(light, 1)
		local glow = shade(light, 0, 5, 1)
		local level, hover = 0, 0
		local function draw()
			light.BackgroundColor3 = theme.Cap:Lerp(BLACK, 0.55):Lerp(theme.Lamp, level)
			if glow then
				glow.Color = theme.Lamp
				glow.Transparency = math.clamp(1 - 0.75 * level * theme.Glow, 0, 1)
			end
			cap.BackgroundColor3 = WHITE:Lerp(BLACK, 0.07 + 0.13 * level - 0.07 * hover)
		end
		paint(light, {
			BackgroundColor3 = function(t)
				draw()
				return t.Cap:Lerp(BLACK, 0.55):Lerp(t.Lamp, level)
			end,
		})
		local depth = spring(0, 9, 0.8, function(value)
			level = math.clamp(value, 0, 1)
			cap.Position = UDim2.new((i - 1) / #names, 2, 0, 2 + 2 * value)
			draw()
		end)
		local shine = spring(0, 5, 1, function(value)
			hover = value
			draw()
		end)
		keys[i] = depth
		window:_connect(cap.MouseEnter, function()
			shine:To(1)
		end)
		window:_connect(cap.MouseLeave, function()
			shine:To(0)
		end)
		window:_connect(cap.Activated, function()
			if picked == i then
				return
			end
			play("press")
			onPick(i)
		end)
	end
	function bank:Select(i)
		picked = i
		for at, depth in keys do
			depth:To(if at == i then 1 else 0)
		end
	end
	return bank
end

local function carousel()
	local entering, leaving, direction
	local function rest()
		if leaving then
			leaving.Visible = false
			leaving.Position = UDim2.new()
		end
		if entering then
			entering.Position = UDim2.new()
		end
		entering, leaving = nil, nil
	end
	local travel = spring(1, 2.9, 1, function(value)
		if not entering then
			return
		end
		if value == 1 then
			rest()
			return
		end
		local come, go = direction * (1 - value), -direction * value
		local flat = settings.PageChange ~= "Lift"
		entering.Position = if flat then scale(come, 0) else scale(0, come)
		leaving.Position = if flat then scale(go, 0) else scale(0, go)
	end, 0.0008)
	return function(old, fresh, way)
		travel:Snap(1)
		fresh.Visible = true
		if settings.PageChange == "Instant" then
			old.Visible = false
			return
		end
		entering, leaving, direction = fresh, old, way
		travel:Snap(0)
		travel:To(1)
	end
end

local function folding(window, holder, content)
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, holder)
	local shown, full = true, 0
	local fold = spring(1, 3.8, 1, function(value)
		if value >= 1 then
			holder.ClipsDescendants = false
			holder.AutomaticSize = Enum.AutomaticSize.Y
			holder.Size = scale(1, 0)
			holder.Visible = true
		else
			holder.AutomaticSize = Enum.AutomaticSize.None
			holder.ClipsDescendants = true
			holder.Size = UDim2.new(1, 0, 0, full * math.max(value, 0))
			holder.Visible = value > 0.002
		end
	end, 0.002)
	return function(visible, instant)
		if visible == shown then
			return
		end
		shown = visible
		local height = content.AbsoluteSize.Y / math.max(window._scale.Scale, 0.01)
		full = math.max(height, content.Size.Y.Offset)
		local goal = if visible then 1 else 0
		if instant then
			fold:Snap(goal)
		else
			fold:To(goal)
		end
	end
end

local function pushButton(window, parent, caption, props, onPress)
	local well = new("Frame", props, parent)
	round(well, 7, true)
	well.BackgroundColor3 = rgb(22, 22, 23)
	local lip = shade(well, 1, 0, 0.5)
	if lip then
		paint(lip, { Color = "MetalHi" })
	end

	local cap = new("TextButton", {
		Size = UDim2.new(1, -4, 1, -5),
		Position = px(2, 2),
		BackgroundTransparency = 0,
		BackgroundColor3 = WHITE,
	}, well)
	round(cap, 5, true)
	paint(new("UIGradient", { Rotation = 90 }, cap), {
		Color = function(t)
			return sequence(t.Cap:Lerp(WHITE, 0.35), t.Cap, t.Cap:Lerp(BLACK, 0.16))
		end,
	})
	raise(cap)
	local drop = shade(cap, 2, 2, 0.35)
	local label = text(cap, caption, { TextXAlignment = Enum.TextXAlignment.Center, FontFace = "Bold", TextSize = 14 })
	paint(label, { TextColor3 = "CapInk" })

	local hover, pressed = 0, 0
	local function shine()
		cap.BackgroundColor3 = Color3.new(1, 1, 1):Lerp(BLACK, 0.07 - 0.07 * hover + 0.13 * pressed)
	end
	local press = spring(0, 11, 0.85, function(value)
		pressed = math.clamp(value, 0, 1)
		cap.Position = px(2, 2 + 2 * value)
		if drop then
			drop.Transparency = 0.35 + 0.65 * pressed
		end
		shine()
	end)
	local light = spring(0, 5, 1, function(value)
		hover = math.clamp(value, 0, 1)
		shine()
	end)
	window:_connect(cap.MouseEnter, function()
		light:To(1)
	end)
	window:_connect(cap.MouseButton1Down, function()
		press:To(1)
		play("press")
	end)
	window:_connect(cap.MouseButton1Up, function()
		press:To(0)
	end)
	window:_connect(cap.MouseLeave, function()
		press:To(0)
		light:To(0)
	end)
	window:_connect(cap.Activated, function()
		press:To(0)
		onPress()
	end)
	return cap, label, well
end

local Section = {}
Section.__index = Section

function Section:_row(height)
	self._order += 1
	self._bank = nil
	local holder = new("Frame", {
		Size = scale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = self._order,
	}, self._list)
	local row = new("Frame", { Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1 }, holder)
	self._folds[row] = folding(self._tab._window, holder, row)
	return row
end

function Section:_captioned(options, reserve, height)
	local name = options.Name or options.Title or "Control"
	local described = options.Description
	local descriptionHeight, side = 0, math.min(reserve, 70)
	if described then
		local width = math.max(self._tab._window:_columnWidth() - side - 8, 60)
		descriptionHeight = TextService:GetTextSize(described, 13, Enum.Font.BuilderSans, Vector2.new(width, 1000)).Y
	end
	local base = height or 34
	local row = self:_row(base + (if described then descriptionHeight + 2 else 0))
	local label = engrave(row, name, {
		Size = UDim2.new(1, -reserve, 0, base),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	if described then
		local note = engrave(row, described, {
			Position = px(0, base - 6),
			Size = UDim2.new(1, -side, 0, descriptionHeight + 2),
			TextScaled = true,
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		}, "InkDim")
		new("UITextSizeConstraint", { MaxTextSize = 13 }, note)
	end
	return row, label, base
end

function Section:_control(kind, options, row, initial, apply)
	local window = self._tab._window
	local control = {
		Type = kind,
		Value = initial,
		Default = initial,
		Instance = row,
		Title = options.Name or options.Title or kind,
		Locked = false,
		Visible = true,
		_listeners = {},
		_watchers = {},
		_section = self,
		_options = options,
	}
	if type(initial) == "table" then
		control.Default = table.clone(initial)
	end

	function control:Set(value, silent)
		local result = apply(value)
		if result == nil then
			return
		end
		control.Value = result
		for _, watcher in control._watchers do
			watcher(result)
		end
		if not silent then
			fire(options.Callback, result)
			for _, listener in control._listeners do
				fire(listener, result)
			end
			window:_touched()
		end
	end
	function control:SetValue(value)
		control:Set(value)
	end
	function control:Get()
		return control.Value
	end
	function control:Reset()
		control:Set(control.Default)
	end
	function control:OnChanged(listener)
		table.insert(control._listeners, listener)
		return control
	end
	function control:SetVisible(visible, instant)
		control.Visible = visible
		local fold = control._section._folds[row]
		if fold then
			fold(visible, instant)
		else
			row.Visible = visible
		end
	end
	local cover
	function control:SetLocked(locked, reason)
		control.Locked = locked
		control._reason = reason
		if not cover then
			cover = new(
				"TextButton",
				{ Name = "Cover", Size = UDim2.new(1, 8, 1, 0), Position = px(-4, 0), ZIndex = 30, Visible = false },
				row
			)
			round(cover, 5)
			paint(cover, {
				BackgroundColor3 = function(t)
					return t.Metal:Lerp(t.Panel, 0.6)
				end,
			})
			control._veil = spring(0, 4, 1, function(value)
				cover.BackgroundTransparency = 1 - 0.58 * value
				cover.Visible = value > 0
			end)
		end
		control._veil:To(if locked then 1 else 0)
	end

	table.insert(window._index, control)
	if options.Locked then
		control:SetLocked(true, if type(options.Locked) == "string" then options.Locked else nil)
	end
	if options.DependsOn then
		window:_depend(control, options.DependsOn)
	end

	if options.Flag then
		Analog.Flags[options.Flag] = control
		window._flags[options.Flag] = control
		local waiting, key = window._pending[options.Flag], window._pendingKeys[options.Flag]
		if waiting ~= nil or key then
			window._pending[options.Flag], window._pendingKeys[options.Flag] = nil, nil
			task.defer(function()
				if waiting ~= nil then
					window:_apply(options.Flag, waiting)
				end
				if key and control.Bind then
					control:Bind(key)
				end
			end)
		end
	end
	return control
end

function Section:_bindable(control, tag, options, began, ended)
	local window = self._tab._window
	local cap, legend, press = keyCap(tag.Parent, {
		Size = px(38, 20),
		Position = tag.Position,
		AnchorPoint = Vector2.new(1, 0.5),
		Visible = false,
		ZIndex = 8,
	}, 10)
	control.Key, control.KeyMode = "None", options.KeyMode or "Toggle"
	function control:Bind(key)
		key = if key == nil or key == "None" then "None" else toKey(key)
		if not key then
			return
		end
		control.Key = key
		cap.Visible = key ~= "None"
		legend(keyName(key))
		window:_keysChanged()
		window:_touched()
	end
	function control:Listen()
		cap.Visible = true
		legend("...")
		window:_listen(function(key)
			play("press")
			control:Bind(key or control.Key)
		end)
	end
	window:_connect(cap.Activated, function()
		control:Listen()
	end)
	table.insert(window._keys, {
		Control = control,
		Key = function()
			return control.Key
		end,
		Active = function()
			return control.Value == true
		end,
		Began = function()
			press(true)
			began()
		end,
		Ended = function()
			press(false)
			if ended then
				ended()
			end
		end,
	})
	if options.Keybind then
		control:Bind(options.Keybind)
	end
end

function Section:Label(content)
	local row = self:_row(24)
	row.AutomaticSize = Enum.AutomaticSize.Y
	local label = engrave(row, content, {
		TextWrapped = true,
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 24),
	}, "InkDim")
	return {
		Instance = row,
		Set = function(_, value)
			label.Text = value
		end,
	}
end

function Section:Divider()
	local row = self:_row(11)
	local dark = new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = px(0, 5), BackgroundTransparency = 0.45 }, row)
	paint(dark, { BackgroundColor3 = "MetalLo" })
	local light = new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = px(0, 6), BackgroundTransparency = 0.3 }, row)
	paint(light, { BackgroundColor3 = "MetalHi" })
end

function Section:Button(options)
	local window = self._tab._window
	local row = self:_row(40)
	local control
	local function run()
		if options.Confirm then
			window:Dialog({
				Title = control.Title,
				Content = if type(options.Confirm) == "string" then options.Confirm else "Are you sure?",
				Buttons = { { Title = "Cancel" }, { Title = "Continue", Callback = options.Callback } },
			})
		else
			fire(options.Callback)
		end
	end
	local cap, label = pushButton(window, row, options.Name or options.Title or "Button", {
		Size = UDim2.new(1, 0, 0, 34),
		Position = px(0, 3),
	}, run)
	local plain = table.clone(options)
	plain.Callback = nil
	control = self:_control("Button", plain, row, nil, function()
		return nil
	end)
	control.Run = run
	function control:SetName(value)
		label.Text = value
		control.Title = value
	end
	self:_bindable(control, { Parent = cap, Position = UDim2.new(1, -8, 0.5, 0) }, options, run)
	return control
end

local mechanisms = {}

function mechanisms.Lever(mount)
	local collar =
		new("Frame", { Size = px(22, 22), Position = scale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5) }, mount)
	round(collar, "full")
	spun(collar)
	stroke(collar, BLACK, 0.5)
	shade(collar, 2, 4, 0.5)
	local hole = new("Frame", {
		Size = px(13, 13),
		Position = scale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = rgb(20, 20, 21),
	}, collar)
	round(hole, "full")
	local function chrome(t)
		return sequence(
			t.Knob:Lerp(WHITE, 0.9),
			t.Knob:Lerp(WHITE, 0.3),
			t.Knob:Lerp(BLACK, 0.62),
			t.Knob:Lerp(BLACK, 0.2)
		)
	end
	local shaft = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = WHITE, ZIndex = 3 }, mount)
	round(shaft, 4)
	paint(new("UIGradient", { Rotation = 90 }, shaft), { Color = chrome })
	shade(shaft, 4, 4, 0.55)
	local tip = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = WHITE, ZIndex = 4 }, mount)
	round(tip, "full")
	paint(new("UIGradient", { Rotation = 90 }, tip), { Color = chrome })
	shade(tip, 4, 5, 0.5)
	return function(value)
		local reach = value * 19
		-- ball gets bigger mid swing
		local ball = 13 + math.max(1 - math.abs(value), 0) * 3
		tip.Size = px(ball, ball)
		tip.Position = UDim2.new(0.5, reach, 0.5, 0)
		shaft.Size = px(math.abs(reach) + 6, 8)
		shaft.Position = UDim2.new(0.5, reach / 2, 0.5, 0)
	end
end

function mechanisms.Rocker(mount)
	local frame = new(
		"Frame",
		{
			Size = px(48, 24),
			Position = scale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = rgb(18, 18, 19),
		},
		mount
	)
	round(frame, 5)
	local lip = shade(frame, 1, 0, 0.45)
	if lip then
		paint(lip, { Color = "MetalHi" })
	end
	local rocker =
		new("Frame", { Size = UDim2.new(1, -4, 1, -4), Position = px(2, 2), BackgroundColor3 = WHITE }, frame)
	round(rocker, 3)
	local shape = new("UIGradient", {}, rocker)
	shade(rocker, 1, 1, 0.7, WHITE, true)
	local marks = {}
	for i, glyph in { "O", "I" } do
		marks[i] = text(rocker, glyph, {
			Size = scale(0.5, 1),
			Position = scale((i - 1) / 2, 0),
			TextXAlignment = Enum.TextXAlignment.Center,
			FontFace = "Bold",
			TextSize = 11,
		})
		paint(marks[i], { TextColor3 = "CapInk" })
	end
	local pose = 0
	local function draw(t)
		local cap = t.Cap
		local on = math.clamp((pose + 1) / 2, 0, 1)
		local left = cap:Lerp(BLACK, 0.5):Lerp(cap:Lerp(WHITE, 0.5), on)
		local right = cap:Lerp(WHITE, 0.5):Lerp(cap:Lerp(BLACK, 0.5), on)
		local ridge = 0.5 + (on - 0.5) * 0.06
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0, left:Lerp(BLACK, 0.08)),
			ColorSequenceKeypoint.new(ridge - 0.03, left:Lerp(cap, 0.55)),
			ColorSequenceKeypoint.new(ridge + 0.03, right:Lerp(cap, 0.55)),
			ColorSequenceKeypoint.new(1, right:Lerp(BLACK, 0.08)),
		})
	end
	paint(shape, { Color = draw })
	return function(value)
		pose = value
		shape.Color = draw(theme)
		marks[1].Position = scale(0, 0) - px(value, 0)
		marks[2].Position = scale(0.5, 0) - px(value, 0)
	end
end

function mechanisms.Slide(mount)
	local slot = new(
		"Frame",
		{
			Size = px(50, 22),
			Position = scale(0.5, 0.5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundColor3 = rgb(18, 18, 19),
		},
		mount
	)
	round(slot, 5)
	sink(slot)
	local flag = new("Frame", { Size = px(20, 14), Position = px(4, 4) }, slot)
	round(flag, 3)
	paint(flag, {
		BackgroundColor3 = function(t)
			return t.Lamp:Lerp(BLACK, 0.12)
		end,
	})
	shade(flag, 2, 3, 0.45, BLACK, true)
	local thumb =
		new("Frame", { Size = px(24, 18), AnchorPoint = Vector2.new(0, 0), BackgroundColor3 = WHITE, ZIndex = 2 }, slot)
	round(thumb, 4)
	paint(new("UIGradient", { Rotation = 90 }, thumb), {
		Color = function(t)
			return sequence(t.Knob:Lerp(WHITE, 0.55), t.Knob, t.Knob:Lerp(BLACK, 0.3))
		end,
	})
	raise(thumb)
	shade(thumb, 2, 4, 0.4)
	for i = 0, 2 do
		new(
			"Frame",
			{ Size = px(1, 10), Position = px(8 + i * 4, 4), BackgroundColor3 = BLACK, BackgroundTransparency = 0.6 },
			thumb
		)
	end
	return function(value)
		thumb.Position = px(13 + 11 * value, 2)
	end
end

function Section:Toggle(options)
	local window = self._tab._window
	local row, _, base = self:_captioned(options, 128)
	local bulb = lamp(row, UDim2.new(1, -72, 0, base / 2), 10, options.Color)
	local initial = options.Default == true
	local mount, pose
	local lever = spring(if initial then 1 else -1, 6.5, 0.72, function(value)
		if pose then
			pose(value)
		end
	end)
	local function build()
		if mount then
			discard(mount)
		end
		mount = new("Frame", {
			Size = px(52, 24),
			Position = UDim2.new(1, 0, 0, base / 2),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundTransparency = 1,
		}, row)
		pose = (mechanisms[settings.Switches] or mechanisms.Lever)(mount)
		pose(lever.Value)
	end
	build()
	table.insert(window._switches, build)
	bulb:Set(initial)
	local control = self:_control("Toggle", options, row, initial, function(value)
		value = value and true or false
		lever:To(if value then 1 else -1)
		bulb:Set(value)
		return value
	end)
	local function flip()
		play("switch")
		control:Set(not control.Value)
	end
	control.Run = flip
	local hit = new("TextButton", { Size = UDim2.new(1, 0, 0, base), ZIndex = 5 }, row)
	window:_connect(hit.Activated, flip)
	self:_bindable(control, { Parent = row, Position = UDim2.new(1, -86, 0, base / 2) }, options, function()
		if control.KeyMode == "Hold" then
			control:Set(true)
		else
			flip()
		end
	end, function()
		if control.KeyMode == "Hold" then
			control:Set(false)
		end
	end)
	return control
end

local function numeric(options)
	local low = options.Min or 0
	local high = options.Max or 100
	local step = options.Step or options.Increment or (if options.Rounding then 10 ^ -options.Rounding else 1)
	local digits = math.min(#(string.match(tostring(step), "%.(%d+)") or ""), 4)
	local suffix = options.Suffix or ""
	local function snap(value)
		value = tonumber(value)
		if not value or value ~= value then
			return nil
		end
		value = low + math.round((math.clamp(value, low, high) - low) / step) * step
		return tonumber(string.format("%." .. digits .. "f", math.clamp(value, low, high)))
	end
	local function show(value)
		return string.format("%." .. digits .. "f", value) .. suffix
	end
	local function ratio(value)
		return if high == low then 0 else (value - low) / (high - low)
	end
	return low, high, step, snap, show, ratio
end

local function faderCap(track)
	local cap = new("Frame", {
		Size = px(17, 25),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = scale(0, 0.5),
		BackgroundColor3 = WHITE,
		ZIndex = 3,
	}, track)
	round(cap, 3)
	paint(new("UIGradient", {}, cap), {
		Color = function(t)
			local hi, mid, lo = t.Cap:Lerp(WHITE, 0.5), t.Cap, t.Cap:Lerp(BLACK, 0.34)
			return ColorSequence.new({
				ColorSequenceKeypoint.new(0, lo),
				ColorSequenceKeypoint.new(0.12, hi),
				ColorSequenceKeypoint.new(0.4, mid),
				ColorSequenceKeypoint.new(0.5, lo),
				ColorSequenceKeypoint.new(0.6, mid),
				ColorSequenceKeypoint.new(0.88, hi),
				ColorSequenceKeypoint.new(1, lo),
			})
		end,
	})
	stroke(cap, BLACK, 0.55)
	raise(cap)
	shade(cap, 4, 6, 0.42)
	for _, x in { 4, 12 } do
		new(
			"Frame",
			{ Size = px(1, 17), Position = px(x, 4), BackgroundColor3 = BLACK, BackgroundTransparency = 0.72 },
			cap
		)
	end
	local index = new(
		"Frame",
		{ Size = UDim2.new(0, 2, 1, -4), Position = UDim2.new(0.5, 0, 0, 2), AnchorPoint = Vector2.new(0.5, 0) },
		cap
	)
	paint(index, { BackgroundColor3 = "Needle" })
	return cap
end

local function faderTrack(row, y)
	local track =
		new("Frame", { Size = UDim2.new(1, -18, 0, 26), Position = px(9, y), BackgroundTransparency = 1 }, row)
	for i = 0, 10 do
		local tick = new("Frame", {
			Size = px(1, if i % 5 == 0 then 6 else 4),
			Position = UDim2.new(i / 10, 0, 0, 25),
			AnchorPoint = Vector2.new(0.5, 0),
			BackgroundTransparency = 0.25,
		}, track)
		paint(tick, { BackgroundColor3 = "InkDim" })
	end
	local slot = new("Frame", {
		Size = UDim2.new(1, 10, 0, 6),
		Position = UDim2.new(0, -5, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundColor3 = rgb(16, 16, 17),
	}, track)
	round(slot, "full")
	sink(slot)
	local filled = new(
		"Frame",
		{ Size = UDim2.new(0, 0, 0, 2), Position = UDim2.new(0, 3, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5) },
		slot
	)
	paint(filled, { BackgroundColor3 = "Lamp" })
	local glow = shade(filled, 0, 5, 0.35)
	if glow then
		paint(glow, {
			Color = "Lamp",
			Transparency = function(t)
				return math.clamp(1 - 0.65 * t.Glow, 0, 1)
			end,
		})
	end
	return track, filled
end

function Section:Slider(options)
	local window = self._tab._window
	local low, high, _, snap, show, ratio = numeric(options)
	local row, _, base = self:_captioned(options, 78, 30)
	row.Size += px(0, 32)
	local height = row.Size.Y.Offset

	local screen =
		display(row, { Size = px(70, 21), Position = UDim2.new(1, 0, 0, base / 2), AnchorPoint = Vector2.new(1, 0.5) })
	local readout = displayText(screen, "", { ClearTextOnFocus = true }, "TextBox")

	local track, filled = faderTrack(row, height - 34)
	local cap = faderCap(track)

	local dragging = false
	local initial = snap(options.Default or low)
	local fader = spring(ratio(initial), 6, 1, function(at)
		cap.Position = scale(at, 0.5)
		filled.Size = UDim2.new(at, -3, 0, 2)
		if not readout:IsFocused() then
			readout.Text = show(snap(low + (high - low) * at))
		end
	end, 0.0004)
	local function draw(value)
		fader.Hz = if dragging then 16 else 5
		fader:To(ratio(value))
	end
	draw(initial)
	local control = self:_control("Slider", options, row, initial, function(value)
		value = snap(value)
		if value then
			draw(value)
		end
		return value
	end)

	local hit = new("TextButton", { Size = UDim2.new(1, 18, 1, 8), Position = px(-9, -2), ZIndex = 5 }, track)
	local function follow(position)
		local value =
			snap(low + (high - low) * math.clamp((position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1))
		if value ~= control.Value then
			play("tick")
			control:Set(value)
		end
	end
	draggable(
		window,
		hit,
		function(position)
			dragging = true
			follow(position)
		end,
		follow,
		function()
			dragging = false
		end
	)
	window:_connect(readout.FocusLost, function()
		local typed = snap(string.match(readout.Text, "%-?%d*%.?%d+"))
		if typed then
			control:Set(typed)
		else
			readout.Text = show(control.Value)
		end
	end)
	return control
end

function Section:Knob(options)
	local window = self._tab._window
	local low, high, step, snap, show, ratio = numeric(options)

	local bank = self._bank
	if not bank or bank.count >= 3 then
		local row = self:_row(108)
		new("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalFlex = Enum.UIFlexAlignment.SpaceEvenly,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, row)
		bank = { row = row, count = 0 }
		self._bank = bank
	end
	bank.count += 1
	local cell = new("Frame", { Size = px(84, 108), BackgroundTransparency = 1, LayoutOrder = bank.count }, bank.row)
	engrave(cell, options.Name or options.Title or "Knob", {
		Size = UDim2.new(1, 0, 0, 18),
		TextXAlignment = Enum.TextXAlignment.Center,
		TextSize = 14,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})

	local center = px(42, 53)
	for i = 0, 10 do
		local angle = math.rad(-135 + 27 * i)
		local mark = new("Frame", {
			Size = px(if i % 5 == 0 then 2 else 1, 5),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Rotation = math.deg(angle),
			Position = center + px(math.sin(angle) * 31, -math.cos(angle) * 31),
		}, cell)
		paint(mark, { BackgroundColor3 = "InkDim" })
	end
	local skirt = new("Frame", {
		Size = px(50, 50),
		Position = center,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = rgb(33, 33, 35),
	}, cell)
	round(skirt, "full")
	stroke(skirt, BLACK, 0.3)
	shade(skirt, 5, 9, 0.38)
	shade(skirt, 1, 2, 0.62, WHITE, true)
	local face =
		new("Frame", { Size = px(37, 37), Position = scale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5) }, skirt)
	round(face, "full")
	spun(face)
	stroke(face, BLACK, 0.35)
	raise(face)
	local rotor = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1, ZIndex = 3 }, skirt)
	local pointer =
		new("Frame", { Size = px(3, 15), Position = UDim2.new(0.5, 0, 0, 2), AnchorPoint = Vector2.new(0.5, 0) }, rotor)
	round(pointer, 1)
	paint(pointer, { BackgroundColor3 = "Needle" })
	local value = engrave(cell, "", {
		Size = UDim2.new(1, 0, 0, 16),
		Position = px(0, 88),
		TextXAlignment = Enum.TextXAlignment.Center,
		TextSize = 13,
		FontFace = MONO,
	}, "InkDim")

	local dragging = false
	local initial = snap(options.Default or low)
	local shaft = spring(ratio(initial), 6, 1, function(at)
		rotor.Rotation = -135 + 270 * at
		value.Text = show(snap(low + (high - low) * at))
	end, 0.0004)
	local function draw(current)
		shaft.Hz = if dragging then 14 else 4.5
		shaft:To(ratio(current))
	end
	draw(initial)
	local control = self:_control("Knob", options, cell, initial, function(current)
		current = snap(current)
		if current then
			draw(current)
		end
		return current
	end)
	local function turn(current)
		current = snap(current)
		if current ~= control.Value then
			play("tick")
			control:Set(current)
		end
	end
	local hit = new("TextButton", { Size = px(76, 72), Position = px(4, 18), ZIndex = 5 }, cell)
	local origin = initial
	draggable(window, hit, function()
		dragging = true
		origin = control.Value
	end, function(position, start)
		local travel = (position.X - start.X) + (start.Y - position.Y)
		turn(origin + (high - low) * travel / 180)
	end, function()
		dragging = false
	end)
	window:_connect(hit.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			turn(control.Value + step * math.sign(input.Position.Z))
		end
	end)
	window:_connect(hit.MouseEnter, function()
		self._tab._page.ScrollingEnabled = false
	end)
	window:_connect(hit.MouseLeave, function()
		self._tab._page.ScrollingEnabled = true
	end)
	return control
end

function Section:Dropdown(options)
	local window = self._tab._window
	local multi = options.Multi == true
	local list = table.clone(options.Options or options.Values or {})
	local row, _, base = self:_captioned(options, 150)
	local closed = row.Size.Y.Offset
	row.ClipsDescendants = true

	local opening = new("TextButton", {
		Size = px(142, 25),
		Position = UDim2.new(1, -1, 0, base / 2),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 0,
	}, row)
	round(opening, 4)
	paint(opening, { BackgroundColor3 = "Paper" })
	new(
		"UIGradient",
		{ Rotation = 90, Color = sequence(rgb(150, 150, 150), WHITE, WHITE, rgb(168, 168, 168)) },
		opening
	)
	stroke(opening, BLACK, 0.35)
	sink(opening)
	local shown = text(opening, "", {
		Size = UDim2.new(1, -30, 1, 0),
		Position = px(8, 0),
		TextSize = 14,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	paint(shown, { TextColor3 = "PaperInk" })
	local arrow = text(opening, "▼", {
		Size = px(20, 25),
		Position = UDim2.new(1, -22, 0, 0),
		TextSize = 9,
		TextXAlignment = Enum.TextXAlignment.Center,
	})
	paint(arrow, { TextColor3 = warning })

	local tray =
		new("Frame", { Position = px(1, closed + 2), Size = UDim2.new(1, -2, 0, 0), ClipsDescendants = true }, row)
	round(tray, 5)
	paint(tray, { BackgroundColor3 = "Paper" })
	stroke(tray, BLACK, 0.4)
	shade(tray, 3, 6, 0.55, BLACK, true)
	local filter = new("TextBox", {
		Size = UDim2.new(1, -20, 0, 26),
		Position = px(10, 0),
		TextSize = 14,
		PlaceholderText = "Search",
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		Text = "",
	}, tray)
	paint(filter, {
		FontFace = "Body",
		TextColor3 = "PaperInk",
		PlaceholderColor3 = function(t)
			return t.PaperInk:Lerp(t.Paper, 0.45)
		end,
	})
	local scroller = new("ScrollingFrame", {
		ScrollBarThickness = 4,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarImageColor3 = BLACK,
		ScrollBarImageTransparency = 0.55,
	}, tray)
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, scroller)

	local open, control = false, nil
	local items = {}
	local unfold = spring(0, 4.2, 1, function(height)
		local shownHeight = math.max(height, 0)
		tray.Size = UDim2.new(1, -2, 0, shownHeight)
		tray.Visible = shownHeight > 0.5
		row.Size = UDim2.new(1, 0, 0, closed + math.min(shownHeight * 1.05, shownHeight + 6))
		arrow.Rotation = math.min(shownHeight / 60, 1) * 180
	end, 0.1)
	local function selected(option)
		if multi then
			return table.find(control.Value, option) ~= nil
		end
		return control.Value == option
	end
	local function refresh()
		if multi then
			shown.Text = if #control.Value == 0 then "None" else table.concat(control.Value, ", ")
		else
			shown.Text = if control.Value == nil then "None" else tostring(control.Value)
		end
		for option, item in items do
			item.bulb:Set(selected(option))
		end
	end
	local function resize()
		local count = 0
		for _, item in items do
			if item.button.Visible then
				count += 1
			end
		end
		local top = if #list > 8 then 28 else 3
		local inner = math.clamp(count, 1, 6) * 26
		filter.Visible = #list > 8
		scroller.Position = px(0, top)
		scroller.Size = UDim2.new(1, -3, 0, inner)
		local height = if open then top + inner + 3 else 0
		unfold:To(height)
	end
	local function setOpen(value)
		open = value
		resize()
	end
	local function build()
		for _, item in items do
			discard(item.button)
		end
		table.clear(items)
		for i, option in list do
			local button = new(
				"TextButton",
				{ Size = UDim2.new(1, 0, 0, 26), LayoutOrder = i, BackgroundColor3 = BLACK },
				scroller
			)
			local caption = text(button, tostring(option), {
				Position = px(28, 0),
				Size = UDim2.new(1, -34, 1, 0),
				TextSize = 14,
				TextTruncate = Enum.TextTruncate.AtEnd,
			})
			paint(caption, { TextColor3 = "PaperInk" })
			items[option] = { button = button, bulb = lamp(button, px(15, 13), 8) }
			button.MouseEnter:Connect(function()
				tween(button, 0.12, { BackgroundTransparency = 0.91 })
			end)
			button.MouseLeave:Connect(function()
				tween(button, 0.25, { BackgroundTransparency = 1 })
			end)
			button.Activated:Connect(function()
				play("tick")
				if multi then
					local copy = table.clone(control.Value)
					local at = table.find(copy, option)
					if at then
						table.remove(copy, at)
					else
						table.insert(copy, option)
					end
					control:Set(copy)
				else
					control:Set(option)
					setOpen(false)
				end
			end)
		end
	end

	local function playerNames()
		local names = {}
		for _, player in Players:GetPlayers() do
			if player ~= Players.LocalPlayer or options.IncludeSelf then
				table.insert(names, player.Name)
			end
		end
		table.sort(names)
		return names
	end
	if options.Special == "Players" then
		list = playerNames()
	end
	local initial = options.Default
	if multi then
		initial = if type(initial) == "table" then table.clone(initial) else {}
	end
	if not multi and initial == nil and not options.AllowNone then
		initial = list[1]
	end
	control = self:_control("Dropdown", options, row, initial, function(value)
		if multi then
			if type(value) ~= "table" then
				return nil
			end
			local kept = {}
			for _, option in list do
				if table.find(value, option) then
					table.insert(kept, option)
				end
			end
			value = kept
		elseif not table.find(list, value) then
			return nil
		end
		control.Value = value
		refresh()
		return value
	end)
	function control:Refresh(replacement, keep)
		list = table.clone(replacement)
		build()
		if multi then
			local kept = {}
			for _, option in control.Value do
				if keep and table.find(list, option) then
					table.insert(kept, option)
				end
			end
			control.Value = kept
		elseif not (keep and table.find(list, control.Value)) then
			control.Value = if options.AllowNone then nil else list[1]
		end
		filter.Text = ""
		refresh()
		resize()
	end
	build()
	refresh()
	resize()
	if options.Special == "Players" then
		local function update()
			task.defer(function()
				control:Refresh(playerNames(), true)
			end)
		end
		window:_connect(Players.PlayerAdded, update)
		window:_connect(Players.PlayerRemoving, function()
			task.delay(0.1, update)
		end)
	end
	window:_connect(filter:GetPropertyChangedSignal("Text"), function()
		local needle = string.lower(filter.Text)
		for option, item in items do
			item.button.Visible = needle == "" or string.find(string.lower(tostring(option)), needle, 1, true) ~= nil
		end
		if open then
			resize()
		end
	end)
	window:_connect(opening.Activated, function()
		play("press")
		setOpen(not open)
	end)
	return control
end

function Section:Keybind(options)
	local window = self._tab._window
	local mode = options.Mode or "Press"
	local row, _, base = self:_captioned(options, 92)
	local cap, legend, press = keyCap(row, {
		Size = px(80, 29),
		Position = UDim2.new(1, -2, 0, base / 2 - 1),
		AnchorPoint = Vector2.new(1, 0.5),
	})
	local initial = toKey(options.Default) or "None"
	legend(keyName(initial))
	local bound = table.clone(options)
	bound.Callback = options.ChangedCallback
	local control = self:_control("Keybind", bound, row, initial, function(value)
		local key = if value == "None" then "None" else toKey(value)
		if key then
			legend(keyName(key))
			task.defer(window._keysChanged, window)
		end
		return key
	end)
	control.Active = false
	function control:Listen()
		legend("PRESS...")
		press(true)
		window:_listen(function(key)
			play("press")
			press(false)
			if key then
				control:Set(key)
			else
				legend(keyName(control.Value))
			end
		end)
	end
	window:_connect(cap.Activated, function()
		control:Listen()
	end)
	local function state(value)
		control.Active = value
		fire(options.Callback, value)
	end
	table.insert(window._keys, {
		Control = control,
		Key = function()
			return control.Value
		end,
		Active = function()
			return control.Active
		end,
		Began = function()
			press(true)
			if mode == "Hold" then
				state(true)
			elseif mode == "Toggle" then
				state(not control.Active)
			else
				fire(options.Callback)
			end
		end,
		Ended = function()
			press(false)
			if mode == "Hold" and control.Active then
				state(false)
			end
		end,
	})
	return control
end

function Section:Textbox(options)
	local window = self._tab._window
	local lines = options.Lines or 1
	local row, _, base = self:_captioned(options, if lines > 1 then 0 else 150)
	local screen
	if lines > 1 then
		local top = row.Size.Y.Offset
		row.Size += px(0, lines * 16 + 14)
		screen = display(row, { Size = UDim2.new(1, -2, 0, lines * 16 + 8), Position = px(1, top) })
	else
		screen = display(
			row,
			{ Size = px(142, 25), Position = UDim2.new(1, -1, 0, base / 2), AnchorPoint = Vector2.new(1, 0.5) }
		)
	end
	local box = displayText(screen, options.Default or "", {
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = options.ClearOnFocus == true,
		PlaceholderText = options.Placeholder or "",
	}, "TextBox")
	if lines > 1 then
		box.MultiLine, box.TextWrapped = true, true
		box.TextYAlignment = Enum.TextYAlignment.Top
		box.Position, box.Size = px(6, 4), UDim2.new(1, -12, 1, -8)
	end
	paint(box, { PlaceholderColor3 = "LitDim" })
	local control = self:_control("Textbox", options, row, box.Text, function(value)
		value = tostring(value)
		if options.Numeric and value ~= "" and not tonumber(value) then
			return nil
		end
		box.Text = value
		return value
	end)
	window:_connect(box.FocusLost, function()
		if box.Text == control.Value then
			return
		end
		control:Set(box.Text)
		box.Text = control.Value
	end)
	return control
end

function Section:ColorPicker(options)
	local window = self._tab._window
	local row, _, base = self:_captioned(options, 60)
	local closed = row.Size.Y.Offset
	row.ClipsDescendants = true

	local jewel = new("TextButton", {
		Size = px(40, 22),
		Position = UDim2.new(1, -8, 0, base / 2),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundTransparency = 0,
		BackgroundColor3 = WHITE,
	}, row)
	round(jewel, "full")
	stroke(jewel, rgb(40, 40, 40), 0.15, 2)
	local jewelGlow = shade(jewel, 0, 9, 0.35)
	shade(jewel, 3, 3, 0.35, WHITE, true)
	shade(jewel, -3, 4, 0.5, BLACK, true)

	local drawer =
		new("Frame", { Position = px(4, closed + 4), Size = UDim2.new(1, -8, 0, 156), BackgroundTransparency = 1 }, row)
	local field = new("TextButton", { Size = UDim2.new(1, 0, 0, 92), BackgroundTransparency = 0 }, drawer)
	round(field, 5)
	stroke(field, BLACK, 0.3)
	local white = new("Frame", { Size = scale(1, 1), BackgroundColor3 = WHITE }, field)
	round(white, 5)
	new("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
	local dark = new("Frame", { Size = scale(1, 1), BackgroundColor3 = BLACK, ZIndex = 2 }, field)
	round(dark, 5)
	new("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, dark)
	shade(dark, 2, 4, 0.4, BLACK, true)
	local dot = new(
		"Frame",
		{ Size = px(11, 11), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 3 },
		field
	)
	round(dot, "full")
	stroke(dot, WHITE, 0, 2)
	shade(dot, 1, 3, 0.4)

	local strip = new(
		"TextButton",
		{ Size = UDim2.new(1, 0, 0, 12), Position = px(0, 102), BackgroundTransparency = 0, BackgroundColor3 = WHITE },
		drawer
	)
	round(strip, "full")
	stroke(strip, BLACK, 0.3)
	local rainbow = {}
	for i = 0, 6 do
		rainbow[i + 1] = Color3.fromHSV(i / 6 % 1, 1, 1)
	end
	new("UIGradient", { Color = sequence(table.unpack(rainbow)) }, strip)
	shade(strip, 2, 3, 0.4, BLACK, true)
	local handle = new(
		"Frame",
		{ Size = px(10, 20), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = WHITE, ZIndex = 2 },
		strip
	)
	round(handle, 3)
	paint(new("UIGradient", {}, handle), {
		Color = function(t)
			return sequence(t.Cap:Lerp(WHITE, 0.4), t.Cap:Lerp(BLACK, 0.45), t.Cap:Lerp(WHITE, 0.4))
		end,
	})
	stroke(handle, BLACK, 0.4)
	shade(handle, 2, 4, 0.4)

	local screen = display(drawer, { Size = px(92, 23), Position = px(0, 126) })
	local code = displayText(screen, "", {}, "TextBox")

	local hue, saturation, brightness = 0, 0, 1
	local function draw()
		local color = Color3.fromHSV(hue, saturation, brightness)
		jewel.BackgroundColor3 = color
		if jewelGlow then
			jewelGlow.Color = color
		end
		field.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
		dot.Position = scale(saturation, 1 - brightness)
		handle.Position = scale(hue, 0.5)
		code.Text = "#" .. string.upper(color:ToHex())
	end
	local initial = options.Default or theme.Lamp
	hue, saturation, brightness = initial:ToHSV()
	draw()
	local control = self:_control("ColorPicker", options, row, initial, function(value)
		if typeof(value) ~= "Color3" then
			return nil
		end
		local h, s, v = value:ToHSV()
		-- grey has no hue, keep the last one
		if s > 0 and v > 0 then
			hue = h
		end
		if v > 0 then
			saturation = s
		end
		brightness = v
		draw()
		return value
	end)
	local function push()
		draw()
		control.Value = Color3.fromHSV(hue, saturation, brightness)
		fire(options.Callback, control.Value)
		for _, listener in control._listeners do
			fire(listener, control.Value)
		end
		window:_touched()
	end
	local function pickField(position)
		local at = (position - field.AbsolutePosition) / field.AbsoluteSize
		saturation, brightness = math.clamp(at.X, 0, 1), 1 - math.clamp(at.Y, 0, 1)
		push()
	end
	local function pickHue(position)
		hue = math.clamp((position.X - strip.AbsolutePosition.X) / strip.AbsoluteSize.X, 0, 0.999)
		push()
	end
	draggable(window, field, pickField, pickField)
	draggable(window, strip, pickHue, pickHue)
	window:_connect(code.FocusLost, function()
		local ok, color = pcall(Color3.fromHex, code.Text)
		if ok then
			control:Set(color)
		else
			draw()
		end
	end)
	local open = false
	local unfold = spring(0, 4.2, 1, function(height)
		row.Size = UDim2.new(1, 0, 0, closed + math.max(height, 0))
		drawer.Visible = height > 0.5
	end, 0.1)
	window:_connect(jewel.Activated, function()
		open = not open
		play("press")
		unfold:To(if open then 162 else 0)
	end)
	return control
end

function Section:Meter(options)
	local window = self._tab._window
	local low, high = options.Min or 0, options.Max or 100
	local row = self:_row(104)
	local bezel =
		new("Frame", { Size = UDim2.new(1, 0, 0, 96), Position = px(0, 4), BackgroundColor3 = rgb(24, 24, 25) }, row)
	round(bezel, 6)
	shade(bezel, 3, 6, 0.55)
	shade(bezel, 1, 1, 0.65, WHITE, true)
	local face = new(
		"Frame",
		{ Size = UDim2.new(1, -10, 1, -10), Position = px(5, 5), ClipsDescendants = true, BackgroundColor3 = WHITE },
		bezel
	)
	round(face, 3)
	paint(new("UIGradient", { Type = Enum.GradientType.Radial, Offset = Vector2.new(0, 0.25), Scale = 1.5 }, face), {
		Color = function(t)
			return sequence(t.Paper:Lerp(WHITE, 0.55), t.Paper, t.Paper:Lerp(rgb(190, 130, 50), 0.38))
		end,
	})
	shade(face, 3, 7, 0.45, BLACK, true)

	local pivot, radius, sweep = UDim2.new(0.5, 0, 0, 112), 84, 48
	for i = 0, 20 do
		local angle = math.rad(-sweep + sweep * 2 * i / 20)
		local major = i % 5 == 0
		local mark = new("Frame", {
			Size = px(if major then 2 else 1, if major then 10 else 6),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Rotation = math.deg(angle),
			Position = pivot + px(math.sin(angle) * radius, -math.cos(angle) * radius),
		}, face)
		paint(mark, { BackgroundColor3 = if i >= 16 then warning else "PaperInk" })
		if major then
			local number = low + (high - low) * i / 20
			local label = text(face, if number % 1 == 0 then tostring(number) else string.format("%.1f", number), {
				Size = px(36, 12),
				AnchorPoint = Vector2.new(0.5, 0.5),
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Center,
				Position = pivot + px(math.sin(angle) * (radius + 13), -math.cos(angle) * (radius + 13)),
			})
			paint(label, { TextColor3 = if i >= 16 then warning else "PaperInk" })
		end
	end
	local caption = text(face, options.Name or options.Title or "VU", {
		Size = UDim2.new(1, 0, 0, 14),
		Position = px(0, 50),
		TextXAlignment = Enum.TextXAlignment.Center,
		FontFace = MICHROMA,
		TextSize = 10,
	})
	paint(caption, { TextColor3 = "PaperInk" })
	local rotor = new("Frame", {
		Size = px(2, (radius + 4) * 2),
		Position = pivot,
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		Rotation = -sweep,
		ZIndex = 3,
	}, face)
	local needle = new("Frame", { Size = scale(1, 0.5) }, rotor)
	paint(needle, { BackgroundColor3 = "PaperInk" })
	shade(needle, 2, 2, 0.6, BLACK, false, 3)
	local glare = new("Frame", { Size = scale(1, 1), BackgroundColor3 = WHITE, ZIndex = 5 }, face)
	round(glare, 3)
	new("UIGradient", {
		Rotation = 62,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.55),
			NumberSequenceKeypoint.new(0.34, 0.8),
			NumberSequenceKeypoint.new(0.35, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, glare)

	local plain = table.clone(options)
	plain.Flag = nil
	local control = self:_control("Meter", plain, row, options.Default or low, function(value)
		return tonumber(value)
	end)
	local position, velocity = 0, 0
	window:_connect(RunService.RenderStepped, function(delta)
		if not (window.Visible and self._tab:_shown()) then
			return
		end
		if options.Get then
			local ok, value = pcall(options.Get)
			if ok and type(value) == "number" then
				control.Value = value
			end
		end
		local target = math.clamp((control.Value - low) / (high - low), -0.03, 1.04)
		delta = math.min(delta, 1 / 30)
		velocity += ((target - position) * 150 - velocity * 15) * delta
		position += velocity * delta
		rotor.Rotation = -sweep + sweep * 2 * position
	end)
	return control
end

function Section:Range(options)
	local window = self._tab._window
	local low, high, _, snap, show, ratio = numeric(options)
	local row, _, base = self:_captioned(options, 118, 30)
	row.Size += px(0, 32)
	local screen =
		display(row, { Size = px(110, 21), Position = UDim2.new(1, 0, 0, base / 2), AnchorPoint = Vector2.new(1, 0.5) })
	local readout = displayText(screen, "")
	local track, filled = faderTrack(row, row.Size.Y.Offset - 34)
	local caps, faders, at = { faderCap(track), faderCap(track) }, {}, { 0, 1 }
	local function clean(value)
		if type(value) ~= "table" then
			return nil
		end
		local a, b = snap(value[1] or value.Min), snap(value[2] or value.Max)
		if not (a and b) then
			return nil
		end
		return { math.min(a, b), math.max(a, b) }
	end
	local initial = clean(options.Default or { low, high }) or { low, high }
	for i = 1, 2 do
		faders[i] = spring(ratio(initial[i]), 6, 1, function(value)
			at[i] = value
			caps[i].Position = scale(value, 0.5)
			filled.Position = UDim2.new(at[1], 3, 0.5, 0)
			filled.Size = UDim2.new(math.max(at[2] - at[1], 0), -6, 0, 2)
			readout.Text = show(snap(low + (high - low) * at[1])) .. " - " .. show(snap(low + (high - low) * at[2]))
		end, 0.0004)
	end
	local held
	local control = self:_control("Range", options, row, initial, function(value)
		value = clean(value)
		if value then
			for i = 1, 2 do
				faders[i].Hz = if held then 16 else 5
				faders[i]:To(ratio(value[i]))
			end
		end
		return value
	end)
	local hit = new("TextButton", { Size = UDim2.new(1, 18, 1, 8), Position = px(-9, -2), ZIndex = 5 }, track)
	local function follow(position)
		local target = math.clamp((position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
		local value = table.clone(control.Value)
		if not held then
			local a, b = ratio(value[1]), ratio(value[2])
			held = if math.abs(target - a) < math.abs(target - b) or (a == b and target < a) then 1 else 2
			caps[held].ZIndex, caps[3 - held].ZIndex = 4, 3
		end
		local moved = snap(low + (high - low) * target)
		moved = if held == 1 then math.min(moved, value[2]) else math.max(moved, value[1])
		if moved ~= value[held] then
			value[held] = moved
			play("tick")
			control:Set(value)
		end
	end
	draggable(window, hit, follow, follow, function()
		held = nil
	end)
	return control
end

function Section:Selector(options)
	local window = self._tab._window
	local values = options.Values or options.Options or {}
	local count = #values
	local row = self:_captioned(options, 0, 26)
	local top = row.Size.Y.Offset
	row.Size += px(0, 86)
	local center = UDim2.new(0.5, 0, 0, top + 46)
	local span = math.min(60, 240 / math.max(count - 1, 1))
	local function angleOf(i)
		return (i - (count + 1) / 2) * span
	end

	local skirt = new("Frame", { Size = px(46, 46), Position = center, AnchorPoint = Vector2.new(0.5, 0.5) }, row)
	round(skirt, "full")
	spun(skirt)
	stroke(skirt, BLACK, 0.4)
	shade(skirt, 5, 9, 0.4)
	local rotor = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1, ZIndex = 2 }, skirt)
	local handle = new(
		"Frame",
		{ Size = px(15, 54), Position = scale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = WHITE },
		rotor
	)
	round(handle, 5)
	new("UIGradient", { Color = sequence(rgb(24, 24, 26), rgb(92, 92, 96), rgb(40, 40, 43), rgb(16, 16, 18)) }, handle)
	shade(handle, 4, 6, 0.45)
	shade(handle, 1, 1, 0.7, WHITE, true)
	local mark = new(
		"Frame",
		{ Size = px(3, 17), Position = UDim2.new(0.5, 0, 0, 3), AnchorPoint = Vector2.new(0.5, 0) },
		handle
	)
	round(mark, 1)
	paint(mark, { BackgroundColor3 = "Needle" })

	local labels = {}
	local initial = if table.find(values, options.Default) then options.Default else values[1]
	local turn = spring(angleOf(table.find(values, initial) or 1), 4.6, 0.68, function(angle)
		rotor.Rotation = angle
	end, 0.05)
	local function draw(value)
		for i, label in labels do
			paint(
				label,
				{
					TextColor3 = if values[i] == value then "Ink" else "InkDim",
					FontFace = if values[i] == value then "Bold" else "Body",
				}
			)
		end
	end
	local control = self:_control("Selector", options, row, initial, function(value)
		local i = table.find(values, value)
		if not i then
			return nil
		end
		turn:To(angleOf(i))
		draw(value)
		return value
	end)
	for i, value in values do
		local angle = math.rad(angleOf(i))
		local x, y = math.sin(angle), -math.cos(angle)
		local dot = new(
			"Frame",
			{ Size = px(4, 4), Position = center + px(x * 33, y * 33), AnchorPoint = Vector2.new(0.5, 0.5) },
			row
		)
		round(dot, "full")
		paint(dot, { BackgroundColor3 = "InkDim" })
		local label = engrave(row, tostring(value), {
			Size = px(76, 16),
			Position = center + px(x * 42, y * 42),
			AnchorPoint = Vector2.new(0.5 - 0.5 * math.clamp(x * 1.6, -1, 1), 0.5 - y * 0.35),
			TextSize = 13,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = if x > 0.2
				then Enum.TextXAlignment.Left
				elseif x < -0.2 then Enum.TextXAlignment.Right
				else Enum.TextXAlignment.Center,
		})
		labels[i] = label
		local pick = new("TextButton", { Size = scale(1, 1), ZIndex = 5 }, label)
		window:_connect(pick.Activated, function()
			if control.Value ~= value then
				play("switch")
				control:Set(value)
			end
		end)
	end
	draw(initial)
	local hit = new(
		"TextButton",
		{ Size = px(56, 56), Position = center, AnchorPoint = Vector2.new(0.5, 0.5), ZIndex = 5 },
		row
	)
	window:_connect(hit.Activated, function()
		play("switch")
		control:Set(values[(table.find(values, control.Value) or 0) % count + 1])
	end)
	return control
end

function Section:Choice(options)
	local values = options.Values or options.Options or {}
	local row
	if options.Title or options.Name then
		row = self:_captioned(options, 0, 26)
	else
		row = self:_row(2)
	end
	local top = row.Size.Y.Offset
	row.Size += px(0, 36)
	local control
	local bank = keyBank(
		self._tab._window,
		row,
		{ Size = UDim2.new(1, 0, 0, 32), Position = px(0, top) },
		values,
		function(i)
			control:Set(values[i])
		end
	)
	local initial = if table.find(values, options.Default) then options.Default else values[1]
	bank:Select(table.find(values, initial))
	control = self:_control("Choice", options, row, initial, function(value)
		local i = table.find(values, value)
		if not i then
			return nil
		end
		bank:Select(i)
		return value
	end)
	return control
end

function Section:Counter(options)
	local window = self._tab._window
	local low, high, step, snap, show = numeric(options)
	local digits = math.max(#string.match(show(math.max(math.abs(low), math.abs(high))), "^%d*"), 1)
	local decimals = #(string.match(string.format("%.10g", step), "%.(%d+)") or "")
	local row, _, base = self:_captioned(options, digits * 17 + decimals * 17 + 90, 38)

	local cells = digits + decimals + (if low < 0 then 1 else 0)
	local width = cells * 17 + (if decimals > 0 then 6 else 0) + 6
	local case = new("Frame", {
		Size = px(width, 28),
		Position = UDim2.new(1, -32, 0, base / 2),
		AnchorPoint = Vector2.new(1, 0.5),
		BackgroundColor3 = rgb(14, 14, 15),
	}, row)
	round(case, 4)
	sink(case)
	local drums, x = {}, 3
	local sign
	local function cell(content)
		local pane = new(
			"Frame",
			{ Size = px(16, 22), Position = px(x, 3), BackgroundColor3 = rgb(34, 34, 36), ClipsDescendants = true },
			case
		)
		round(pane, 2)
		x += 17
		if content then
			return text(
				pane,
				content,
				{
					TextXAlignment = Enum.TextXAlignment.Center,
					FontFace = MONO,
					TextSize = 16,
					TextColor3 = rgb(240, 238, 230),
				}
			)
		end
		return pane
	end
	if low < 0 then
		sign = cell("")
	end
	for i = 1, digits + decimals do
		if i == digits + 1 then
			local point =
				new("Frame", { Size = px(3, 3), Position = px(x + 1, 20), BackgroundColor3 = rgb(240, 238, 230) }, case)
			round(point, "full")
			x += 6
		end
		local hole = cell()
		local strip = new("Frame", { Size = px(16, 22), BackgroundTransparency = 1 }, hole)
		-- extra digit on both ends so it can roll past 0
		for n = -1, 10 do
			text(strip, tostring(n % 10), {
				Size = px(16, 22),
				Position = px(0, n * 22),
				TextXAlignment = Enum.TextXAlignment.Center,
				FontFace = MONO,
				TextSize = 16,
				TextColor3 = if i > digits then rgb(255, 120, 96) else rgb(240, 238, 230),
			})
		end
		local curve = new("Frame", { Size = scale(1, 1), BackgroundColor3 = WHITE, ZIndex = 3 }, hole)
		new("UIGradient", {
			Rotation = 90,
			Color = ColorSequence.new(BLACK),
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2),
				NumberSequenceKeypoint.new(0.35, 1),
				NumberSequenceKeypoint.new(0.65, 1),
				NumberSequenceKeypoint.new(1, 0.2),
			}),
		}, curve)
		drums[i] = spring(0, 4.5, 0.85, function(value)
			strip.Position = px(0, -22 * ((value + 0.5) % 10 - 0.5))
		end, 0.005)
	end
	local function draw(value)
		local figures = string.gsub(
			string.format(
				"%0" .. (digits + decimals + (if decimals > 0 then 1 else 0)) .. "." .. decimals .. "f",
				math.abs(value)
			),
			"%.",
			""
		)
		for i, drum in drums do
			local digit = tonumber(string.sub(figures, i, i)) or 0
			-- shortest way round
			local travel = (digit - drum.Goal) % 10
			if travel > 5 then
				travel -= 10
			end
			drum:To(drum.Goal + travel)
		end
		if sign then
			sign.Text = if value < 0 then "-" else ""
		end
	end
	local initial = snap(options.Default or low)
	draw(initial)
	local control = self:_control("Counter", options, row, initial, function(value)
		value = snap(value)
		if value then
			draw(value)
		end
		return value
	end)
	local function button(glyph, position, direction)
		local cap = pushButton(
			window,
			row,
			glyph,
			{ Size = px(26, 28), Position = position, AnchorPoint = Vector2.new(1, 0.5) },
			function() end
		)
		local hold = 0
		window:_connect(cap.MouseButton1Down, function()
			hold += 1
			local mine, pause = hold, 0.4
			control:Set(control.Value + step * direction)
			task.spawn(function()
				while true do
					task.wait(pause)
					if mine ~= hold or window.Destroyed then
						return
					end
					pause = math.max(pause * 0.7, 0.05)
					play("tick")
					control:Set(control.Value + step * direction)
				end
			end)
		end)
		local function release()
			hold += 1
		end
		window:_connect(cap.MouseButton1Up, release)
		window:_connect(cap.MouseLeave, release)
	end
	button("+", UDim2.new(1, 0, 0, base / 2), 1)
	button("–", UDim2.new(1, -width - 38, 0, base / 2), -1)
	return control
end

function Section:Graph(options)
	local window = self._tab._window
	local low, high = options.Min or 0, options.Max or 100
	local height = options.Height or 96
	local points = 60
	local page = self._tab
	local row = self:_row(height + 8)
	local bezel = new(
		"Frame",
		{ Size = UDim2.new(1, 0, 0, height), Position = px(0, 4), BackgroundColor3 = rgb(22, 22, 23) },
		row
	)
	round(bezel, 8)
	shade(bezel, 3, 6, 0.55)
	shade(bezel, 1, 1, 0.65, WHITE, true)
	local tube = new(
		"Frame",
		{ Size = UDim2.new(1, -12, 1, -12), Position = px(6, 6), BackgroundColor3 = WHITE, ClipsDescendants = true },
		bezel
	)
	round(tube, 7)
	paint(new("UIGradient", { Type = Enum.GradientType.Radial, Scale = 1.6 }, tube), {
		Color = function(t)
			return sequence(t.GlassLit, t.Glass)
		end,
	})
	shade(tube, 2, 8, 0.25, BLACK, true)
	for i = 1, 7 do
		local line = new(
			"Frame",
			{ Size = UDim2.new(0, 1, 1, 0), Position = scale(i / 8, 0), BackgroundTransparency = 0.82 },
			tube
		)
		paint(line, { BackgroundColor3 = "Lit" })
	end
	for i = 1, 3 do
		local line = new(
			"Frame",
			{ Size = UDim2.new(1, 0, 0, 1), Position = scale(0, i / 4), BackgroundTransparency = 0.82 },
			tube
		)
		paint(line, { BackgroundColor3 = "Lit" })
	end
	local caption = displayText(
		tube,
		options.Title or options.Name or "",
		{
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(0.6, 0, 0, 16),
			Position = px(7, 3),
			TextSize = 11,
			ZIndex = 4,
		}
	)
	paint(caption, { TextColor3 = "LitDim" })
	local readout = displayText(
		tube,
		"",
		{
			TextXAlignment = Enum.TextXAlignment.Right,
			Size = UDim2.new(0.4, -14, 0, 16),
			Position = UDim2.new(0.6, 7, 0, 3),
			TextSize = 11,
			ZIndex = 4,
		}
	)
	local segments, samples = {}, table.create(points + 1, low)
	for i = 1, points do
		local segment = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = px(0, 0), ZIndex = 3 }, tube)
		paint(segment, { BackgroundColor3 = "Lit" })
		segment.BackgroundTransparency = 0.65 * (1 - i / points)
		segments[i] = segment
	end
	local beam = new("Frame", { Size = px(5, 5), AnchorPoint = Vector2.new(0.5, 0.5), ZIndex = 4 }, tube)
	round(beam, "full")
	paint(beam, { BackgroundColor3 = "Lit" })
	local halo = shade(beam, 0, 8, 0.1)
	if halo then
		paint(halo, { Color = "Lit" })
	end

	local plain = table.clone(options)
	plain.Flag = nil
	local control = self:_control("Graph", plain, row, low, function(value)
		return tonumber(value)
	end)
	local function draw()
		local factor = math.max(window._scale.Scale, 0.01)
		local w, h = tube.AbsoluteSize.X / factor, tube.AbsoluteSize.Y / factor
		if w < 2 then
			return
		end
		local function place(i)
			local level = math.clamp((samples[i] - low) / math.max(high - low, 1e-6), 0, 1)
			return (i - 1) / points * (w - 10), h - 6 - level * (h - 26)
		end
		local x1, y1 = place(1)
		for i = 1, points do
			local x2, y2 = place(i + 1)
			local dx, dy = x2 - x1, y2 - y1
			segments[i].Size = px(math.sqrt(dx * dx + dy * dy) + 1, 1.6)
			segments[i].Position = px((x1 + x2) / 2, (y1 + y2) / 2)
			segments[i].Rotation = math.deg(math.atan2(dy, dx))
			x1, y1 = x2, y2
		end
		beam.Position = px(x1, y1)
	end
	function control:Push(value)
		value = tonumber(value)
		if not value then
			return
		end
		table.remove(samples, 1)
		table.insert(samples, value)
		control.Value = value
		readout.Text = (if value % 1 == 0 then tostring(value) else string.format("%.1f", value))
			.. (options.Suffix or "")
		if page:_shown() and window.Visible then
			draw()
		end
	end
	control.Set = function(_, value)
		control:Push(value)
	end
	if options.Get then
		local waited, rate = 0, options.Rate or 0.08
		window:_connect(RunService.RenderStepped, function(delta)
			waited += delta
			if waited < rate then
				return
			end
			waited = 0
			local ok, value = pcall(options.Get)
			if ok then
				control:Push(value)
			end
		end)
	end
	return control
end

function Section:Progress(options)
	local low, high = options.Min or 0, options.Max or 1
	local count = 24
	local row, _, base = self:_captioned(options, 60, 26)
	local top = row.Size.Y.Offset
	row.Size += px(0, 24)
	local percent = engrave(
		row,
		"",
		{
			Size = px(56, base),
			Position = UDim2.new(1, -56, 0, 0),
			TextXAlignment = Enum.TextXAlignment.Right,
			FontFace = MONO,
			TextSize = 13,
		},
		"InkDim"
	)
	local slot = display(row, { Size = UDim2.new(1, 0, 0, 18), Position = px(0, top) })
	local cells, level = {}, 0
	local function draw(t)
		for i, segment in cells do
			local lit = math.clamp(level * count - i + 1, 0, 1)
			segment.BackgroundColor3 = t.Glass:Lerp(t.Lit, 0.12):Lerp(t.Lamp:Lerp(WHITE, 0.18), lit)
		end
	end
	for i = 1, count do
		cells[i] = new(
			"Frame",
			{
				Size = UDim2.new(1 / count, -2, 1, -8),
				Position = UDim2.new((i - 1) / count, 1 + (if i == 1 then 2 else 0), 0, 4),
			},
			slot
		)
		round(cells[i], 1)
	end
	cells[1].Size = UDim2.new(1 / count, -4, 1, -8)
	cells[count].Size = UDim2.new(1 / count, -4, 1, -8)
	paint(slot, {
		BackgroundColor3 = function(t)
			draw(t)
			return t.Glass
		end,
	})
	local meter = spring(0, 3, 1, function(value)
		level = value
		percent.Text = string.format("%d%%", math.round(value * 100))
		draw(theme)
	end)
	local plain = table.clone(options)
	plain.Flag = nil
	local initial = options.Default or low
	local function apply(value)
		value = tonumber(value)
		if value then
			meter:To(math.clamp((value - low) / (high - low), 0, 1))
		end
		return value
	end
	apply(initial)
	return self:_control("Progress", plain, row, initial, apply)
end

function Section:Log(options)
	options = options or {}
	local height, limit = options.Height or 130, options.Limit or 120
	local row = self:_row(height + 8)
	local sheet = new(
		"Frame",
		{ Size = UDim2.new(1, 0, 0, height), Position = px(0, 4), BackgroundColor3 = WHITE, ClipsDescendants = true },
		row
	)
	round(sheet, 4)
	paint(new("UIGradient", { Rotation = 90 }, sheet), {
		Color = function(t)
			return sequence(
				t.Paper:Lerp(BLACK, 0.26),
				t.Paper:Lerp(WHITE, 0.3),
				t.Paper:Lerp(WHITE, 0.3),
				t.Paper:Lerp(BLACK, 0.2)
			)
		end,
	})
	stroke(sheet, BLACK, 0.35)
	sink(sheet)
	local roll = new("ScrollingFrame", {
		Size = UDim2.new(1, -6, 1, -8),
		Position = px(3, 4),
		ScrollBarThickness = 4,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarImageColor3 = BLACK,
		ScrollBarImageTransparency = 0.6,
		ScrollingDirection = Enum.ScrollingDirection.Y,
	}, sheet)
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, roll)
	new("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 8) }, roll)
	local plain = table.clone(options)
	plain.Flag, plain.Title = nil, options.Title or "Log"
	local control = self:_control("Log", plain, row, nil, function()
		return nil
	end)
	local lines, serial = {}, 0
	function control:Print(message, color)
		serial += 1
		local atEnd = roll.CanvasPosition.Y >= roll.AbsoluteCanvasSize.Y - roll.AbsoluteWindowSize.Y - 24
		local stamp = if options.Timestamps == false then "" else os.date("%H:%M:%S") .. "  "
		local line = text(roll, stamp .. tostring(message), {
			Size = scale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			TextWrapped = true,
			FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json"),
			TextSize = 12,
			LayoutOrder = serial,
		})
		if color then
			line.TextColor3 = color
		else
			paint(line, { TextColor3 = "PaperInk" })
		end
		table.insert(lines, line)
		if #lines > limit then
			discard(table.remove(lines, 1))
		end
		if atEnd then
			task.delay(0.03, function()
				if not roll.Parent then
					return
				end
				tween(
					roll,
					0.25,
					{
						CanvasPosition = Vector2.new(
							0,
							math.max(roll.AbsoluteCanvasSize.Y - roll.AbsoluteWindowSize.Y, 0)
						),
					}
				)
			end)
		end
	end
	function control:Clear()
		for _, line in lines do
			discard(line)
		end
		table.clear(lines)
	end
	return control
end

function Section:Status(options)
	local row, _, base = self:_captioned(options, 150)
	local bulb = lamp(row, UDim2.new(1, -140, 0, base / 2), 10, options.Color)
	local screen =
		display(row, { Size = px(122, 22), Position = UDim2.new(1, 0, 0, base / 2), AnchorPoint = Vector2.new(1, 0.5) })
	local label = displayText(screen, tostring(options.Value or options.Default or ""), {})
	bulb:Set(options.Lit ~= false)
	local plain = table.clone(options)
	plain.Flag = nil
	local control = self:_control("Status", plain, row, label.Text, function(value)
		return tostring(value)
	end)
	control.Set = function(_, value, color)
		control.Value = tostring(value)
		label.Text = control.Value
		if color == false then
			bulb:Set(false)
		elseif color then
			bulb:Set(true, color)
		end
	end
	return control
end

function Section:Paragraph(options)
	if options.Title then
		local row = self:_row(22)
		engrave(row, options.Title, { FontFace = "Bold" })
	end
	return self:Label(options.Content or options.Text or "")
end

local Page = {}
Page.__index = Page

local function newPage(window, tab, name)
	local sheet = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1, Visible = false }, tab._area)
	local scroller = new("ScrollingFrame", {
		Size = scale(1, 1),
		ScrollBarThickness = 5,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		VerticalScrollBarInset = Enum.ScrollBarInset.None,
		ScrollBarImageTransparency = 0.35,
	}, sheet)
	paint(scroller, { ScrollBarImageColor3 = "InkDim" })
	new("UIPadding", {
		PaddingLeft = UDim.new(0, 14),
		PaddingRight = UDim.new(0, 14),
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 14),
	}, scroller)
	local flow = new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal,
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 10),
	}, scroller)
	local columns = {}
	for i = 1, 2 do
		columns[i] = new("Frame", {
			Size = UDim2.new(0.5, -5, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = i,
		}, scroller)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10) }, columns[i])
	end
	return setmetatable({
		Name = name,
		_window = window,
		_tab = tab,
		_sheet = sheet,
		_page = scroller,
		_columns = columns,
		_flow = flow,
		_count = 0,
	}, Page)
end

function Page:_shown()
	return self._tab._page.Visible and self._sheet.Visible
end

function Page:Section(options)
	if type(options) == "string" then
		options = { Name = options }
	end
	options = options or {}
	self._count += 1
	local side = options.Side
	if side == "Left" then
		side = 1
	elseif side == "Right" then
		side = 2
	end
	local column = self._columns[side or (self._count - 1) % 2 + 1]

	local panel = new("Frame", {
		Size = scale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = self._count,
	}, column)
	round(panel, 7, true)
	paint(panel, { BackgroundColor3 = "Panel", BackgroundTransparency = "PanelT" })
	paint(stroke(panel, BLACK, 0.35), { Color = "MetalLo" })
	local lip = shade(panel, 1, 0, 0.35)
	if lip then
		lip.Spread = px(1, 1)
		paint(lip, { Color = "MetalHi" })
	end
	new("UIPadding", {
		PaddingLeft = UDim.new(0, 12),
		PaddingRight = UDim.new(0, 12),
		PaddingTop = UDim.new(0, 9),
		PaddingBottom = UDim.new(0, 9),
	}, panel)
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, panel)
	local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 1, Visible = false }, panel)
	local holder = new(
		"Frame",
		{ Size = scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2 },
		panel
	)
	local list =
		new("Frame", { Size = scale(1, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, holder)
	paint(new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list), {
		Padding = function(t)
			return UDim.new(0, math.round(t.Spacing))
		end,
	})
	local heading = options.Name or options.Title
	local section = setmetatable({
		Title = heading or "",
		Collapsed = false,
		_tab = self,
		_list = list,
		_order = 0,
		_folds = {},
		_panel = panel,
	}, Section)
	self._current = section
	self._tab._current = section
	if heading then
		local window = self._window
		head.Visible = true
		engrave(head, heading, { FontFace = MICHROMA, TextSize = 11, Size = UDim2.new(1, -20, 0, 17) })
		if options.Collapsible ~= false then
			local mark = engrave(head, "▼", {
				Size = px(16, 16),
				Position = UDim2.new(1, -8, 0, 8),
				AnchorPoint = Vector2.new(0.5, 0.5),
				TextSize = 8,
				TextXAlignment = Enum.TextXAlignment.Center,
			}, "InkDim")
			local fold = folding(window, holder, list)
			local turn = spring(0, 4, 1, function(value)
				mark.Rotation = -90 * value
			end)
			local id = self._tab.Name .. "/" .. (self.Name or "") .. "/" .. heading
			function section:SetCollapsed(collapsed, instant)
				if section.Collapsed == collapsed then
					return
				end
				section.Collapsed = collapsed
				fold(not collapsed, instant)
				turn:To(if collapsed then 1 else 0)
				local memory = window:_memory()
				memory.Folded = memory.Folded or {}
				memory.Folded[id] = if collapsed == (options.Collapsed == true) then nil else collapsed
				Analog:_store()
			end
			window:_connect(head.Activated, function()
				play("press")
				section:SetCollapsed(not section.Collapsed)
			end)
			local folded = window:_memory().Folded
			local start = folded and folded[id]
			if start == nil then
				start = options.Collapsed == true
			end
			if start then
				task.defer(function()
					section:SetCollapsed(true, true)
				end)
			end
		end
	end
	return section
end

local Tab = {}
Tab.__index = Tab

function Tab:_first()
	if not self._pages[1] then
		local page = newPage(self._window, self)
		page._sheet.Visible = true
		self._pages[1], self._shownPage = page, page
		self._window:_layout()
	end
	return self._pages[1]
end

function Tab:Section(options)
	return self:_first():Section(options)
end

function Tab:AddPage(options)
	local name = if type(options) == "table" then options.Name or options.Title or "Page" else options or "Page"
	if self._pages[1] and not self._pages[1].Name then
		self._pages[1].Name = "General"
	end
	local page = newPage(self._window, self, name)
	table.insert(self._pages, page)
	if not self._shownPage then
		self._shownPage = page
		page._sheet.Visible = true
	end
	if self._keyBank then
		discard(self._keyBank.Instance)
	end
	local names = {}
	for i, entry in self._pages do
		names[i] = entry.Name
	end
	self._keyBank = keyBank(
		self._window,
		self._page,
		{ Size = UDim2.new(1, -28, 0, 30), Position = px(14, 10) },
		names,
		function(i)
			self:SelectPage(i)
		end
	)
	self._keyBank:Select(table.find(self._pages, self._shownPage))
	self._area.Position, self._area.Size = px(0, 44), UDim2.new(1, 0, 1, -44)
	self._window:_layout()
	return page
end

function Tab:SelectPage(page)
	if type(page) == "number" then
		page = self._pages[page]
	end
	if type(page) == "string" then
		for _, candidate in self._pages do
			if candidate.Name == page then
				page = candidate
				break
			end
		end
	end
	if type(page) ~= "table" or page == self._shownPage then
		return
	end
	local old = self._shownPage
	self._shownPage = page
	if self._keyBank then
		self._keyBank:Select(table.find(self._pages, page))
	end
	self._turn(old._sheet, page._sheet, if table.find(self._pages, page) > table.find(self._pages, old) then 1 else -1)
end

local aliases = {
	AddToggle = "Toggle",
	AddSlider = "Slider",
	AddKnob = "Knob",
	AddDropdown = "Dropdown",
	AddKeybind = "Keybind",
	AddInput = "Textbox",
	AddColorpicker = "ColorPicker",
	AddMeter = "Meter",
	AddButton = "Button",
	AddParagraph = "Paragraph",
	AddLabel = "Label",
	AddDivider = "Divider",
	AddSelector = "Selector",
	AddChoice = "Choice",
	AddRange = "Range",
	AddCounter = "Counter",
	AddGraph = "Graph",
	AddProgress = "Progress",
	AddLog = "Log",
	AddStatus = "Status",
}
-- fluent style names
for alias, method in aliases do
	Section[alias] = function(self, id, options)
		if type(id) == "string" and type(options) == "table" then
			options = table.clone(options)
			options.Flag = options.Flag or id
			return self[method](self, options)
		end
		return self[method](self, id)
	end
	local function direct(self, ...)
		local section = self._current or self:Section({})
		return section[alias](section, ...)
	end
	Tab[alias], Page[alias] = direct, direct
end
Tab.AddSection, Page.AddSection = Tab.Section, Page.Section

local Window = {}
Window.__index = Window

local HEADER, TUNER = 46, 62
local COLLAPSED = HEADER + TUNER + 22

function Window:_connect(signal, callback)
	local connection = signal:Connect(callback)
	self._connections[connection] = true
	self._made += 1
	if self._made % 200 == 0 then
		for old in self._connections do
			if not old.Connected then
				self._connections[old] = nil
			end
		end
	end
	return connection
end

function Window:_columnWidth()
	local width = self._size.X - theme.Cheek * 2 - 28
	return (if width < 470 then width else (width - 10) / 2) - 24
end

function Window:_layout()
	local narrow = self._size.X - theme.Cheek * 2 - 28 < 470
	for _, tab in self._tabs do
		for _, page in tab._pages do
			page._flow.FillDirection = if narrow then Enum.FillDirection.Vertical else Enum.FillDirection.Horizontal
			for _, column in page._columns do
				column.Size = if narrow then scale(1, 0) else UDim2.new(0.5, -5, 0, 0)
			end
		end
	end

	local count = #self._tabs
	if count == 0 then
		return
	end
	local visible = self._size.X - theme.Cheek * 2 - 28 - 8
	local width = math.max(visible / count, 84)
	local total = width * count
	self._dial.CanvasSize = px(total, 0)
	for i, tab in self._tabs do
		tab._station.Size = UDim2.new(0, width, 1, 0)
		tab._station.Position = px(width * (i - 1), 0)
	end
	local wanted = count * 10
	while #self._marks > wanted do
		discard(table.remove(self._marks))
	end
	while #self._marks < wanted do
		local mark = new("Frame", { AnchorPoint = Vector2.new(0.5, 1) }, self._dial)
		paint(mark, { BackgroundColor3 = "LitDim" })
		table.insert(self._marks, mark)
	end
	for i, mark in self._marks do
		local major = (i - 6) % 10 == 0
		mark.Size = px(1, if major then 13 elseif (i - 1) % 5 == 0 then 9 else 6)
		mark.Position = UDim2.new(0, width * (i - 1) / 10, 1, -8)
	end
	if self._active then
		local center = self._active._station.Position.X.Offset + width / 2
		self._center = center
		if self._opened then
			self._glide:Snap(center)
		end
	end
end

function Window:Tab(options)
	if type(options) == "string" then
		options = { Name = options }
	end
	local name = options.Name or options.Title or "Tab"
	local page =
		new("Frame", { Name = name, Size = scale(1, 1), Visible = false, BackgroundTransparency = 1 }, self._body)
	local area = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true }, page)
	local station =
		new("TextButton", { Text = string.upper(name), FontFace = MICHROMA, TextSize = 12, ZIndex = 3 }, self._dial)
	new("UIPadding", { PaddingBottom = UDim.new(0, 25) }, station)
	local halo = shade(station, 0, 7, 1)
	if halo then
		halo.Mode = Enum.ApplyShadowMode.Text
		paint(halo, { Color = "Lit" })
	end
	local tab = setmetatable({
		Name = name,
		_window = self,
		_page = page,
		_area = area,
		_pages = {},
		_station = station,
		_turn = carousel(),
	}, Tab)
	local tuned = 0
	paint(station, {
		TextColor3 = function(t)
			return t.LitDim:Lerp(t.Lit, tuned)
		end,
	})
	tab._tune = spring(0, 2.6, 1, function(value)
		tuned = math.clamp(value, 0, 1)
		station.TextColor3 = theme.LitDim:Lerp(theme.Lit, tuned)
		if halo then
			halo.Transparency = math.clamp(1 - 0.75 * tuned * theme.Glow, 0, 1)
		end
	end)
	self:_connect(station.MouseEnter, function()
		if self._active ~= tab then
			tab._tune:To(0.35)
		end
	end)
	self:_connect(station.MouseLeave, function()
		if self._active ~= tab then
			tab._tune:To(0)
		end
	end)
	if options.Icon then
		local icon = new("ImageLabel", {
			Image = if tonumber(options.Icon) then "rbxassetid://" .. options.Icon else options.Icon,
			Size = px(14, 14),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(
				0.5,
				-TextService:GetTextSize(string.upper(name), 12, Enum.Font.Michroma, Vector2.new(400, 20)).X / 2 - 5,
				0.5,
				0
			),
		}, station)
		paint(icon, { ImageColor3 = "Lit" })
	end
	local last = #self._tabs
	if self._settingsTab then
		table.insert(self._tabs, last, tab)
	else
		table.insert(self._tabs, tab)
	end
	self:_connect(station.Activated, function()
		if self._active ~= tab then
			play("switch")
			self:SelectTab(tab)
		end
	end)
	if not self._active and not options.Hidden then
		self._active = tab
		page.Visible = true
		tab._tune:Snap(1)
	end
	self:_layout()
	return tab
end

Window.AddTab = Window.Tab

function Window:SelectTab(tab)
	if type(tab) == "number" then
		tab = self._tabs[tab]
	end
	if type(tab) == "string" then
		for _, candidate in self._tabs do
			if candidate.Name == tab then
				tab = candidate
				break
			end
		end
	end
	if type(tab) ~= "table" or tab == self._active or not self._active then
		return
	end
	local old = self._active
	old._tune:To(0)
	tab._tune:To(1)
	self._active = tab

	self._turn(old._page, tab._page, if table.find(self._tabs, tab) > table.find(self._tabs, old) then 1 else -1)

	local station = tab._station
	local center = station.Position.X.Offset + station.Size.X.Offset / 2
	self._center = center
	if self._opened then
		self._glide:To(center)
	end
	tween(
		self._dial,
		0.45,
		{
			CanvasPosition = Vector2.new(
				math.max(center * self._scale.Scale - self._dial.AbsoluteWindowSize.X / 2, 0),
				0
			),
		}
	)
	if self.Collapsed then
		self:SetCollapsed(false)
	end
end

function Window:SetSize(size)
	if typeof(size) == "UDim2" then
		size = Vector2.new(size.X.Offset, size.Y.Offset)
	end
	self._size = Vector2.new(math.max(size.X, 340), math.max(size.Y, 260))
	self._height:Snap(if self.Collapsed then COLLAPSED else self._size.Y)
	self:_layout()
end

function Window:SetScale(value)
	self._userScale = math.clamp(value, 0.5, 2)
	self:_fit()
end

function Window:_fit()
	local view = self.Gui.AbsoluteSize
	if view.X < 1 then
		return
	end
	local limit = math.min((view.X - 16) / self._size.X, (view.Y - 16) / self._size.Y)
	self._target = math.min(self._userScale, math.max(limit, 0.35))
	self:_place()
end

function Window:_place()
	local open = self._show.Value
	local view, height = self.Gui.AbsoluteSize, self.Root.Size.Y.Offset * self._target
	local drop = 0
	local lifted = 1 + 0.012 * self._lift.Value
	self._scale.Scale = self._target * lifted
	if settings.Opening == "Zoom" then
		self._scale.Scale = self._target * (0.8 + 0.2 * open) * lifted
	elseif settings.Opening == "Slide" then
		drop = (1 - open) * math.max(view.Y / 2 + height / 2 + 60 - self._y.Value, 0)
	end
	self.Root.Position = UDim2.new(0.5, self._x.Value, 0.5, self._y.Value + drop)
	self._backdrop.BackgroundTransparency = 1 - settings.Dim / 100 * math.clamp(open, 0, 1)
	if settings.Reflections and view.X > 1 then
		local x, y = self._x.Value / view.X, (self._y.Value + drop) / view.Y
		self._sheen.Offset = Vector2.new(-x * 0.9, -y * 0.35)
		self._gloss.Offset = Vector2.new(x * 0.8, 0)
		local angle = math.round(20 + x * 110 + y * 70)
		if angle ~= self._mirrorAngle then
			self._mirrorAngle = angle
			for gradient in mirrors do
				gradient.Rotation = angle
			end
		end
	end
end

function Window:_moveTo(x, y, instant)
	local view = self.Gui.AbsoluteSize
	if view.X > 1 then
		x = math.clamp(x, -view.X / 2, view.X / 2)
		y = math.clamp(
			y,
			-view.Y / 2 + self._size.Y * self._target / 2 - 10,
			view.Y / 2 + self._size.Y * self._target / 2 - 60
		)
	end
	if instant or not settings.SmoothDrag then
		self._x:Snap(x)
		self._y:Snap(y)
	else
		self._x:To(x)
		self._y:To(y)
	end
end

function Window:_memory()
	local memory = settings.Windows[self.Title]
	if not memory then
		memory = {}
		settings.Windows[self.Title] = memory
	end
	return memory
end

function Window:_remember()
	if not settings.Remember then
		return
	end
	local memory = self:_memory()
	memory.X, memory.Y, memory.W, memory.H = self._x.Goal, self._y.Goal, self._size.X, self._size.Y
	Analog:_store()
end

function Window:SetCollapsed(collapsed)
	self.Collapsed = collapsed
	self._grip.Visible = not collapsed
	self._foldLabel.Text = if collapsed then "+" else "–"
	self._height:To(if collapsed then COLLAPSED else self._size.Y)
end

function Window:SetVisible(visible)
	if self.Visible == visible then
		return
	end
	self.Visible = visible
	if not visible then
		self:_closeMenu()
		self:_hover(nil)
	end
	self._power:Set(visible)
	self.Root.Modal = visible and self:_freesMouse()
	self._show.Hz = if visible then 2.3 else 3
	if visible then
		self.Root.Visible = true
		self._warm:Snap(0)
	end
	if settings.Opening == "None" then
		self._show:Snap(if visible then 1 else 0)
	else
		self._show:To(if visible then 1 else 0)
	end
	if visible then
		task.delay(if settings.Animations and settings.Opening ~= "None" then 0.22 else 0, function()
			if self.Visible then
				self._opened = true
				self._warm:To(1)
				self._glide:To(self._center)
			end
		end)
	end
	self._reopen.Visible = not visible and UserInputService.TouchEnabled
end

function Window:_freesMouse()
	if settings.FreeMouse ~= nil then
		return settings.FreeMouse
	end
	return self._freeMouse
end

function Window:Toggle()
	self:SetVisible(not self.Visible)
end

function Window:OnUnload(callback)
	table.insert(self._unload, callback)
end

function Window:Destroy()
	if self.Destroyed then
		return
	end
	self.Destroyed = true
	self.Visible = false
	for _, callback in self._unload do
		fire(callback)
	end
	for connection in self._connections do
		connection:Disconnect()
	end
	for flag, control in self._flags do
		if Analog.Flags[flag] == control then
			Analog.Flags[flag] = nil
		end
	end
	local at = table.find(Analog.Windows, self)
	if at then
		table.remove(Analog.Windows, at)
	end
	if env.__AnalogWindows and env.__AnalogWindows[self.Title] == self then
		env.__AnalogWindows[self.Title] = nil
	end
	discard(self.Gui)
end

local function pack(value)
	if typeof(value) == "Color3" then
		return { color = value:ToHex() }
	end
	if typeof(value) == "EnumItem" then
		return { key = value.Name }
	end
	return value
end

local function unpackValue(value)
	if type(value) == "table" and value.color then
		return hex(value.color)
	end
	if type(value) == "table" and value.key then
		return value.key
	end
	return value
end

function Window:_configPath(name)
	return self._configFolder .. "/" .. string.gsub(name, "[^%w%-_ ]", "_") .. ".json"
end

function Window:SaveConfig(name)
	if not canStore then
		return false, "file access is not available"
	end
	local data = {}
	local keys = {}
	for flag, control in self._flags do
		data[flag] = pack(control.Value)
		if control.Key and control.Key ~= "None" then
			keys[flag] = control.Key.Name
		end
	end
	if next(keys) then
		data["@keys"] = keys
	end
	return pcall(function()
		local path = ""
		for part in string.gmatch(self._configFolder, "[^/]+") do
			path = if path == "" then part else path .. "/" .. part
			if not isfolder(path) then
				makefolder(path)
			end
		end
		writefile(self:_configPath(name or "default"), HttpService:JSONEncode(data))
	end)
end

function Window:LoadConfig(name)
	local path = self:_configPath(name or "default")
	if not canStore or not isfile(path) then
		return false, "config not found"
	end
	local ok, data = pcall(function()
		return HttpService:JSONDecode(readfile(path))
	end)
	if not ok or type(data) ~= "table" then
		return false, "config is damaged"
	end
	self._loading = true
	local keys = if type(data["@keys"]) == "table" then data["@keys"] else {}
	data["@keys"] = nil
	for flag, control in self._flags do
		if control.Bind and not keys[flag] and control.Key ~= "None" then
			control:Bind("None")
		end
	end
	for flag, key in keys do
		local control = self._flags[flag]
		if control and control.Bind then
			control:Bind(key)
		elseif not control then
			self._pendingKeys[flag] = key
		end
	end
	for flag, value in data do
		if self._flags[flag] then
			self:_apply(flag, value)
		else
			self._pending[flag] = value
		end
	end
	self._loading = false
	return true
end

function Window:_apply(flag, value)
	local control = self._flags[flag]
	if not control then
		return
	end
	local ok, err = pcall(control.Set, control, unpackValue(value))
	if not ok then
		warn("[Analog] could not load " .. flag .. ": " .. tostring(err))
	end
end

function Window:DeleteConfig(name)
	local path = self:_configPath(name)
	if canStore and delfile and isfile(path) then
		delfile(path)
	end
end

function Window:ListConfigs()
	local names = {}
	if canStore and listfiles and isfolder(self._configFolder) then
		for _, path in listfiles(self._configFolder) do
			local name = string.match(path, "([^/\\]+)%.json$")
			if name then
				table.insert(names, name)
			end
		end
		table.sort(names)
	end
	return names
end

function Window:_touched()
	if not self._autoSave or self._loading or self._saving then
		return
	end
	self._saving = true
	task.delay(1, function()
		self._saving = false
		if not self.Destroyed then
			self:SaveConfig("autosave")
		end
	end)
end

function Window:_listen(callback)
	if self._capture then
		self._capture(nil)
	end
	self._capture = callback
end

function Window:_keysChanged()
	if self._bindsPlate then
		self._bindsPlate.Refresh()
	end
end

function Window:_listenToInput()
	local function matches(entry, input)
		local key = entry.Key()
		return key ~= "None" and (input.KeyCode == key or input.UserInputType == key)
	end
	self:_connect(UserInputService.InputBegan, function(input, processed)
		local kind = input.UserInputType
		if self._capture then
			local key
			if kind == Enum.UserInputType.Keyboard then
				key = input.KeyCode
				if key == Enum.KeyCode.Escape or key == Enum.KeyCode.Backspace then
					key = "None"
				end
			elseif kind == Enum.UserInputType.MouseButton2 or kind == Enum.UserInputType.MouseButton3 then
				key = kind
			elseif not isPress(input) then
				return
			end
			local capture = self._capture
			self._capture = nil
			capture(key)
			return
		end
		if UserInputService:GetFocusedTextBox() then
			return
		end
		if self.ToggleKey ~= "None" and (input.KeyCode == self.ToggleKey or kind == self.ToggleKey) then
			self:Toggle()
			return
		end
		if
			typeof(settings.PanicKey) == "EnumItem"
			and (input.KeyCode == settings.PanicKey or kind == settings.PanicKey)
		then
			Analog:Unload()
			return
		end
		if self._menuOpen and isPress(input) and not self:_overMenu(input.Position) then
			self:_closeMenu()
		end
		if kind == Enum.UserInputType.MouseButton2 and self.Visible then
			local control = self:_controlAt(input.Position)
			if control then
				self:_openMenu(control, input.Position)
				return
			end
		end
		if processed then
			return
		end
		for _, entry in table.clone(self._keys) do
			if matches(entry, input) and not entry.Control.Locked then
				entry.Began()
			end
		end
	end)
	self:_connect(UserInputService.InputEnded, function(input)
		for _, entry in self._keys do
			if matches(entry, input) and not entry.Control.Locked then
				entry.Ended()
			end
		end
	end)
	local looked = 0
	self:_connect(UserInputService.InputChanged, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseMovement or not self.Visible then
			return
		end
		if os.clock() - looked < 1 / 60 then
			return
		end
		looked = os.clock()
		self._pointer = input.Position
		self:_hover(self:_controlAt(input.Position))
	end)
	self:_connect(UserInputService.TouchLongPress, function(positions, state, processed)
		if state ~= Enum.UserInputState.Begin or not self.Visible then
			return
		end
		local control = self:_controlAt(positions[1])
		if control then
			self:_openMenu(control, positions[1])
		end
	end)
end

local function inside(object, position)
	local corner, size = object.AbsolutePosition, object.AbsoluteSize
	return position.X >= corner.X
		and position.Y >= corner.Y
		and position.X <= corner.X + size.X
		and position.Y <= corner.Y + size.Y
end

function Window:_controlAt(position)
	if self.Collapsed or self._overlay or not inside(self._body, position) then
		return nil
	end
	for _, control in self._index do
		local section = control._section
		if
			control.Visible
			and not section.Collapsed
			and section._tab:_shown()
			and inside(control.Instance, position)
			and inside(section._tab._page, position)
		then
			return control
		end
	end
	return nil
end

local TAPE = rgb(27, 27, 30)
local function tape(parent, content, color, class)
	local strip = new(class or "Frame", { BackgroundTransparency = 0, BackgroundColor3 = WHITE }, parent)
	round(strip, 2)
	new(
		"UIGradient",
		{ Rotation = 90, Color = sequence(color:Lerp(WHITE, 0.16), color, color:Lerp(BLACK, 0.25)) },
		strip
	)
	shade(strip, 3, 7, 0.55)
	shade(strip, 1, 0, 0.75, WHITE, true)
	local label = text(strip, content, {
		FontFace = "Bold",
		TextSize = 13,
		TextColor3 = rgb(244, 243, 238),
		Position = px(10, 0),
		Size = UDim2.new(1, -20, 1, 0),
	})
	return strip, label
end

function Window:_hover(control)
	if control == self._hovered then
		return
	end
	local old = self._hovered
	self._hovered = control
	if old and old._light then
		old._light:To(0)
	end
	self._tipSerial = (self._tipSerial or 0) + 1
	if self._tip then
		discard(self._tip)
		self._tip = nil
	end
	if not control then
		return
	end

	if settings.RowLight then
		if not control._light then
			local bar = new(
				"Frame",
				{
					Name = "Light",
					Size = UDim2.new(1, 14, 1, 0),
					Position = px(-7, 0),
					BackgroundTransparency = 1,
					ZIndex = 0,
				},
				control.Instance
			)
			round(bar, 5, true)
			paint(bar, { BackgroundColor3 = "Ink" })
			control._light = spring(0, 5, 1, function(value)
				bar.BackgroundTransparency = 1 - 0.06 * value
			end, 0.01)
		end
		control._light:To(1)
	end
	local hint = if control.Locked then control._reason or "Locked" else control._options.Tooltip
	if not hint or not settings.Tooltips then
		return
	end
	local serial = self._tipSerial
	task.delay(0.45, function()
		if serial ~= self._tipSerial or self.Destroyed or self._menuOpen then
			return
		end
		local bounds = TextService:GetTextSize(hint, 13, Enum.Font.BuilderSansBold, Vector2.new(230, 1000))
		local strip, label = tape(self.Gui, hint, TAPE)
		label.TextWrapped = true
		strip.ZIndex = 40
		local size = bounds + Vector2.new(26, 12)
		local at = self._pointer or Vector3.zero
		local view = self.Gui.AbsoluteSize
		local origin = self.Gui.AbsolutePosition
		local x = math.clamp(at.X - origin.X + 14, 4, math.max(view.X - size.X - 4, 4))
		local y = at.Y - origin.Y + 20
		if y + size.Y > view.Y - 4 then
			y = at.Y - origin.Y - size.Y - 8
		end
		strip.Position = px(x, y)
		strip.ClipsDescendants = true
		label.Size = px(bounds.X + 6, size.Y)
		spring(0, 5, 1, function(value)
			strip.Size = px(math.max(size.X * value, 0), size.Y)
		end):To(1)
		self._tip = strip
	end)
end

function Window:_overMenu(position)
	return self._menu ~= nil and inside(self._menu, position)
end

function Window:_closeMenu()
	if not self._menu then
		return
	end
	local menu = self._menu
	self._menu, self._menuOpen = nil, false
	discard(menu)
end

local function describe(value)
	if value == nil then
		return ""
	end
	if type(value) == "boolean" then
		return if value then "on" else "off"
	end
	if typeof(value) == "Color3" then
		return "#" .. string.upper(value:ToHex())
	end
	if typeof(value) == "EnumItem" then
		return value.Name
	end
	if type(value) == "table" then
		local parts = {}
		for i, part in value do
			parts[i] = tostring(part)
		end
		return table.concat(parts, ", ")
	end
	return tostring(value)
end

function Window:_openMenu(control, position)
	self:_closeMenu()
	self:_hover(nil)
	if control.Locked then
		return
	end
	local entries = {}
	local resettable = control.Default ~= nil
		and control.Type ~= "Meter"
		and control.Type ~= "Graph"
		and control.Type ~= "Progress"
		and control.Type ~= "Status"
	if resettable then
		table.insert(entries, {
			"Reset to " .. (if describe(control.Default) == "" then "empty" else describe(control.Default)),
			function()
				control:Reset()
			end,
		})
	end
	if setclipboard and control.Value ~= nil then
		table.insert(entries, {
			"Copy value",
			function()
				setclipboard(describe(control.Value))
			end,
		})
	end
	if control.Listen then
		table.insert(entries, {
			if control.Key and control.Key ~= "None" then "Change key" else "Assign key",
			function()
				control:Listen()
			end,
		})
	end
	if control.Bind and control.Key ~= "None" then
		if control.Type == "Toggle" then
			local other = if control.KeyMode == "Hold" then "Toggle" else "Hold"
			table.insert(entries, {
				"Key mode: " .. string.lower(other),
				function()
					control.KeyMode = other
				end,
			})
		end
		table.insert(entries, {
			"Remove key",
			function()
				control:Bind("None")
			end,
			true,
		})
	end
	if #entries == 0 then
		return
	end

	play("press")
	local factor = self._target
	local width = 0
	for _, entry in entries do
		width = math.max(
			width,
			TextService:GetTextSize(entry[1], 13, Enum.Font.BuilderSansBold, Vector2.new(260, 30)).X + 30
		)
	end
	local view, origin = self.Gui.AbsoluteSize, self.Gui.AbsolutePosition
	local height = #entries * 27
	local menu = new("Frame", {
		Size = px(width, height),
		BackgroundTransparency = 1,
		ZIndex = 50,
		Position = px(
			math.clamp(position.X - origin.X + 4, 4, math.max(view.X - width * factor - 4, 4)),
			math.clamp(position.Y - origin.Y + 4, 4, math.max(view.Y - height * factor - 4, 4))
		),
	}, self.Gui)
	new("UIScale", { Scale = factor }, menu)
	for i, entry in entries do
		local strip, label = tape(menu, entry[1], if entry[3] then rgb(150, 28, 26) else TAPE, "TextButton")
		label.TextTruncate = Enum.TextTruncate.AtEnd
		strip.Position = px(0, (i - 1) * 27)
		strip.ClipsDescendants = true
		label.Size = px(width - 20, 24)
		local feed = spring(0, 5.5, 1, function(value)
			strip.Size = px(math.max(width * value, 0), 24)
		end)
		task.delay((i - 1) * 0.035, function()
			feed:To(1)
		end)
		strip.MouseEnter:Connect(function()
			tween(label, 0.12, { Position = px(14, 0) })
		end)
		strip.MouseLeave:Connect(function()
			tween(label, 0.18, { Position = px(10, 0) })
		end)
		strip.Activated:Connect(function()
			play("tick")
			self:_closeMenu()
			entry[2]()
		end)
	end
	self._menu, self._menuOpen = menu, true
end

function Window:_depend(control, condition)
	local source, wanted = condition, nil
	if type(condition) == "table" and not condition.Set then
		source, wanted = condition[1], condition[2]
	end
	local first = true
	local function check(value)
		local met
		if wanted == nil then
			met = value and value ~= "" and value ~= "None"
		elseif type(value) == "table" then
			met = table.find(value, wanted) ~= nil
		else
			met = value == wanted
		end
		control:SetVisible(met and true or false, first)
		first = false
	end
	task.defer(function()
		local other = if type(source) == "table" then source else self._flags[source]
		if not other then
			warn("[Analog] DependsOn: no control with the id " .. tostring(source))
			return
		end
		table.insert(other._watchers, check)
		check(other.Value)
	end)
end

function Window:_scrim(close)
	local scrim = new(
		"TextButton",
		{
			Size = scale(1, 1),
			BackgroundColor3 = BLACK,
			BackgroundTransparency = 1,
			ZIndex = 60,
			ClipsDescendants = true,
		},
		self._body
	)
	if close then
		self:_connect(scrim.Activated, close)
	end
	self._overlay = scrim
	self:_hover(nil)
	return scrim
end

local function metalCard(parent, size)
	local card = new("Frame", { Size = size, AnchorPoint = Vector2.new(0.5, 0), ZIndex = 61, Active = true }, parent)
	round(card, 7, true)
	paint(card, { BackgroundColor3 = "Metal" })
	texture(card, metalTexture, metalTile, "Metal", 7)
	local edge = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1 }, card)
	round(edge, 7, true)
	raise(edge)
	stroke(card, BLACK, 0.4)
	shade(card, 8, 20, 0.35)
	return card
end

function Window:Dialog(options)
	if self._closeOverlay then
		self._closeOverlay(true)
	end
	if self.Collapsed then
		self:SetCollapsed(false)
	end
	local content = options.Content or options.Text or ""
	local width = math.min(340, self._size.X - theme.Cheek * 2 - 50)
	local textHeight = TextService:GetTextSize(content, 15, Enum.Font.BuilderSans, Vector2.new(width - 40, 1000)).Y
	local height = 46 + textHeight + 60
	local scrim = self:_scrim(nil)
	local card = metalCard(scrim, px(width, height))
	engrave(
		card,
		options.Title or "",
		{
			FontFace = MICHROMA,
			TextSize = 13,
			Position = px(20, 14),
			Size = UDim2.new(1, -40, 0, 20),
			TextTruncate = Enum.TextTruncate.AtEnd,
		}
	)
	engrave(
		card,
		content,
		{
			Position = px(20, 42),
			Size = UDim2.new(1, -40, 0, textHeight + 4),
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		}
	)
	local drop = spring(0, 3.2, 0.86, function(value)
		scrim.BackgroundTransparency = 1 - 0.5 * math.clamp(value, 0, 1)
		card.Position = UDim2.new(0.5, 0, 0, -height - 30 + (height + 30 + 34) * value)
		if value <= 0.001 and scrim:GetAttribute("Closing") then
			discard(scrim)
		end
	end)
	local function close(instant)
		if self._overlay == scrim then
			self._overlay, self._closeOverlay = nil, nil
		end
		if not scrim.Parent then
			return
		end
		scrim:SetAttribute("Closing", true)
		drop.Damping = 1
		if instant then
			drop:Snap(0)
		else
			drop:To(0)
		end
	end
	self._closeOverlay = close
	local buttons = options.Buttons or { { Title = "OK" } }
	local each = (width - 40 - (#buttons - 1) * 8) / #buttons
	for i, button in buttons do
		pushButton(self, card, button.Title or "OK", {
			Size = px(each, 34),
			Position = UDim2.new(0, 20 + (i - 1) * (each + 8), 1, -50),
		}, function()
			if self._overlay ~= scrim then
				return
			end
			close()
			fire(button.Callback)
		end)
	end
	drop:To(1)
	return { Close = close }
end

function Window:Reveal(control)
	if type(control) == "string" then
		control = self._flags[control]
	end
	if not control then
		return
	end
	local section = control._section
	local page = section._tab
	if section.Collapsed then
		section:SetCollapsed(false)
	end
	self:SelectTab(page._tab)
	page._tab:SelectPage(page)
	task.delay(0.3, function()
		if self.Destroyed or not control.Instance.Parent then
			return
		end
		local scroller, factor = page._page, self._scale.Scale
		local offset = control.Instance.AbsolutePosition.Y
			- scroller.AbsolutePosition.Y
			+ scroller.CanvasPosition.Y
			- 70 * factor
		local limit = math.max(scroller.AbsoluteCanvasSize.Y - scroller.AbsoluteWindowSize.Y, 0)
		tween(scroller, 0.4, { CanvasPosition = Vector2.new(0, math.clamp(offset, 0, limit)) })
		local frame = new(
			"Frame",
			{ Size = UDim2.new(1, 14, 1, 2), Position = px(-7, -1), BackgroundTransparency = 1, ZIndex = 25 },
			control.Instance
		)
		round(frame, 6)
		local ring = stroke(frame, theme.Lamp, 1, 2)
		local glow = shade(frame, 0, 10, 1, theme.Lamp)
		local pulse
		pulse = spring(0, 1.1, 1, function(value)
			local strength = math.sin(math.clamp(value, 0, 1) * math.pi)
			ring.Transparency = 1 - strength
			if glow then
				glow.Transparency = 1 - 0.6 * strength
			end
			if pulse and value >= 1 then
				discard(frame)
			end
		end)
		pulse:To(1)
	end)
end

function Window:_search(open)
	if not open then
		if self._finderOpen then
			self._closeOverlay()
		end
		return
	end
	if self._closeOverlay then
		self._closeOverlay(true)
	end
	if self.Collapsed then
		self:SetCollapsed(false)
	end
	self._finderOpen = true
	local close
	local scrim = self:_scrim(function()
		close()
	end)
	local width = math.min(420, self._size.X - theme.Cheek * 2 - 40)
	local card = new(
		"Frame",
		{
			Size = px(width, 44),
			AnchorPoint = Vector2.new(0.5, 0),
			ZIndex = 61,
			Active = true,
			ClipsDescendants = true,
			BackgroundColor3 = WHITE,
		},
		scrim
	)
	round(card, 5)
	paint(new("UIGradient", { Rotation = 90 }, card), {
		Color = function(t)
			return sequence(t.Paper:Lerp(WHITE, 0.4), t.Paper)
		end,
	})
	shade(card, 8, 20, 0.4)
	local entry = new("TextBox", {
		Size = px(width - 32, 40),
		Position = px(16, 2),
		TextSize = 16,
		Text = "",
		PlaceholderText = "Find a control",
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
	}, card)
	paint(entry, {
		FontFace = "Body",
		TextColor3 = "PaperInk",
		PlaceholderColor3 = function(t)
			return t.PaperInk:Lerp(t.Paper, 0.45)
		end,
	})
	local rule =
		new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = px(0, 42), BackgroundTransparency = 0.35 }, card)
	paint(rule, { BackgroundColor3 = "Needle" })
	local tall = spring(44, 4.5, 1, function(value)
		card.Size = px(width, value)
	end, 0.1)
	local results = {}
	local function refresh()
		for _, result in results do
			discard(result)
		end
		table.clear(results)
		local query = string.lower(entry.Text)
		if query ~= "" then
			local ranked = {}
			for order, control in self._index do
				local at = string.find(string.lower(control.Title), query, 1, true)
				local place = control._section
				local path = place._tab._tab.Name
					.. (if place._tab.Name then " / " .. place._tab.Name else "")
					.. (if place.Title ~= "" then " / " .. place.Title else "")
				if control.Visible and (at or string.find(string.lower(path), query, 1, true)) then
					table.insert(
						ranked,
						{
							control,
							path,
							(if at == 1 then 0 elseif at then 1 else 2) * 10000
								+ (if place._tab._tab == self._settingsTab then 5000 else 0)
								+ order,
						}
					)
				end
			end
			table.sort(ranked, function(a, b)
				return a[3] < b[3]
			end)
			for i = 1, math.min(#ranked, 7) do
				local control, path = ranked[i][1], ranked[i][2]
				local line = new(
					"TextButton",
					{ Size = px(width, 30), Position = px(0, 44 + (i - 1) * 30), BackgroundColor3 = BLACK },
					card
				)
				local name = text(
					line,
					control.Title,
					{
						Position = px(16, 0),
						Size = UDim2.new(0.5, -16, 1, 0),
						TextTruncate = Enum.TextTruncate.AtEnd,
						FontFace = "Bold",
						TextSize = 14,
					}
				)
				paint(name, { TextColor3 = "PaperInk" })
				local where = text(
					line,
					path,
					{
						Position = scale(0.5, 0),
						Size = UDim2.new(0.5, -16, 1, 0),
						TextTruncate = Enum.TextTruncate.AtEnd,
						TextSize = 13,
						TextXAlignment = Enum.TextXAlignment.Right,
					}
				)
				paint(where, {
					TextColor3 = function(t)
						return t.PaperInk:Lerp(t.Paper, 0.35)
					end,
				})
				local under = new(
					"Frame",
					{ Size = UDim2.new(1, -20, 0, 1), Position = UDim2.new(0, 10, 1, -1), BackgroundTransparency = 0.8 },
					line
				)
				paint(under, { BackgroundColor3 = "PaperInk" })
				line.MouseEnter:Connect(function()
					tween(line, 0.12, { BackgroundTransparency = 0.92 })
				end)
				line.MouseLeave:Connect(function()
					tween(line, 0.25, { BackgroundTransparency = 1 })
				end)
				line.Activated:Connect(function()
					play("press")
					close()
					self:Reveal(control)
				end)
				results[i] = line
			end
		end
		self._firstResult = results[1]
		tall:To(44 + #results * 30 + (if #results > 0 then 6 else 0))
	end
	local slide = spring(0, 3.4, 1, function(value)
		scrim.BackgroundTransparency = 1 - 0.45 * math.clamp(value, 0, 1)
		card.Position = UDim2.new(0.5, 0, 0, -card.Size.Y.Offset - 30 + (card.Size.Y.Offset + 44) * value)
		if value <= 0.001 and scrim:GetAttribute("Closing") then
			discard(scrim)
		end
	end)
	close = function(instant)
		self._finderOpen = false
		if self._overlay == scrim then
			self._overlay, self._closeOverlay = nil, nil
		end
		if not scrim.Parent then
			return
		end
		scrim:SetAttribute("Closing", true)
		pcall(entry.ReleaseFocus, entry)
		if instant then
			slide:Snap(0)
		else
			slide:To(0)
		end
	end
	self._closeOverlay = close
	self._finderEntry = entry
	entry:GetPropertyChangedSignal("Text"):Connect(refresh)
	slide:To(1)
	task.defer(function()
		if entry.Parent then
			entry:CaptureFocus()
		end
	end)
end

function Window:_plate(name, size, x, y)
	local memory = self:_memory()
	memory.Plates = memory.Plates or {}
	local place = memory.Plates[name]
	local frame = new("Frame", { Name = name, Size = size, Active = true, Visible = false, ZIndex = 2 }, self.Gui)
	local zoom = new("UIScale", {}, frame)
	round(frame, 6, true)
	paint(frame, { BackgroundColor3 = "Metal" })
	texture(frame, metalTexture, metalTile, "Metal", 6)
	local edge = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1 }, frame)
	round(edge, 6, true)
	raise(edge)
	stroke(frame, BLACK, 0.4)
	shade(frame, 5, 12, 0.45)
	local plate = { Frame = frame, Shown = false }
	local posX, posY, open
	local function put()
		if not open then
			return
		end
		frame.Position = px(posX.Value, posY.Value)
		zoom.Scale = settings.Scale / 100 * (0.7 + 0.3 * open.Value)
		frame.Visible = open.Value > 0.02
	end
	posX = spring(if place then place.X else x, 13, 1, put, 0.05)
	posY = spring(if place then place.Y else y, 13, 1, put, 0.05)
	open = spring(0, 4, 0.8, put)
	local startX, startY = 0, 0
	draggable(self, frame, function()
		startX, startY = posX.Goal, posY.Goal
	end, function(position, start)
		local view = self.Gui.AbsoluteSize
		posX:To(math.clamp(startX + position.X - start.X, 0, math.max(view.X - 40, 0)))
		posY:To(math.clamp(startY + position.Y - start.Y, 0, math.max(view.Y - 24, 0)))
	end, function()
		local current = self:_memory()
		current.Plates = current.Plates or {}
		current.Plates[name] = { X = posX.Goal, Y = posY.Goal }
		Analog:_store()
	end)
	function plate.Show(shown)
		plate.Shown = shown
		open:To(if shown then 1 else 0)
	end
	return plate
end

function Window:_startPlates()
	local status = self:_plate("Status", px(330, 34), 16, 64)
	lamp(status.Frame, px(16, 17), 9):Set(true)
	local screen = display(status.Frame, { Size = UDim2.new(1, -36, 1, -10), Position = px(29, 5) })
	local reading = displayText(screen, "", { TextXAlignment = Enum.TextXAlignment.Center })
	self._statusPlate = status

	local binds = self:_plate("Keys", px(210, 40), 16, 110)
	engrave(
		binds.Frame,
		"Keys",
		{ FontFace = MICHROMA, TextSize = 11, Position = px(12, 6), Size = UDim2.new(1, -24, 0, 18) }
	)
	local rows = {}
	function binds.Refresh()
		for _, row in rows do
			discard(row.Frame)
		end
		table.clear(rows)
		local count = 0
		for _, entry in self._keys do
			local key = entry.Key()
			if key ~= "None" and entry.Control ~= self._bound.ToggleKey and entry.Control ~= self._bound.PanicKey then
				local frame = new(
					"Frame",
					{ Size = UDim2.new(1, -20, 0, 24), Position = px(10, 26 + count * 24), BackgroundTransparency = 1 },
					binds.Frame
				)
				local bulb = lamp(frame, px(7, 12), 7)
				engrave(
					frame,
					entry.Control.Title,
					{
						Position = px(20, 0),
						Size = UDim2.new(1, -80, 1, 0),
						TextSize = 14,
						TextTruncate = Enum.TextTruncate.AtEnd,
					}
				)
				engrave(
					frame,
					keyName(key),
					{
						Position = UDim2.new(1, -60, 0, 0),
						Size = px(60, 24),
						TextSize = 13,
						FontFace = "Bold",
						TextXAlignment = Enum.TextXAlignment.Right,
					},
					"InkDim"
				)
				table.insert(rows, { Frame = frame, Bulb = bulb, Active = entry.Active })
				count += 1
			end
		end
		if count == 0 then
			local frame = new(
				"Frame",
				{ Size = UDim2.new(1, -20, 0, 24), Position = px(12, 26), BackgroundTransparency = 1 },
				binds.Frame
			)
			engrave(frame, "No keys assigned", { TextSize = 13 }, "InkDim")
			table.insert(rows, { Frame = frame })
			count = 1
		end
		tween(binds.Frame, 0.25, { Size = px(210, 34 + count * 24) })
	end
	self._bindsPlate = binds

	local frames, since = 60, 0
	self:_connect(RunService.RenderStepped, function(delta)
		frames += (1 / math.max(delta, 1e-4) - frames) * 0.04
		since += delta
		if since < 0.2 then
			return
		end
		since = 0
		if status.Shown then
			local ok, ping = pcall(function()
				return Players.LocalPlayer:GetNetworkPing() * 1000
			end)
			reading.Text = string.format(
				"%s  %d FPS  %d MS  %s",
				string.sub(self.Title, 1, 14),
				math.round(frames),
				if ok then math.round(ping) else 0,
				os.date("%H:%M")
			)
		end
		if binds.Shown then
			for _, row in rows do
				if row.Bulb then
					row.Bulb:Set(row.Active() and true or false)
				end
			end
		end
	end)
	status.Show(settings.Plate)
	binds.Refresh()
	binds.Show(settings.Binds)
end

function Window:SettingsTab()
	if self._settingsTab then
		return self._settingsTab
	end
	local tab = self:Tab({ Title = "Settings", Hidden = true })
	self._settingsTab = tab

	local function keys(source)
		local names = {}
		for key in source do
			table.insert(names, key)
		end
		table.sort(names)
		return names
	end
	local function bind(section, method, key, options)
		options.Default = if settings[key] ~= nil then settings[key] else options.Default
		options.Callback = function(value)
			Analog:Set(key, value)
		end
		self._bound[key] = section[method](section, options)
	end

	local look = tab:AddPage("Look")
	local finish = look:Section({ Title = "Finish", Side = "Left" })
	bind(
		finish,
		"Dropdown",
		"Finish",
		{
			Title = "Preset",
			Values = keys(Analog.Themes),
			Default = Analog.ThemeName,
			Tooltip = "Brings its own wood, faceplate and colours.",
		}
	)
	bind(finish, "Dropdown", "Wood", { Title = "Cabinet", Values = keys(WOODS), Default = theme.Wood })
	bind(finish, "Dropdown", "Cabinet", { Title = "Side panels", Values = { "Wide", "Slim" } })
	bind(finish, "Dropdown", "Material", { Title = "Faceplate", Values = keys(MATERIALS), Default = theme.Material })
	bind(finish, "Dropdown", "Knobs", { Title = "Knobs and levers", Values = keys(KNOBS) })
	bind(finish, "Dropdown", "Font", { Title = "Lettering", Values = keys(FONTS) })
	bind(finish, "Choice", "Switches", { Title = "Switches", Values = { "Lever", "Rocker", "Slide" } })
	bind(finish, "Toggle", "Screws", { Title = "Screws" })

	local colors = look:Section({ Title = "Colors", Side = "Right" })
	bind(
		colors,
		"ColorPicker",
		"Metal",
		{ Title = "Faceplate", Default = theme.Metal, Tooltip = "Lettering and buttons adapt to stay readable." }
	)
	bind(colors, "ColorPicker", "Dial", { Title = "Dial light", Default = theme.LitDim })
	bind(colors, "ColorPicker", "Lamp", { Title = "Lamps", Default = theme.Lamp })
	bind(colors, "ColorPicker", "Needle", { Title = "Needle", Default = theme.Needle })

	local own = look:Section({ Title = "My looks", Side = "Right" })
	local lookName = own:Textbox({ Title = "Name", Placeholder = "look name" })
	local looks = own:Dropdown({
		Title = "Saved",
		Values = keys(settings.Looks),
		AllowNone = true,
		Callback = function(value)
			lookName:Set(value)
		end,
	})
	self._looksPicker = looks
	own:Button({
		Title = "Save look",
		Callback = function()
			if lookName.Value == "" then
				Analog:Notify({ Title = "No name", Content = "Give the look a name first.", Type = "Warning" })
				return
			end
			Analog:SaveLook(lookName.Value)
			Analog:Notify({ Title = "Look saved", Content = lookName.Value, Type = "Success" })
		end,
	})
	own:Button({
		Title = "Apply look",
		Callback = function()
			if not Analog:ApplyLook(lookName.Value) then
				Analog:Notify({ Title = "Not found", Content = "There is no look with this name.", Type = "Error" })
			end
		end,
	})
	own:Button({
		Title = "Delete look",
		Callback = function()
			Analog:DeleteLook(lookName.Value)
		end,
	})
	if setclipboard then
		own:Button({
			Title = "Copy as code",
			Callback = function()
				setclipboard(Analog:ExportLook())
				Analog:Notify({
					Title = "Copied",
					Content = "Paste it into another window to share the look.",
					Type = "Success",
				})
			end,
		})
	end
	own:Textbox({
		Title = "Paste code",
		Placeholder = "{...}",
		Callback = function(value)
			if value ~= "" and not Analog:ImportLook(value) then
				Analog:Notify({ Title = "Not a look", Content = "The code could not be read.", Type = "Error" })
			end
		end,
	})
	own:Button({
		Title = "Surprise me",
		Callback = function()
			Analog:RandomLook()
		end,
	})

	local detail = tab:AddPage("Detail")
	local surface = detail:Section({ Title = "Surface", Side = "Left" })
	bind(surface, "Slider", "Texture", { Title = "Texture", Suffix = "%", Step = 5 })
	bind(surface, "Slider", "Gloss", { Title = "Gloss", Suffix = "%", Step = 5, Max = 130 })
	bind(surface, "Slider", "Panels", { Title = "Panel opacity", Suffix = "%", Step = 5, Max = 150 })
	bind(surface, "Slider", "Corner", { Title = "Corner rounding", Suffix = "%", Step = 10, Max = 200 })
	local light = detail:Section({ Title = "Light", Side = "Right" })
	bind(light, "Slider", "Shadow", { Title = "Shadow", Suffix = "%", Step = 5, Max = 150 })
	bind(light, "Slider", "Glow", { Title = "Glow", Suffix = "%", Step = 5, Max = 130 })
	bind(
		light,
		"Toggle",
		"Reflections",
		{ Title = "Live reflections", Description = "Highlights move across the metal with the window." }
	)
	bind(light, "Toggle", "RowLight", { Title = "Highlight rows" })
	bind(light, "Slider", "Spacing", { Title = "Row spacing", Max = 12, Suffix = " px" })

	local frame = tab:AddPage("Window")
	local view = frame:Section({ Title = "Window", Side = "Left" })
	bind(view, "Slider", "Scale", { Title = "Scale", Min = 60, Max = 150, Step = 5, Suffix = "%" })
	bind(view, "Slider", "Dim", { Title = "Dim the game", Max = 80, Step = 5, Suffix = "%" })
	bind(view, "Toggle", "Lock", { Title = "Lock position" })
	bind(view, "Toggle", "Remember", { Title = "Remember place and size" })
	bind(
		view,
		"Toggle",
		"FreeMouse",
		{
			Title = "Free the mouse",
			Description = "Unlocks the cursor in first person while open.",
			Default = self._freeMouse,
		}
	)
	bind(view, "Toggle", "Tooltips", { Title = "Tooltips" })
	local onScreen = frame:Section({ Title = "On screen", Side = "Right" })
	bind(onScreen, "Toggle", "Plate", { Title = "Status plate", Description = "Frame rate, ping and time." })
	bind(
		onScreen,
		"Toggle",
		"Binds",
		{ Title = "Key list", Description = "Assigned keys and whether they are active." }
	)
	local hotkeys = frame:Section({ Title = "Keys", Side = "Right" })
	self._bound.ToggleKey = hotkeys:Keybind({
		Title = "Show / hide",
		Default = self.ToggleKey,
		ChangedCallback = function(key)
			Analog:Set("ToggleKey", key)
		end,
	})
	self._bound.PanicKey = hotkeys:Keybind({
		Title = "Unload everything",
		Default = settings.PanicKey,
		ChangedCallback = function(key)
			Analog:Set("PanicKey", key)
		end,
		Tooltip = "Removes every window at once.",
	})
	hotkeys:Label("Right-click a switch or button to give it a key.")

	local feel = tab:AddPage("Feel")
	local motion = feel:Section({ Title = "Motion", Side = "Left" })
	bind(motion, "Toggle", "Animations", { Title = "Animations" })
	local animated = self._bound.Animations
	bind(
		motion,
		"Slider",
		"Speed",
		{ Title = "Speed", Min = 50, Max = 200, Step = 10, Suffix = "%", DependsOn = animated }
	)
	bind(
		motion,
		"Slider",
		"Bounce",
		{
			Title = "Bounce",
			Max = 200,
			Step = 10,
			Suffix = "%",
			DependsOn = animated,
			Tooltip = "How far levers and needles overshoot.",
		}
	)
	bind(motion, "Choice", "Opening", { Title = "Opening", Values = { "Slide", "Zoom", "None" }, DependsOn = animated })
	bind(
		motion,
		"Choice",
		"PageChange",
		{ Title = "Page change", Values = { "Slide", "Lift", "Instant" }, DependsOn = animated }
	)
	bind(motion, "Toggle", "SmoothDrag", { Title = "Smooth dragging", DependsOn = animated })
	bind(motion, "Toggle", "Lift", { Title = "Lift while dragging", DependsOn = animated })
	local sound = feel:Section({ Title = "Sound", Side = "Right" })
	bind(sound, "Toggle", "Sounds", { Title = "Sounds" })
	bind(sound, "Slider", "Volume", { Title = "Volume", Step = 5, Suffix = "%", DependsOn = self._bound.Sounds })
	bind(
		sound,
		"Slider",
		"Pitch",
		{ Title = "Pitch", Min = 50, Max = 150, Step = 5, Suffix = "%", DependsOn = self._bound.Sounds }
	)
	local receipts = feel:Section({ Title = "Receipts", Side = "Right" })
	bind(receipts, "Choice", "Receipts", { Title = "Printer", Values = { "Left", "Right" } })
	bind(receipts, "Slider", "ReceiptTime", { Title = "Time on screen", Min = 50, Max = 300, Step = 10, Suffix = "%" })
	receipts:Button({
		Title = "Print a test",
		Callback = function()
			Analog:Notify({ Title = "Test", Content = "Receipts come out here.", Type = "Success" })
		end,
	})

	local store = tab:AddPage("Configs")
	local files = store:Section({ Title = "Configs", Side = "Left" })
	local box = files:Textbox({ Title = "Name", Default = "default", Placeholder = "config name" })
	local picker = files:Dropdown({
		Title = "Saved",
		Values = self:ListConfigs(),
		AllowNone = true,
		Callback = function(value)
			box:Set(value)
		end,
	})
	local starter
	local function refresh()
		local names = self:ListConfigs()
		picker:Refresh(names, true)
		table.insert(names, 1, "None")
		starter:Refresh(names, true)
	end
	files:Button({
		Title = "Save",
		Callback = function()
			local target = if box.Value == "" then "default" else box.Value
			local ok, err = self:SaveConfig(target)
			refresh()
			Analog:Notify({
				Title = if ok then "Config saved" else "Save failed",
				Content = if ok then target else tostring(err),
				Type = if ok then "Success" else "Error",
			})
		end,
	})
	files:Button({
		Title = "Load",
		Callback = function()
			local ok, err = self:LoadConfig(box.Value)
			Analog:Notify({
				Title = if ok then "Config loaded" else "Load failed",
				Content = if ok then box.Value else tostring(err),
				Type = if ok then "Success" else "Error",
			})
		end,
	})
	files:Button({
		Title = "Delete",
		Confirm = "The saved config will be gone.",
		Callback = function()
			self:DeleteConfig(box.Value)
			if self:_memory().AutoLoad == box.Value then
				self:_memory().AutoLoad = nil
			end
			refresh()
			Analog:_store()
		end,
	})
	local auto = store:Section({ Title = "Automatic", Side = "Right" })
	local startNames = self:ListConfigs()
	table.insert(startNames, 1, "None")
	starter = auto:Dropdown({
		Title = "Load on start",
		Values = startNames,
		Default = self:_memory().AutoLoad or "None",
		Callback = function(value)
			self:_memory().AutoLoad = if value == "None" then nil else value
			Analog:_store()
		end,
	})
	auto:Toggle({
		Title = "Auto save",
		Description = "Keeps every change and restores it next time.",
		Default = self._autoSave,
		Callback = function(value)
			self._autoSave = value
			self:_memory().AutoSave = value
			Analog:_store()
			self:_touched()
		end,
	})
	local session = store:Section({ Title = "Session", Side = "Right" })
	session:Button({
		Title = "Reset all controls",
		Confirm = "Every control of this script goes back to its default.",
		Callback = function()
			for _, control in self._flags do
				if control.Default ~= nil then
					control:Reset()
				end
			end
		end,
	})
	session:Button({
		Title = "Factory settings",
		Confirm = "Look, motion and sound go back to how they were delivered. Saved looks stay.",
		Callback = function()
			Analog:ResetSettings()
		end,
	})
	session:Button({
		Title = "Unload",
		Callback = function()
			self:Destroy()
		end,
	})
	return tab
end

function Window:_syncSettings()
	local shown = {
		Finish = settings.Finish or Analog.ThemeName,
		Wood = theme.Wood,
		Material = theme.Material,
		Metal = theme.Metal,
		Dial = settings.Dial or theme.LitDim,
		Lamp = theme.Lamp,
		Needle = theme.Needle,
		FreeMouse = self:_freesMouse(),
		ToggleKey = self.ToggleKey,
		PanicKey = settings.PanicKey or "None",
	}
	for key, control in self._bound do
		local value = shown[key]
		if value == nil then
			value = settings[key]
		end
		if value ~= control.Value then
			control:Set(value, true)
		end
		if FACTORY[key] ~= nil then
			control.Default = FACTORY[key]
		end
	end
end

local function mountGui(order)
	local gui = Instance.new("ScreenGui")
	gui.Name = HttpService:GenerateGUID(false)
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = order
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local parent = gethui and gethui()
	if not (parent and pcall(function()
		gui.Parent = parent
	end)) then
		if not pcall(function()
			gui.Parent = service("CoreGui")
		end) then
			gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
		end
	end
	return gui
end

function Analog:Window(options)
	options = options or {}
	if type(options) == "string" then
		options = { Title = options }
	end
	if options.Theme then
		self:SetTheme(options.Theme, true)
	end
	local title = options.Title or options.Name or "Analog"

	env.__AnalogWindows = env.__AnalogWindows or {}
	-- rerun = replace the old one
	if env.__AnalogWindows[title] then
		pcall(function()
			env.__AnalogWindows[title]:Destroy()
		end)
	end

	local size = options.Size or Vector2.new(680, 500)
	if typeof(size) == "UDim2" then
		size = Vector2.new(size.X.Offset, size.Y.Offset)
	end

	local window = setmetatable({
		Title = title,
		Visible = false,
		Collapsed = false,
		Destroyed = false,
		ToggleKey = settings.ToggleKey or toKey(options.ToggleKey or options.MinimizeKey) or Enum.KeyCode.RightShift,
		_pending = {},
		_pendingKeys = {},
		_index = {},
		_keys = {},
		_switches = {},
		_waiting = {},
		_bound = {},
		_center = 0,
		_opened = false,
		_freeMouse = options.FreeMouse ~= false,
		_connections = {},
		_made = 0,
		_tabs = {},
		_marks = {},
		_flags = {},
		_unload = {},
		_size = size,
		_baseScale = options.Scale or 1,
		_userScale = (options.Scale or 1) * settings.Scale / 100,
		_target = 1,
		_autoSave = options.AutoSave == true,
		_configFolder = FOLDER .. "/configs/" .. string.gsub(options.ConfigFolder or title, "[^%w%-_ ]", "_"),
	}, Window)
	env.__AnalogWindows[title] = window
	table.insert(self.Windows, window)

	local gui = mountGui(9000)
	window.Gui = gui
	window._defaultKey = toKey(options.ToggleKey or options.MinimizeKey) or Enum.KeyCode.RightShift
	local memory = settings.Windows[title] or {}
	if settings.Remember and memory.W then
		window._size = Vector2.new(memory.W, memory.H)
		size = window._size
	end
	if memory.AutoSave ~= nil then
		window._autoSave = memory.AutoSave
	end

	window._backdrop = new(
		"Frame",
		{ Name = "Backdrop", Size = scale(1, 1), BackgroundColor3 = BLACK, BackgroundTransparency = 1, ZIndex = 0 },
		gui
	)
	local root = new("TextButton", {
		Name = "Cabinet",
		Size = px(size.X, size.Y),
		Position = scale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 0,
		Visible = false,
	}, gui)
	window.Root = root
	window._scale = new("UIScale", {}, root)
	round(root, 9, true)
	paint(root, {
		BackgroundColor3 = function(t)
			local colors = WOODS[t.Wood] or WOODS.Walnut
			return if colors[2] then colors[1]:Lerp(colors[2], 0.5) else colors[1]
		end,
	})
	texture(root, function(t)
		local colors = WOODS[t.Wood]
		return if colors and colors[2] then "wood-" .. string.lower(t.Wood) .. ".png" else nil
	end, px(128, 512), nil, 9)
	local casts = {}
	for i, layer in { { 18, 38, 0.58 }, { 3, 6, 0.6 } } do
		local cast = shade(root, layer[1], layer[2], 1)
		if cast then
			paint(cast, {
				Transparency = function(t)
					return math.clamp(1 - layer[3] * t.Shadow, 0, 1)
				end,
			})
			casts[i] = cast
		end
	end
	stroke(root, rgb(24, 12, 6), 0.2)
	local varnish = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1 }, root)
	round(varnish, 9, true)
	shade(varnish, 1, 1, 0.62, rgb(255, 214, 170), true)
	shade(varnish, 0, 7, 0.45, BLACK, true)

	local plate = new("Frame", { Name = "Faceplate" }, root)
	paint(plate, {
		Size = function(t)
			return UDim2.new(1, -t.Cheek * 2, 1, -10)
		end,
		Position = function(t)
			return px(t.Cheek, 5)
		end,
	})
	round(plate, 3)
	paint(plate, { BackgroundColor3 = "Metal" })
	texture(plate, metalTexture, metalTile, "Metal", 3)
	local sheen = new("Frame", { Size = scale(1, 1), BackgroundColor3 = WHITE }, plate)
	round(sheen, 3)
	window._sheen = new("UIGradient", {
		Rotation = 14,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.9),
			NumberSequenceKeypoint.new(0.22, 0.6),
			NumberSequenceKeypoint.new(0.42, 0.95),
			NumberSequenceKeypoint.new(0.72, 0.78),
			NumberSequenceKeypoint.new(1, 0.97),
		}),
	}, sheen)
	paint(sheen, {
		BackgroundTransparency = function(t)
			return math.clamp(1 - (if t.Metal.R < 0.5 then 0.28 else 0.75) * t.Gloss, 0, 1)
		end,
	})
	local edge = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1 }, plate)
	round(edge, 3)
	raise(edge)
	shade(plate, 0, 7, 0.25)
	stroke(plate, BLACK, 0.45)

	local header = new(
		"Frame",
		{ Name = "Header", Size = UDim2.new(1, 0, 0, HEADER), BackgroundTransparency = 1, Active = true },
		plate
	)
	screw(plate, px(13, 13), 24)
	screw(plate, UDim2.new(1, -13, 0, 13), -38)
	screw(plate, UDim2.new(0, 13, 1, -13), 71)
	screw(plate, UDim2.new(1, -13, 1, -13), 8)
	local titleWidth = TextService:GetTextSize(title, 16, Enum.Font.Michroma, Vector2.new(1000, 40)).X
	engrave(
		header,
		title,
		{
			FontFace = MICHROMA,
			TextSize = 16,
			Position = px(28, 0),
			Size = UDim2.new(1, -186, 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
		}
	)
	local subtitle = options.Subtitle or options.SubTitle
	if subtitle then
		engrave(header, subtitle, {
			TextSize = 14,
			Position = px(28 + titleWidth + 12, 1),
			Size = UDim2.new(1, -(28 + titleWidth + 12 + 154), 1, 0),
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, "InkDim")
	end
	window._power = lamp(header, UDim2.new(1, -141, 0.5, 0), 9)
	window._power:Set(true)
	local function headerButton(offset, glyph, action)
		local _, label = pushButton(
			window,
			header,
			glyph,
			{ Size = px(30, 25), Position = UDim2.new(1, offset, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5) },
			action
		)
		return label
	end
	local fold = headerButton(-62, "–", function() end)
	fold.TextSize = 16
	window._foldLabel = fold
	window:_connect(fold.Parent.Activated, function()
		window:SetCollapsed(not window.Collapsed)
	end)
	local lens = headerButton(-96, "", function()
		window:_search(not window._finderOpen)
	end)
	local glassRing = new(
		"Frame",
		{
			Size = px(9, 9),
			Position = UDim2.new(0.5, -2, 0.5, -2),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
		},
		lens
	)
	round(glassRing, "full")
	paint(stroke(glassRing, BLACK, 0, 1.6), { Color = "CapInk" })
	local handle = new(
		"Frame",
		{ Size = px(6, 2), Position = UDim2.new(0.5, 5, 0.5, 5), AnchorPoint = Vector2.new(0.5, 0.5), Rotation = 45 },
		lens
	)
	paint(handle, { BackgroundColor3 = "CapInk" })
	headerButton(-28, "×", function()
		window:SetVisible(false)
		if not UserInputService.TouchEnabled and window.ToggleKey ~= "None" and not window._hinted then
			window._hinted = true
			Analog:Notify({ Title = "Hidden", Text = "Press " .. window.ToggleKey.Name .. " to bring it back." })
		end
	end).TextSize =
		18

	local bezel = new("Frame", {
		Name = "Tuner",
		Size = UDim2.new(1, -28, 0, TUNER),
		Position = px(14, HEADER),
		BackgroundColor3 = rgb(20, 20, 21),
	}, plate)
	round(bezel, 6)
	local bezelLip = shade(bezel, 1, 0, 0.35)
	if bezelLip then
		paint(bezelLip, { Color = "MetalHi" })
	end
	shade(bezel, 1, 2, 0.75, WHITE, true)
	local glass = new(
		"Frame",
		{ Size = UDim2.new(1, -8, 1, -8), Position = px(4, 4), BackgroundColor3 = WHITE, ClipsDescendants = true },
		bezel
	)
	round(glass, 3)
	paint(new("UIGradient", { Rotation = 90 }, glass), {
		Color = function(t)
			return sequence(t.Glass, t.GlassLit, t.Glass)
		end,
	})
	shade(glass, 4, 9, 0.2, BLACK, true)
	window._dial = new("ScrollingFrame", {
		Size = scale(1, 1),
		ScrollBarThickness = 0,
		ScrollingDirection = Enum.ScrollingDirection.X,
		CanvasSize = UDim2.new(),
		ZIndex = 2,
	}, glass)
	local rail = new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -8), ZIndex = 2 }, glass)
	paint(rail, { BackgroundColor3 = "LitDim" })
	window._needle =
		new("Frame", { Size = UDim2.new(0, 2, 1, -27), AnchorPoint = Vector2.new(0.5, 0), ZIndex = 4 }, window._dial)
	paint(window._needle, { BackgroundColor3 = "Needle" })
	local needleGlow = shade(window._needle, 0, 8, 0.2)
	if needleGlow then
		paint(needleGlow, { Color = "Needle" })
	end
	local gloss = new("Frame", { Size = scale(1, 0.46), BackgroundColor3 = WHITE, ZIndex = 5 }, glass)
	new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.78, 0.95) }, gloss)
	local flare = new("Frame", { Size = scale(1, 1), BackgroundColor3 = WHITE, ZIndex = 5 }, glass)
	window._gloss = new("UIGradient", {
		Rotation = 28,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.6, 1),
			NumberSequenceKeypoint.new(0.61, 0.9),
			NumberSequenceKeypoint.new(0.72, 0.93),
			NumberSequenceKeypoint.new(0.73, 1),
			NumberSequenceKeypoint.new(0.76, 1),
			NumberSequenceKeypoint.new(0.77, 0.94),
			NumberSequenceKeypoint.new(0.8, 0.95),
			NumberSequenceKeypoint.new(0.81, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, flare)

	local shutter = new("Frame", { Size = scale(1, 1), BackgroundColor3 = BLACK, ZIndex = 5 }, glass)
	window._warm = spring(0, 1.5, 1, function(value)
		shutter.BackgroundTransparency = 0.12 + 0.88 * math.clamp(value, 0, 1)
	end)
	window._glide = spring(0, 2.2, 0.78, function(x)
		window._needle.Position = px(x, 27)
	end, 0.05)

	window._body = new("Frame", {
		Name = "Body",
		Size = UDim2.new(1, 0, 1, -(HEADER + TUNER + 10 + 22)),
		Position = px(0, HEADER + TUNER + 10),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
	}, plate)
	local seam = new(
		"Frame",
		{ Size = UDim2.new(1, -28, 0, 1), Position = UDim2.new(0, 14, 1, -22), BackgroundTransparency = 0.5 },
		plate
	)
	paint(seam, { BackgroundColor3 = "MetalLo" })
	local seamLight = new(
		"Frame",
		{ Size = UDim2.new(1, -28, 0, 1), Position = UDim2.new(0, 14, 1, -21), BackgroundTransparency = 0.4 },
		plate
	)
	paint(seamLight, { BackgroundColor3 = "MetalHi" })
	window._foot = engrave(plate, options.Footer or "", {
		Size = UDim2.new(1, -90, 0, 20),
		Position = UDim2.new(0, 28, 1, -21),
		TextSize = 12,
	}, "InkDim")

	local grip = new(
		"TextButton",
		{ Size = px(30, 16), Position = UDim2.new(1, -26, 1, -20), AnchorPoint = Vector2.new(1, 0) },
		plate
	)
	window._grip = grip
	for i = 0, 5 do
		local rib = new("Frame", { Size = px(2, 10), Position = px(3 + i * 4, 4) }, grip)
		paint(rib, { BackgroundColor3 = "MetalLo" })
		local lip = shade(rib, 0, 0, 0.2, WHITE, false, 1)
		if lip then
			paint(lip, { Color = "MetalHi" })
		end
	end
	window._turn = carousel()
	window._lift = spring(0, 3.6, 1, function(value)
		if casts[1] then
			casts[1].Offset = px(0, 18 + 20 * value)
			casts[1].BlurRadius = UDim.new(0, 38 + 26 * value)
			casts[2].Offset = px(0, 3 + 7 * value)
			casts[2].BlurRadius = UDim.new(0, 6 + 14 * value)
		end
		if window._show then
			window:_place()
		end
	end)
	window._height = spring(window._size.Y, 3.4, 1, function(height)
		root.Size = px(window._size.X, height)
	end, 0.1)
	local function place()
		if window._show then
			window:_place()
		end
	end
	window._x = spring(if settings.Remember and memory.X then memory.X else 0, 13, 1, place, 0.05)
	window._y = spring(if settings.Remember and memory.Y then memory.Y else 0, 13, 1, place, 0.05)
	window._show = spring(0, 2.3, 1, function(value)
		if not window._show then
			return
		end
		window:_place()
		if value == 0 and not window.Visible then
			root.Visible = false
		end
	end)

	local sizeStart, xStart, yStart = size, 0, 0
	draggable(window, grip, function()
		sizeStart, xStart, yStart = window._size, window._x.Goal, window._y.Goal
	end, function(position, start)
		local factor = window._scale.Scale
		window:SetSize(sizeStart + (position - start) / factor)
		-- anchored in the middle, so shift it or the corner runs away
		local grown = (window._size - sizeStart) * factor / 2
		window._x:Snap(xStart + grown.X)
		window._y:Snap(yStart + grown.Y)
	end, function()
		window:_remember()
	end)

	draggable(window, header, function()
		xStart, yStart = window._x.Goal, window._y.Goal
	end, function(position, start)
		if settings.Lock then
			return
		end
		if settings.Lift then
			window._lift:To(1)
		end
		window:_moveTo(xStart + position.X - start.X, yStart + position.Y - start.Y)
	end, function()
		window._lift:To(0)
		window:_remember()
	end)

	local reopen = new("TextButton", {
		Size = px(48, 48),
		Position = UDim2.new(0, 20, 0.5, 0),
		AnchorPoint = Vector2.new(0, 0.5),
		BackgroundTransparency = 0,
		Visible = false,
	}, gui)
	round(reopen, "full")
	spun(reopen)
	stroke(reopen, BLACK, 0.3, 2)
	shade(reopen, 5, 12, 0.4)
	lamp(reopen, scale(0.5, 0.5), 14):Set(true)
	window._reopen = reopen
	window:_connect(reopen.Activated, function()
		window:SetVisible(true)
	end)

	window:_listenToInput()
	window:_connect(gui:GetPropertyChangedSignal("AbsoluteSize"), function()
		window:_fit()
	end)
	window:_fit()
	window:_moveTo(window._x.Goal, window._y.Goal, true)
	if options.Settings ~= false then
		window:SettingsTab()
	end
	window:_startPlates()
	window:_syncSettings()
	local start = memory.AutoLoad or (window._autoSave and "autosave")
	if start then
		window:LoadConfig(start)
	end
	task.defer(function()
		RunService.RenderStepped:Wait()
		if window.Destroyed then
			return
		end
		if not window._active and window._settingsTab then
			window._active = window._settingsTab
			window._active._page.Visible = true
			window._active._tune:Snap(1)
			window:_layout()
		end
		window:SetVisible(true)
	end)
	return window
end

Analog.CreateWindow = Analog.Window

local blend
local function restyle(instant)
	local from, goal = table.clone(theme), compose()
	local cheek = theme.Cheek
	if blend then
		blend:Snap(1)
		blend = nil
	end
	if instant or not settings.Animations or #Analog.Windows == 0 then
		theme = goal
		repaint()
	else
		blend = spring(0, 2.4, 1, function(alpha)
			local mixed = table.clone(goal)
			if alpha < 1 then
				for key, value in goal do
					local before = from[key]
					if typeof(value) == "Color3" and typeof(before) == "Color3" then
						mixed[key] = before:Lerp(value, alpha)
					elseif type(value) == "number" and type(before) == "number" and key ~= "Cheek" then
						mixed[key] = mix(before, value, alpha)
					end
				end
			end
			theme = mixed
			repaint()
		end, 0.01)
		blend:To(1)
	end
	if goal.Cheek ~= cheek then
		for _, window in Analog.Windows do
			window:_layout()
		end
	end
end

-- people paste all kinds of stuff in here
local function sane(key, value)
	if value == nil then
		return false
	end
	if key == "Metal" or key == "Dial" or key == "Lamp" or key == "Needle" then
		return typeof(value) == "Color3"
	end
	local names = ({
		Finish = Analog.Themes,
		Wood = WOODS,
		Material = MATERIALS,
		Font = FONTS,
		Knobs = KNOBS,
		Switches = mechanisms,
	})[key]
	if names then
		return names[value] ~= nil
	end
	if key == "FreeMouse" then
		return type(value) == "boolean"
	end
	if FACTORY[key] == nil then
		return key == "Windows" and type(value) == "table"
	end
	if type(value) == "number" then
		return type(FACTORY[key]) == "number" and value == value and math.abs(value) <= 1000
	end
	return type(value) == type(FACTORY[key])
end

local storing, saved = false, {}
function Analog:_store()
	if storing or not canStore then
		return
	end
	storing = true
	task.delay(0.5, function()
		storing = false
		table.clear(saved)
		for key, value in settings do
			saved[key] = if key == "Looks" then value else pack(value)
		end
		local ok, err = pcall(function()
			if not isfolder(FOLDER) then
				makefolder(FOLDER)
			end
			writefile(FOLDER .. "/settings.json", HttpService:JSONEncode(saved))
		end)
		if not ok then
			warn("[Analog] could not save the settings: " .. tostring(err))
		end
	end)
end

if canStore and isfile(FOLDER .. "/settings.json") then
	local ok, data = pcall(function()
		return HttpService:JSONDecode(readfile(FOLDER .. "/settings.json"))
	end)
	if ok and type(data) == "table" then
		for key, value in data do
			value = unpackValue(value)
			if key == "ToggleKey" or key == "PanicKey" then
				settings[key] = if value == "None" then value else toKey(value)
			elseif sane(key, value) then
				settings[key] = value
			end
		end
		theme = compose()
	end
end

local LOOK = { Wood = true, Material = true, Metal = true, Dial = true, Lamp = true, Needle = true }
local STYLE = {
	Finish = true,
	Font = true,
	Texture = true,
	Shadow = true,
	Screws = true,
	Cabinet = true,
	Spacing = true,
	Corner = true,
	Gloss = true,
	Glow = true,
	Panels = true,
	Knobs = true,
}
local queued, scaleRequest = false, 0

function Analog:Set(key, value)
	settings[key] = value
	if key == "Finish" then
		for part in LOOK do
			settings[part] = nil
		end
	end
	if LOOK[key] or STYLE[key] then
		if not queued then
			queued = true
			local instant = key ~= "Finish"
			task.defer(function()
				queued = false
				restyle(instant)
				if key == "Finish" then
					local shown = theme
					theme = compose()
					for _, window in self.Windows do
						window:_syncSettings()
					end
					theme = shown
				end
			end)
		end
	elseif key == "Scale" then
		-- wait a bit, otherwise the slider runs from the mouse
		scaleRequest += 1
		local request = scaleRequest
		task.delay(0.3, function()
			if request ~= scaleRequest then
				return
			end
			for _, window in self.Windows do
				window:SetScale(window._baseScale * settings.Scale / 100)
			end
		end)
	end
	for _, window in self.Windows do
		local control = window._bound[key]
		if control and value ~= nil and control.Value ~= value then
			control:Set(value, true)
		end
		if key == "Dim" then
			window:_place()
		elseif key == "FreeMouse" then
			window.Root.Modal = window.Visible and window:_freesMouse()
		elseif key == "ToggleKey" then
			window.ToggleKey = value or window._defaultKey
		elseif key == "Switches" then
			for _, build in window._switches do
				build()
			end
		elseif key == "Plate" then
			window._statusPlate.Show(value)
		elseif key == "Binds" then
			window._bindsPlate.Show(value)
		elseif key == "Reflections" and value then
			window:_place()
		end
	end
	self:_store()
end

function Analog:ResetSettings()
	local places, looks = settings.Windows, settings.Looks
	table.clear(settings)
	for key, value in FACTORY do
		settings[key] = value
	end
	settings.Windows, settings.Looks = places, looks
	restyle(true)
	for _, window in self.Windows do
		window.ToggleKey = window._defaultKey
		window.Root.Modal = window.Visible and window:_freesMouse()
		window:SetScale(window._baseScale)
		window:_moveTo(0, 0)
		for _, build in window._switches do
			build()
		end
		window._statusPlate.Show(settings.Plate)
		window._bindsPlate.Show(settings.Binds)
		window:_syncSettings()
	end
	self:_store()
end

local LOOK_KEYS = {
	"Finish",
	"Wood",
	"Material",
	"Metal",
	"Dial",
	"Lamp",
	"Needle",
	"Font",
	"Texture",
	"Shadow",
	"Screws",
	"Cabinet",
	"Spacing",
	"Corner",
	"Gloss",
	"Glow",
	"Panels",
	"Knobs",
	"Switches",
}

local function currentLook()
	local look = {}
	for _, key in LOOK_KEYS do
		if settings[key] ~= nil then
			look[key] = pack(settings[key])
		end
	end
	look.Finish = look.Finish or Analog.ThemeName
	return look
end

local function wearLook(look)
	for _, key in LOOK_KEYS do
		local ok, value = pcall(unpackValue, look[key])
		settings[key] = if ok and sane(key, value) then value else FACTORY[key]
	end
	restyle()
	local shown = theme
	theme = compose()
	for _, window in Analog.Windows do
		window:_syncSettings()
		for _, build in window._switches do
			build()
		end
	end
	theme = shown
	Analog:_store()
end

local function looksChanged()
	local names = {}
	for name in settings.Looks do
		table.insert(names, name)
	end
	table.sort(names)
	for _, window in Analog.Windows do
		if window._looksPicker then
			window._looksPicker:Refresh(names, true)
		end
	end
	Analog:_store()
end

function Analog:SaveLook(name)
	settings.Looks[name] = currentLook()
	looksChanged()
end

function Analog:DeleteLook(name)
	settings.Looks[name] = nil
	looksChanged()
end

function Analog:ApplyLook(name)
	local look = settings.Looks[name]
	if type(look) ~= "table" then
		return false
	end
	wearLook(look)
	return true
end

function Analog:ExportLook()
	return HttpService:JSONEncode(currentLook())
end

function Analog:ImportLook(code)
	local ok, look = pcall(HttpService.JSONDecode, HttpService, code)
	if not ok or type(look) ~= "table" or look.Finish == nil then
		return false
	end
	wearLook(look)
	return true
end

function Analog:RandomLook()
	local random = Random.new()
	local function pick(source)
		local names = {}
		for name in source do
			table.insert(names, name)
		end
		return names[random:NextInteger(1, #names)]
	end
	local look = currentLook()
	for _, key in { "Metal", "Dial", "Lamp", "Needle" } do
		look[key] = nil
	end
	look.Finish, look.Wood, look.Material, look.Knobs = pick(self.Themes), pick(WOODS), pick(MATERIALS), pick(KNOBS)
	if random:NextNumber() < 0.7 then
		look.Metal =
			pack(Color3.fromHSV(random:NextNumber(), random:NextNumber(0.05, 0.6), random:NextNumber(0.2, 0.85)))
	end
	if random:NextNumber() < 0.8 then
		look.Dial = pack(Color3.fromHSV(random:NextNumber(), random:NextNumber(0.5, 0.95), 1))
	end
	look.Lamp = pack(Color3.fromHSV(random:NextNumber(), 0.8, 1))
	wearLook(look)
end

function Analog:SetTheme(name, instant)
	local chosen = if type(name) == "table" then name else self.Themes[name]
	if not chosen then
		return false
	end
	if type(name) == "string" then
		self.ThemeName = name
	end
	scriptFinish = chosen
	restyle(instant)
	local shown = theme
	theme = compose()
	for _, window in self.Windows do
		window:_syncSettings()
	end
	theme = shown
	return true
end

local printer

local function getPrinter()
	if printer and printer.gui.Parent then
		return printer
	end
	local gui = mountGui(9001)
	local holder = new("Frame", {
		Size = px(276, 0),
		BackgroundTransparency = 1,
	}, gui)
	local case = new("Frame", { Size = px(276, 24), ZIndex = 3 }, holder)
	round(case, 5)
	paint(case, { BackgroundColor3 = "Metal" })
	texture(case, metalTexture, metalTile, "Metal", 5)
	local edge = new("Frame", { Size = scale(1, 1), BackgroundTransparency = 1 }, case)
	round(edge, 5)
	raise(edge)
	stroke(case, BLACK, 0.4)
	shade(case, 4, 10, 0.45)
	local slot =
		new("Frame", { Size = px(250, 6), Position = px(13, 12), BackgroundColor3 = rgb(12, 12, 12), ZIndex = 2 }, case)
	round(slot, "full")
	sink(slot)
	local strip = new(
		"Frame",
		{
			Size = px(238, 0),
			Position = px(19, 15),
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.Y,
			ZIndex = 4,
		},
		holder
	)
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, strip)
	printer = { gui = gui, holder = holder, strip = strip, count = 0, serial = 0 }
	printer.slide = spring(0, 2.8, 1, function(value)
		local left = settings.Receipts == "Left"
		holder.AnchorPoint = Vector2.new(if left then 0 else 1, 0)
		holder.Position = UDim2.new(if left then 0 else 1, if left then 20 else -20, 0, -60 + 80 * value)
	end)
	return printer
end

function Analog:Notify(options)
	if type(options) == "string" then
		options = { Title = options }
	end
	local machine = getPrinter()
	machine.count += 1
	machine.serial += 1
	if machine.slide.Value == 0 then
		machine.slide.Apply(0)
	end
	machine.slide:To(1)

	local title = options.Title or "Notice"
	local body = options.Text or options.Content or ""
	local bodyHeight = if body == ""
		then 0
		else TextService:GetTextSize(body, 13, Enum.Font.RobotoMono, Vector2.new(206, 1000)).Y + 6
	local height = 34 + bodyHeight + 12

	local receipt = new(
		"Frame",
		{ Size = px(238, 0), BackgroundTransparency = 1, ClipsDescendants = true, LayoutOrder = -machine.serial },
		machine.strip
	)
	local sheet = new(
		"Frame",
		{ Size = px(238, height), Position = scale(0, 1), AnchorPoint = Vector2.new(0, 1), BackgroundColor3 = WHITE },
		receipt
	)
	paint(new("UIGradient", {}, sheet), {
		Color = function(t)
			return sequence(
				t.Paper:Lerp(BLACK, 0.1),
				t.Paper:Lerp(WHITE, 0.45),
				t.Paper:Lerp(WHITE, 0.45),
				t.Paper:Lerp(BLACK, 0.12)
			)
		end,
	})
	local heading = text(sheet, string.upper(title), {
		FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold),
		TextSize = 14,
		Position = px(16, 10),
		Size = px(if options.Type then 138 else 206, 20),
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	paint(heading, { TextColor3 = "PaperInk" })
	if body ~= "" then
		local copy = text(sheet, body, {
			FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json"),
			TextSize = 13,
			Position = px(16, 32),
			Size = px(206, bodyHeight),
			TextWrapped = true,
			TextYAlignment = Enum.TextYAlignment.Top,
		})
		paint(copy, { TextColor3 = "PaperInk" })
	end
	for i = 0, 23 do
		local dash = new(
			"Frame",
			{ Size = px(5, 1), Position = UDim2.new(0, 2 + i * 10, 1, -1), BackgroundTransparency = 0.55 },
			sheet
		)
		paint(dash, { BackgroundColor3 = "PaperInk" })
	end

	local STAMPS = {
		Success = { "DONE", rgb(34, 122, 62) },
		Warning = { "CHECK", rgb(196, 116, 12) },
		Error = { "FAILED", rgb(188, 34, 30) },
	}
	local kind = STAMPS[options.Type]
	local function stamp()
		if not kind or not sheet.Parent then
			return
		end
		local pad = new(
			"Frame",
			{
				Size = px(66, 22),
				Position = UDim2.new(1, -42, 0, 21),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Rotation = -9,
				BackgroundTransparency = 1,
				ZIndex = 3,
			},
			sheet
		)
		round(pad, 3)
		local border = stroke(pad, kind[2], 1, 2)
		local word = text(
			pad,
			kind[1],
			{
				TextXAlignment = Enum.TextXAlignment.Center,
				FontFace = "Bold",
				TextSize = 13,
				TextColor3 = kind[2],
				TextTransparency = 1,
			}
		)
		local zoom = new("UIScale", {}, pad)
		play("press")
		spring(0, 4.5, 0.8, function(value)
			zoom.Scale = 1.7 - 0.7 * value
			border.Transparency = 1 - 0.8 * math.clamp(value, 0, 1)
			word.TextTransparency = 1 - 0.85 * math.clamp(value, 0, 1)
		end):To(1)
	end
	local closed = false
	local function close()
		if closed then
			return
		end
		closed = true
		tween(receipt, 0.3, { Size = px(238, 0) }, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, function()
			discard(receipt)
			machine.count -= 1
			if machine.count == 0 then
				machine.slide:To(0)
			end
		end)
	end
	task.spawn(function()
		if settings.Animations then
			task.wait(0.25)
			local fed, lines = 0, 0
			local speed = 190 * settings.Speed / 100
			while fed < height and not closed and receipt.Parent do
				fed = math.min(fed + RunService.RenderStepped:Wait() * speed, height)
				receipt.Size = px(238, fed)
				if fed // 14 > lines then
					lines = fed // 14
					play("tick")
				end
			end
		else
			receipt.Size = px(238, height)
		end
		stamp()
		task.wait((options.Duration or 5) * settings.ReceiptTime / 100)
		if receipt.Parent then
			close()
		end
	end)
	local tear = new("TextButton", { Size = scale(1, 1), ZIndex = 5 }, sheet)
	tear.Activated:Connect(close)
	return { Close = close }
end

function Analog:Unload()
	for _, window in table.clone(self.Windows) do
		window:Destroy()
	end
	if printer then
		discard(printer.gui)
		printer = nil
	end
	for name, voice in voices do
		if voice then
			voice:Destroy()
		end
		voices[name] = nil
	end
end

return Analog
