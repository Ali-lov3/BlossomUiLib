local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Blossom = loadstring(game:HttpGet("https://raw.githubusercontent.com/Ali-lov3/BlossomUiLib/main/Blossom.txt"))()

local Window = Blossom.new({
	Title = "Blossom",
	Logo = "logo",
	TintLogo = false,
	Script = "example.lua",
	Build = "full showcase",
	Theme = "Blossom",
	Font = "Inter",
	Size = Vector2.new(620, 480),
	MinSize = Vector2.new(520, 380),
	Resizable = true,
	Favourites = true,
	Plugins = true,
})

Window:Category("Combat")

local Aimbot = Window:Tab({ Name = "Aimbot", Icon = "target" })

local Main = Aimbot:Section({ Name = "Main", Icon = "robot", Side = 1, Description = "Core aim settings" })

local Enabled = Main:Toggle({
	Name = "Enabled",
	Default = true,
	Color = Color3.fromRGB(240, 110, 170),
	ColorAlpha = 0,
	Tooltip = "Master switch for the aimbot.",
	Description = "Turns every aim feature on or off.",
	Callback = function(on)
		Window:Notify({ Text = "Aimbot " .. (on and "enabled" or "disabled"), Icon = "check" })
	end,
	ColorCallback = function(color, alpha) end,
	Settings = function(panel)
		panel:Segmented({ Name = "Mode", Options = { "Legit", "Semi", "Rage" }, Default = "Legit" })
		panel:Toggle({ Name = "Visible Check", Default = true })
		panel:Slider({ Name = "Smoothing", Min = 1, Max = 20, Default = 5, Decimals = 1 })
		panel:Colorpicker({ Name = "Target Color", Default = Color3.fromRGB(255, 80, 80) })
	end,
})

local Silent = Main:Toggle({
	Name = "Silent Aim",
	Default = false,
	Tooltip = "Redirects shots without moving your camera.",
})

Main:Slider({
	Name = "Hit Chance",
	Min = 0,
	Max = 100,
	Default = 100,
	Suffix = "%",
	LockedWhen = Silent,
	LockedValue = false,
	LockedReason = "Turn on Silent Aim first",
})

local Part = Main:Segmented({
	Name = "Hit Part",
	Options = { "Head", "Body", "Closest" },
	Default = "Head",
})

Main:Toggle({ Name = "Head Offset", DependsOn = Part, DependsValue = "Head" })
Main:Toggle({ Name = "Body Offset", DependsOn = Part, DependsValue = { "Body", "Closest" } })

Main:Divider()

local FovRow = Main:Row()
FovRow:Slider({ Name = "FOV", Min = 0, Max = 180, Default = 90, Suffix = "°" })
FovRow:Slider({ Name = "Delay", Min = 0, Max = 500, Default = 40, Suffix = "ms" })

Main:RangeSlider({
	Name = "Damage Range",
	Min = 0,
	Max = 100,
	Default = { 20, 80 },
	Suffix = "hp",
	Callback = function(range) end,
})

Main:Number({
	Name = "Prediction",
	Min = 0,
	Max = 1,
	Step = 0.005,
	Default = 0.135,
	Callback = function(value) end,
})

local Targeting = Aimbot:Section({ Name = "Targeting", Icon = "user", Side = 2 })

Targeting:Dropdown({
	Name = "Priority",
	Options = { "Closest", "Lowest Health", "Highest Threat" },
	Default = "Closest",
	Callback = function(choice) end,
})

Targeting:Dropdown({
	Name = "Hitboxes",
	Options = { "Head", "Torso", "Arms", "Legs" },
	Default = { "Head", "Torso" },
	Multi = true,
	MaxRows = 6,
	Callback = function(selected) end,
})

local TargetPlayer = Targeting:PlayerDropdown({
	Name = "Lock Target",
	ExcludeSelf = true,
	Callback = function(name) end,
})

Targeting:Chips({
	Name = "Checks",
	Options = { "Team", "Alive", "Wall", "Friend", "Forcefield" },
	Default = { "Team", "Alive" },
	Callback = function(selected) end,
})

Targeting:Chips({
	Name = "Target Type",
	Options = { "Players", "NPCs", "Both" },
	Default = "Players",
	Multi = false,
	Stretch = true,
	Callback = function(choice) end,
})

local UseFov = Targeting:Toggle({ Name = "Draw FOV", Default = false })
Targeting:Colorpicker({
	Name = "FOV Color",
	Default = Color3.fromRGB(255, 255, 255),
	Alpha = 0,
	DependsOn = UseFov,
	Description = "Supports Rainbow and Pulse animations.",
	Callback = function(color, alpha) end,
})
Targeting:Slider({ Name = "FOV Radius", Min = 10, Max = 500, Default = 120, DependsOn = "Aimbot/Targeting/Draw FOV" })

