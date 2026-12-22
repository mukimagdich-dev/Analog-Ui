local Analog = loadstring(game:HttpGet("https://raw.githubusercontent.com/mukimagdich-dev/Analog-Ui/main/Analog.luau"))()
local Options = Analog.Options

local Window = Analog:CreateWindow({
	Title = "ANALOG",
	SubTitle = "example",
	Footer = "RightShift to hide, right-click a control for more",
	Theme = "Silver", -- or Midnight, Studio, Champagne, Racing, Carbon
	Size = UDim2.fromOffset(700, 520),
	MinimizeKey = Enum.KeyCode.RightShift,
})

local Tabs = {
	Main = Window:AddTab({ Title = "Main" }),
	Inputs = Window:AddTab({ Title = "Inputs" }),
	Monitor = Window:AddTab({ Title = "Monitor" }),
}

local Switches = Tabs.Main:AddSection("Switches")
Switches:AddToggle("Power", { Title = "Main power", Default = true, Tooltip = "Right-click to give it a key." })
Switches:AddToggle("Loudness", { Title = "Loudness", Description = "Lifts bass and treble at low volume.", Keybind = "L" })
Switches:AddSlider("Speed", { Title = "Walk speed", Min = 16, Max = 100, Default = 42, DependsOn = "Power" })
Switches:AddRange("Distance", { Title = "Distance", Min = 0, Max = 500, Step = 5, Default = { 60, 320 } })
Switches:AddButton("Receipt", { Title = "Print a receipt", Callback = function()
	Analog:Notify({ Title = "Hello", Content = "This came straight out of the printer.", Type = "Success", Duration = 5 })
end })
Switches:AddButton({ Title = "Dangerous button", Confirm = "This one asks before it does anything.", Callback = function()
	Analog:Notify({ Title = "Done", Content = "You said yes.", Type = "Warning" })
end })

local Tone = Tabs.Main:AddSection("Tone")
Tone:AddKnob("Bass", { Title = "Bass", Min = -10, Max = 10, Default = 4 })
Tone:AddKnob("Treble", { Title = "Treble", Min = -10, Max = 10, Default = -2 })
Tone:AddKnob("Volume", { Title = "Volume", Min = 0, Max = 1, Rounding = 2, Default = 0.65 })
Tone:AddSelector("Input", { Title = "Input", Values = { "Phono", "Tuner", "Aux", "Tape" }, Default = "Tuner" })
Tone:AddChoice("Mode", { Title = "Mode", Values = { "Mono", "Stereo", "Quad" }, Default = "Stereo" })

local Fields = Tabs.Inputs:AddPage("Fields")
local Select = Fields:AddSection("Select")
Select:AddDropdown("Source", { Title = "Source", Values = { "Phono", "Tuner", "Tape", "Aux" }, Default = "Tuner" })
Select:AddDropdown("Speakers", { Title = "Speakers", Values = { "Front", "Rear", "Center" }, Multi = true, Default = { "Front" } })
Select:AddDropdown("Target", { Title = "Player", Special = "Players", AllowNone = true })
Select:AddCounter("Amount", { Title = "Amount", Min = 0, Max = 999, Default = 74 })
local Entry = Fields:AddSection("Entry")
Entry:AddInput("Station", { Title = "Station", Placeholder = "name" })
Entry:AddInput("Notes", { Title = "Notes", Placeholder = "several lines", Lines = 3 })
Entry:AddKeybind("Mute", { Title = "Mute", Mode = "Toggle", Default = "M" })
Entry:AddColorpicker("Lamp", { Title = "Lamp", Default = Color3.fromRGB(255, 120, 40) })

local More = Tabs.Inputs:AddPage("More")
local States = More:AddSection("States")
States:AddToggle("Locked", { Title = "Locked", Locked = "Needs a level 10 account" })
States:AddToggle("Advanced", { Title = "Show advanced" })
States:AddSlider("Gain", { Title = "Gain", Min = 0, Max = 10, Rounding = 1, Default = 2.5, DependsOn = "Advanced" })
More:AddSection({ Title = "Folded", Collapsed = true }):AddLabel("Sections fold away with a click on their title.")

local frames = 60
local counter = game:GetService("RunService").RenderStepped:Connect(function(delta) frames += (1 / delta - frames) * 0.05 end)
Window:OnUnload(function() counter:Disconnect() end)

local Live = Tabs.Monitor:AddSection("Live")
Live:AddMeter({ Title = "FPS", Min = 0, Max = 240, Get = function() return frames end })
Live:AddGraph({ Title = "WAVE", Min = -1, Max = 1, Get = function() return math.sin(os.clock() * 2.4) * (0.6 + 0.35 * math.sin(os.clock() * 0.7)) end })
local Work = Tabs.Monitor:AddSection("Work")
local State = Work:AddStatus({ Title = "State", Value = "Running", Color = Color3.fromRGB(80, 220, 96) })
local Progress = Work:AddProgress({ Title = "Progress", Default = 0.62 })
local Log = Work:AddLog({ Title = "Log" })
Log:Print("Receiver switched on")

Options.Speed:OnChanged(function(value) Log:Print("Walk speed " .. value) end)
Options.Input:OnChanged(function(value)
	Log:Print("Input " .. value)
	State:Set(value)
end)
Options.Amount:OnChanged(function(value) Progress:Set(value / 999) end)

return Analog, Window
