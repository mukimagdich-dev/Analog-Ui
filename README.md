# Analog

UI library for Roblox scripts that looks like an old hi-fi receiver.

It's one file. Textures and click sounds are generated the first time you run it, so there are no asset ids.

![preview](preview.gif)
## Getting started

```lua
local Analog = loadstring(game:HttpGet("https://raw.githubusercontent.com/mukimagdich-dev/Analog-Ui/main/Analog.luau"))()

local Window = Analog:CreateWindow({
	Title = "MY SCRIPT",
	Theme = "Silver",
	MinimizeKey = Enum.KeyCode.RightShift,
})

local Main = Window:AddTab({ Title = "Main" })
local Farm = Main:AddSection("Farm")

Farm:AddToggle("AutoFarm", {
	Title = "Auto farm",
	Callback = function(on) print(on) end,
})

Farm:AddSlider("Speed", { Title = "Speed", Min = 16, Max = 100, Default = 16 })
```

If you've used Fluent you already know most of this. The first argument is the id, and you get the control back through `Analog.Options`:

```lua
local Options = Analog.Options

Options.AutoFarm:SetValue(true)
Options.Speed:OnChanged(function(v) print(v) end)
print(Options.Speed.Value)
```

There's a bigger script in [Example.luau](Example.luau).

## Controls

These go on a section. You can also call them on a tab if you don't care about sections.

| | options |
|---|---|
| `AddToggle` | `Color`, `Keybind` |
| `AddButton` | `Confirm` (true, or the question to ask), `Keybind` |
| `AddSlider`, `AddKnob` | `Min`, `Max`, `Step` or `Rounding`, `Suffix` |
| `AddRange` | same as slider, value is `{ low, high }` |
| `AddCounter` | `Min`, `Max`, `Step` |
| `AddSelector`, `AddChoice` | `Values`. Selector is a rotary switch, Choice is a row of keys |
| `AddDropdown` | `Values`, `Multi`, `AllowNone`, `Special = "Players"` |
| `AddKeybind` | `Mode` (`Press`, `Toggle`, `Hold`), `ChangedCallback` |
| `AddInput` | `Placeholder`, `Numeric`, `ClearOnFocus`, `Lines` |
| `AddColorpicker` | |
| `AddMeter`, `AddGraph` | `Min`, `Max`, `Get` (a function that returns the number) |
| `AddProgress` | `:Set(0.5)` |
| `AddLog` | `:Print(text, color)`, `:Clear()` |
| `AddStatus` | `Value`, `Color`, `:Set(text, color)` |
| `AddParagraph`, `AddLabel`, `AddDivider` | |

Pretty much everything takes `Title`, `Description`, `Default` and `Callback`. On top of that:

- `Tooltip = "text"`
- `Locked = true`, or a string with the reason
- `DependsOn = "AutoFarm"` hides it until that toggle is on. `{ "Mode", "Fast" }` waits for a specific value

And on the control itself: `:SetValue`, `:OnChanged`, `:Reset`, `:SetVisible`, `:SetLocked`. Dropdowns also have `:Refresh(values)`.

Callbacks don't fire for the default value, only when something changes.

## Tabs with a lot of stuff

```lua
local Combat = Window:AddTab({ Title = "Combat" })
local Aim = Combat:AddPage("Aim")
local Misc = Combat:AddPage("Misc")

Aim:AddSection({ Title = "Advanced", Side = "Right", Collapsed = true })
```

Users can fold sections by clicking the title, search with the magnifier at the top, and right-click any control to reset it, copy the value or give it a key.

## Window

`CreateWindow` also takes `SubTitle`, `Footer`, `Size`, `Scale`, `ConfigFolder`, `AutoSave`, `FreeMouse` (unlocks the cursor in first person, on by default) and `Settings = false` if you don't want the settings tab.

```lua
Window:SelectTab("Main")
Window:Reveal("AutoFarm") -- jumps to it
Window:SaveConfig("legit")
Window:LoadConfig("legit")
Window:OnUnload(function() end)
Window:Destroy()

Window:Dialog({
	Title = "Rejoin?",
	Content = "You'll lose your spot.",
	Buttons = {
		{ Title = "Cancel" },
		{ Title = "Rejoin", Callback = function() end },
	},
})

Analog:Notify({ Title = "Done", Content = "Farmed 200 coins", Type = "Success", Duration = 5 })
```

`Type` can be `Success`, `Warning` or `Error`, or just leave it out.

## Themes and settings

Silver, Midnight, Studio, Champagne, Racing, Carbon.

Every window gets a settings tab where people can change the wood, metal, colors, knobs, switches, animations, sounds and so on. They can save their own looks and share them as a code. Whatever they pick is used in every script that runs Analog and wins over your `Theme`.

Settings are in `Analog/settings.json`. Configs are separate and only contain your script's controls and keybinds.

From code it's `Analog:Set("Finish", "Racing")`, and `Analog.Settings` has all the keys. To add a theme, put a table in `Analog.Themes` before you create the window. Colors you leave out are taken from Silver.

`Analog:Unload()` removes everything.