Targeting:Textbox({
	Placeholder = "Whitelist name",
	Default = "",
	Callback = function(text) end,
})

local Triggerbot = Aimbot:Section({
	Name = "Triggerbot",
	Icon = "bullet",
	Side = 2,
	Description = "Collapsible section",
	Collapsible = true,
	Collapsed = true,
})

local TriggerEnabled = Triggerbot:Toggle({ Name = "Enabled" })
Triggerbot:Slider({ Name = "Trigger Delay", Min = 0, Max = 300, Default = 30, Suffix = "ms", DependsOn = TriggerEnabled })
Triggerbot:Toggle({ Name = "Hold Fire", Default = false, DependsOn = TriggerEnabled })

Window:Category("Render")

local Visuals = Window:Tab({ Name = "Visuals", Icon = "smile" })

local Esp = Visuals:Section({ Name = "ESP", Icon = "globe", Side = 1 })

Esp:Toggle({ Name = "Boxes", Default = false, Color = Color3.fromRGB(95, 136, 202) })
Esp:Toggle({ Name = "Names", Default = true, Color = Color3.fromRGB(255, 255, 255) })
Esp:Toggle({ Name = "Health Bar", Default = true })

local Glow = Esp:Toggle({ Name = "Glow", Color = Color3.fromRGB(240, 110, 170) })
local GlowSettings = Glow:Settings({ Width = 230 })
GlowSettings:Slider({ Name = "Glow Size", Min = 0, Max = 20, Default = 8, Suffix = "px" })
GlowSettings:Dropdown({ Name = "Glow Style", Options = { "Soft", "Hard", "Outline" }, Default = "Soft" })
GlowSettings:Toggle({ Name = "Pulse", Default = false })

Esp:Slider({ Name = "Max Distance", Min = 0, Max = 2000, Default = 800, Suffix = "st" })

local Items = Visuals:Section({ Name = "ESP Items", Icon = "cube", Side = 1 })

Items:Chips({
	Name = "Main",
	Options = { "Bounding Box", "Name", "Distance", "Health Bar", "Ammo Bar", "Skeleton" },
	Default = { "Bounding Box", "Name", "Health Bar" },
})

Items:Chips({
	Name = "Weapon",
	Options = { "Text", "Icon", "Readiness Bar" },
	Default = "Icon",
	Multi = false,
})

local Chams = Visuals:Section({ Name = "Chams", Icon = "smile", Side = 2, Description = "Highlight settings" })

Chams:Toggle({
	Name = "Chams",
	Default = false,
	Settings = function(panel)
		panel:Segmented({ Name = "Material", Options = { "Flat", "Glass" }, Default = "Flat" })
		panel:Toggle({ Name = "Through Walls", Default = true })
		panel:Colorpicker({ Name = "Fill", Default = Color3.fromRGB(120, 160, 255) })
		panel:Colorpicker({ Name = "Outline", Default = Color3.fromRGB(255, 255, 255) })
	end,
})

local ChamRow = Chams:Row()
ChamRow:Colorpicker({ Name = "Visible", Default = Color3.fromRGB(80, 255, 140) })
ChamRow:Colorpicker({ Name = "Hidden", Default = Color3.fromRGB(255, 80, 80) })

Chams:Slider({ Name = "Fill Transparency", Min = 0, Max = 1, Default = 0.5, Decimals = 2 })

local World = Visuals:Section({ Name = "World", Icon = "layout", Side = 2 })

World:Toggle({ Name = "Fullbright", Default = false })
World:Slider({ Name = "Field Of View", Min = 40, Max = 120, Default = 70, Suffix = "°" })
World:Slider({ Name = "Time Of Day", Min = 0, Max = 24, Default = 14, Decimals = 1, Suffix = "h" })
World:Colorpicker({ Name = "Ambient", Default = Color3.fromRGB(120, 120, 140) })

local PlayersTab = Window:Tab({ Name = "Players", Icon = "user" })

local PlayerSection = PlayersTab:Section({ Name = "Player List", Icon = "user", Side = 1 })

local List = PlayerSection:PlayerList({
	Name = "Players",
	Height = 200,
	Actions = { "Whitelist", "Target", "Spectate" },
	Momentary = { "Spectate" },
	ExcludeLocal = true,
	Search = true,
	Placeholder = "Search players",
	TagColors = {
		Whitelist = Color3.fromRGB(90, 220, 120),
		Target = Color3.fromRGB(255, 90, 90),
	},
	OnSelect = function(player)
		if player then
			Window:Notify({ Text = "Selected " .. player.DisplayName, Icon = "user" })
		end
	end,
	Callback = function(player, action, state)
		if action == "Spectate" and player.Character then
			workspace.CurrentCamera.CameraSubject = player.Character:FindFirstChildOfClass("Humanoid")
		end
	end,
})

local PlayerTools = PlayersTab:Section({ Name = "Player Tools", Icon = "wrench", Side = 2 })

PlayerTools:Dropdown({
	Name = "Teleport To",
	Options = { "Spawn", "Base", "Shop" },
	Default = "Spawn",
})

PlayerTools:PlayerDropdown({
	Name = "Bring Player",
	ExcludeSelf = true,
	Multi = true,
	Empty = "Nobody here",
})

local ToolRow = PlayerTools:Row()
ToolRow:Button({
	Name = "Reset Tags",
	Callback = function()
		for _, player in List:GetTagged("Whitelist") do
			List:SetTag(player, "Whitelist", false)
		end
		for _, player in List:GetTagged("Target") do
			List:SetTag(player, "Target", false)
		end
		Window:Notify("Tags cleared.")
	end,
})
ToolRow:Button({
	Name = "Refresh",
	Callback = function()
		List:Refresh()
	end,
})

PlayerTools:Button({
	Name = "Print Whitelisted",
	Callback = function()
		for _, player in List:GetTagged("Whitelist") do
			print(player.Name)
		end
	end,
})

Window:Category("Utility")

local Misc = Window:Tab({ Name = "Misc", Icon = "wrench" })

local Movement = Misc:Section({ Name = "Movement", Icon = "gear", Side = 1 })

local SpeedToggle = Movement:Toggle({
	Name = "Speed",
	Default = false,
	Tooltip = "Changes your walk speed.",
})
local SpeedValue = Movement:Slider({
	Name = "Walk Speed",
	Min = 16,
	Max = 200,
	Default = 50,
	DependsOn = SpeedToggle,
})

local JumpToggle = Movement:Toggle({ Name = "Jump Power", Default = false })
Movement:Slider({ Name = "Jump Value", Min = 50, Max = 300, Default = 100, DependsOn = JumpToggle })

Movement:Toggle({ Name = "Infinite Jump", Default = false })
Movement:Toggle({ Name = "Noclip", Default = false })

Movement:Toggle({
	Name = "Wallbang",
	Locked = true,
	LockedReason = "Not available in this game",
})

RunService.Heartbeat:Connect(function()
	local character = Players.LocalPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid and SpeedToggle.Value then
		humanoid.WalkSpeed = SpeedValue.Value
	end
end)

local Info = Misc:Section({ Name = "Info", Icon = "file", Side = 1 })

local Status = Info:Label({ Name = "Status: idle", Description = "Updates when you press the buttons." })
Info:Label({ Name = "Label with swatch", Color = Color3.fromRGB(180, 140, 255) })
Info:Paragraph({
	Title = "Note",
	Text = "Silent aim only works in games that use raycasts. Rejoin after changing it.",
})
Info:Paragraph({
	Title = "Warning",
	Text = "Use this on an alt account only.",
	Color = Color3.fromRGB(230, 120, 110),
})
Info:Paragraph("Just text works too.")

Info:Divider("Headings")
Info:Divider({ Text = "Only With Speed", DependsOn = SpeedToggle })
Info:Label({ Name = "Speed is on", DependsOn = function()
	return SpeedToggle.Value
end })

local Actions = Misc:Section({ Name = "Actions", Icon = "bomb", Side = 2 })

local Buttons = Actions:Row()
Buttons:Button({
	Name = "Notify",
	Callback = function()
		Status:Set("Status: notified")
		Window:Notify({ Text = "Hello from Blossom.", Duration = 4, Icon = "check" })
	end,
})
Buttons:Button({
	Name = "Search",
	Callback = function()
		Window:OpenSearch()
	end,
})

Actions:Button({
	Name = "Reset Settings",
	Confirm = true,
	Callback = function()
		Window:Notify("Settings reset.")
	end,
})

Actions:Button({
	Name = "Delete Everything",
	Confirm = "Click again to delete",
	ConfirmTime = 5,
	Callback = function()
		Window:Notify("Deleted.")
	end,
})

Actions:Button({
	Name = "Yes / No Dialog",
	Callback = function()
		Window:Dialog({
			Title = "Delete config",
			Text = "This removes the selected config for good.",
			Confirm = "Delete",
			Cancel = "Keep",
			Delay = 3,
			Callback = function(accepted)
				Window:Notify(accepted and "Deleted." or "Kept.")
			end,
		})
	end,
})

Actions:Button({
	Name = "Custom Dialog",
	Callback = function()
		Window:Dialog({
			Title = "Teleport",
			Text = "Where to?",
			Width = 340,
			Buttons = {
				{ Text = "Spawn", Callback = function() Window:Notify("Spawn") end },
				{ Text = "Base", Callback = function() Window:Notify("Base") end },
				{ Text = "Shop", Primary = true, Delay = 2, Callback = function() Window:Notify("Shop") end },
				{ Text = "Close", Cancel = true },
			},
		})
	end,
})

local Lists = Misc:Section({ Name = "Lists", Icon = "layout", Side = 2 })

local Files = Lists:Listbox({
	Height = 110,
	Options = { "first", "second", "third" },
	Empty = "Nothing here yet",
	Callback = function(choice)
		Status:Set("Status: " .. tostring(choice))
	end,
})

Lists:Button({
	Name = "Add Entry",
	Callback = function()
		local options = { "first", "second", "third", "fourth", "fifth" }
		Files:SetOptions(options)
	end,
})

local Interface = Window:Tab({ Name = "Interface", Icon = "layout" })

local Look = Interface:Section({ Name = "Look", Icon = "smile", Side = 1 })

Look:Dropdown({
	Name = "Theme",
	Options = Blossom.ThemeOrder,
	Default = "Blossom",
	NoSave = true,
	Callback = function(choice)
		Window:ApplyTheme(choice)
	end,
})

Look:Dropdown({
	Name = "Casing",
	Options = { "Normal", "Lower Case", "Upper Case", "Bold Case" },
	Default = "Normal",
	NoSave = true,
	Callback = function(choice)
		Window:SetCasing(choice)
	end,
})

Look:Dropdown({
	Name = "Font",
	Options = { "Inter", "Builder Sans", "Roboto", "Montserrat", "Source Sans Pro", "Ubuntu", "Nunito", "Arimo" },
	Default = "Inter",
	NoSave = true,
	Callback = function(choice)
		Window:SetFont(choice)
	end,
})

Look:Segmented({
	Name = "Text Weight",
	Options = { "Regular", "Medium", "SemiBold", "Bold" },
	Default = "SemiBold",
	NoSave = true,
	Callback = function(choice)
		Window:SetTextWeight(choice)
	end,
})

Look:Toggle({
	Name = "Shadows",
	Default = true,
	NoSave = true,
	Callback = function(on)
		Window:SetShadows(on)
	end,
})

Look:Colorpicker({
	Name = "Accent",
	Default = Color3.fromRGB(240, 110, 170),
	NoSave = true,
	Callback = function(color)
		Window:SetThemeColor("Accent", color)
	end,
})

local WindowSection = Interface:Section({ Name = "Window", Icon = "gear", Side = 2 })

local SizeRow = WindowSection:Row()
SizeRow:Button({
	Name = "Small",
	Callback = function()
		Window:SetSize(520, 400)
	end,
})
SizeRow:Button({
	Name = "Large",
	Callback = function()
		Window:SetSize(760, 540)
	end,
})

WindowSection:Button({
	Name = "Hide Menu",
	Callback = function()
		Window:SetVisible(false)
		task.delay(2, function()
			Window:SetVisible(true)
		end)
	end,
})

WindowSection:Button({
	Name = "Go To Aimbot",
	Callback = function()
		Window:SelectTab(Aimbot)
	end,
})

WindowSection:Button({
	Name = "Print Flags",
	Callback = function()
		for flag, element in Window.Flags do
			print(flag, element.Value)
		end
	end,
})

local Listeners = Interface:Section({ Name = "Listeners", Icon = "key", Side = 2 })

local Mirror = Listeners:Toggle({ Name = "Mirror Target", Default = false })
local MirrorLabel = Listeners:Label({ Name = "Mirror: off" })

Mirror:OnChanged(function(value)
	MirrorLabel:Set("Mirror: " .. (value and "on" or "off"))
end, true)

Window:OnFlag("Aimbot/Main/Enabled", function(value)
	print("Aimbot enabled:", value)
end, true)

Window:OnFlag("Aimbot/Targeting/FOV Color", function(color, alpha)
	print("FOV color:", color, alpha)
end)

local SettingsTab = Window:Tab({ Name = "Settings", Icon = "gear" })
Window:BuildSettings(SettingsTab)

Window:SelectTab(Aimbot)
Window:Notify({ Text = "Blossom example loaded.", Duration = 4, Icon = "check" })
