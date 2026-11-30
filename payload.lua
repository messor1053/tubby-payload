local function OBF(t) local s={} for i=1,#t do s[i]=string.char(t[i]) end return table.concat(s) end
if getgenv().ArsenalHub and getgenv().ArsenalHub.Unload then
    pcall(getgenv().ArsenalHub.Unload)
end
getgenv().ArsenalHub = {}
local Players       = game:GetService(OBF({80,108,97,121,101,114,115}))
local RunService    = game:GetService(OBF({82,117,110,83,101,114,118,105,99,101}))
local UserInputService = game:GetService(OBF({85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101}))
local Workspace     = game:GetService(OBF({87,111,114,107,115,112,97,99,101}))
local Lighting      = game:GetService(OBF({76,105,103,104,116,105,110,103}))
local LP   = Players.LocalPlayer
local Cam  = Workspace.CurrentCamera
local clickSound = Instance.new(OBF({83,111,117,110,100}))
clickSound.SoundId = OBF({114,98,120,97,115,115,101,116,58,47,47,115,111,117,110,100,115,47,101,108,101,99,116,114,111,110,105,99,112,105,110,103,115,104,111,114,116,46,119,97,118})
clickSound.Volume = 0.5
clickSound.Parent = game:GetService(OBF({83,111,117,110,100,83,101,114,118,105,99,101}))
local playClick
local heldKeys = {}
local mb2Down = false
local mb1Down = false
local inputConns = {}
table.insert(inputConns, UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        mb2Down = true
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
        mb1Down = true
    elseif input.UserInputType == Enum.UserInputType.Keyboard then
        heldKeys[input.KeyCode] = true
    end
end))
table.insert(inputConns, UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        mb2Down = false
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
        mb1Down = false
    elseif input.UserInputType == Enum.UserInputType.Keyboard then
        heldKeys[input.KeyCode] = nil
    end
end))
local manualEnabledOverride = false
local Library
local aimBindLabelObj
local aimBindKind = OBF({77,111,117,115,101,50})
local awaitingAimBind = false
local function aimBindName()
    if aimBindKind == OBF({77,111,117,115,101,49}) then return OBF({76,101,102,116,32,77,111,117,115,101,32,66,117,116,116,111,110}) end
    if aimBindKind == OBF({77,111,117,115,101,50}) then return OBF({82,105,103,104,116,32,77,111,117,115,101,32,66,117,116,116,111,110}) end
    return aimBindKind.Name
end
local function isAimKeyHeld()
    if aimBindKind == OBF({77,111,117,115,101,49}) then return mb1Down end
    if aimBindKind == OBF({77,111,117,115,101,50}) then return mb2Down end
    return heldKeys[aimBindKind] == true
end
local function startAimBind()
    pcall(function() Library:Notify(OBF({80,114,101,115,115,32,97,110,121,32,107,101,121,32,111,114,32,109,111,117,115,101,32,98,117,116,116,111,110,32,116,111,32,115,101,116,32,116,104,101,32,65,105,109,32,98,105,110,100,46,46,46}), 4) end)
    task.delay(0.3, function()
        awaitingAimBind = true
    end)
end
table.insert(inputConns, UserInputService.InputBegan:Connect(function(input, gpe)
    if awaitingAimBind then
        if input.UserInputType == Enum.UserInputType.MouseButton1 then aimBindKind = OBF({77,111,117,115,101,49})
        elseif input.UserInputType == Enum.UserInputType.MouseButton2 then aimBindKind = OBF({77,111,117,115,101,50})
        elseif input.UserInputType == Enum.UserInputType.Keyboard then aimBindKind = input.KeyCode
        else return end
        awaitingAimBind = false
        pcall(function() Library:Notify(OBF({65,105,109,32,98,105,110,100,32,115,101,116,32,116,111,58,32}) .. aimBindName(), 3) end)
        pcall(function() if aimBindLabelObj then aimBindLabelObj:SetText(OBF({65,105,109,32,98,105,110,100,58,32}) .. aimBindName()) end end)
        return
    end
    if gpe then return end
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.P then
        manualEnabledOverride = not manualEnabledOverride
    elseif input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == Enum.KeyCode.RightBracket then
        startAimBind()
    end
end))
local function showFatal(msg)
    warn(OBF({91,84,117,98,98,121,46,119,114,108,100,93,32,70,65,84,65,76,58,32}) .. tostring(msg))
    local gui = Instance.new(OBF({83,99,114,101,101,110,71,117,105}))
    gui.Name = OBF({65,114,115,101,110,97,108,72,117,98,70,97,116,97,108})
    gui.ResetOnSpawn = false
    gui.Parent = LP:FindFirstChildOfClass(OBF({80,108,97,121,101,114,71,117,105})) or game:GetService(OBF({67,111,114,101,71,117,105}))
    local label = Instance.new(OBF({84,101,120,116,76,97,98,101,108}))
    label.Size = UDim2.new(0, 600, 0, 80)
    label.Position = UDim2.new(0.5, -300, 0, 10)
    label.BackgroundColor3 = Color3.new(0, 0, 0)
    label.BackgroundTransparency = 0.2
    label.TextColor3 = Color3.fromRGB(255, 80, 80)
    label.TextWrapped = true
    label.Font = Enum.Font.Code
    label.TextSize = 16
    label.Text = "Tubby.wrld failed to load:\n" .. tostring(msg)
    label.Parent = gui
    getgenv().ArsenalHub.FatalGui = gui
end
local okLib
okLib, Library = pcall(function()
    return loadstring(game:HttpGet(OBF({104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,78,97,116,115,117,68,101,118,115,47,76,105,110,111,114,105,97,45,82,101,119,114,105,116,101,45,77,111,100,100,101,100,45,47,109,97,105,110,47,76,105,98,46,108,117,97})))()
end)
if not okLib or not Library then showFatal(OBF({76,105,110,111,114,105,97,32,77,111,100,100,101,100,32,76,105,98,46,108,117,97,58,32}) .. tostring(Library)) return end
local addonRepo = OBF({104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,119,97,108,108,121,45,114,98,108,120,47,76,105,110,111,114,105,97,76,105,98,47,109,97,105,110,47})
local okTheme, ThemeManager = pcall(function()
    return loadstring(game:HttpGet(addonRepo .. OBF({97,100,100,111,110,115,47,84,104,101,109,101,77,97,110,97,103,101,114,46,108,117,97})))()
end)
local okWin, Window = pcall(function()
    return Library:CreateWindow({
        Title = OBF({84,117,98,98,121,46,119,114,108,100}),
        Center = true, AutoShow = true, TabPadding = 8, MenuFadeTime = 0.2,
    })
end)
if not okWin then showFatal(OBF({67,114,101,97,116,101,87,105,110,100,111,119,58,32}) .. tostring(Window)) return end
local okTabs, TabAimbot, TabVisual, TabEffects, TabMisc, TabUI = pcall(function()
    return Window:AddTab(OBF({65,105,109,98,111,116})), Window:AddTab(OBF({86,105,115,117,97,108,115})), Window:AddTab(OBF({69,102,102,101,99,116,115})), Window:AddTab(OBF({77,105,115,99})), Window:AddTab(OBF({85,73}))
end)
if not okTabs then showFatal(OBF({65,100,100,84,97,98,58,32}) .. tostring(TabAimbot)) return end
local buildErrors = {}
local function safe(label, fn)
    local ok, err = pcall(fn)
    if not ok then table.insert(buildErrors, label .. OBF({58,32}) .. tostring(err)) end
end
local toggleState = {}
local function TG(name, default)
    if toggleState[name] ~= nil then return toggleState[name] end
    local t = Toggles[name]
    if t and t.Value ~= nil then return t.Value end
    local o = Options[name]
    if o and o.Value ~= nil then return o.Value end
    return default
end
local optionState = {}
local function OPV(name, default)
    if optionState[name] ~= nil then return optionState[name] end
    local o = Options[name]
    if o and o.Value ~= nil then return o.Value end
    local t = Toggles[name]
    if t and t.Value ~= nil then return t.Value end
    return default
end
local COLOR_MAP = {
    Red = Color3.fromRGB(255, 60, 60), Orange = Color3.fromRGB(255, 140, 0),
    Yellow = Color3.fromRGB(255, 220, 0), Green = Color3.fromRGB(60, 220, 60),
    Blue = Color3.fromRGB(60, 160, 255), Purple = Color3.fromRGB(170, 60, 255),
    White = Color3.fromRGB(255, 255, 255), Black = Color3.fromRGB(10, 10, 10),
    Pink = Color3.fromRGB(255, 105, 180),
}
local COLOR_NAMES = { OBF({82,101,100}), OBF({79,114,97,110,103,101}), OBF({89,101,108,108,111,119}), OBF({71,114,101,101,110}), OBF({66,108,117,101}), OBF({80,117,114,112,108,101}), OBF({87,104,105,116,101}), OBF({66,108,97,99,107}), OBF({80,105,110,107}) }
local function OPVCOLOR(name, default)
    return COLOR_MAP[OPV(name, nil)] or default
end
function playClick()
    if not TG(OBF({67,108,105,99,107,83,111,117,110,100,69,110}), true) then return end
    pcall(function()
        clickSound.Volume = OPV(OBF({67,108,105,99,107,83,111,117,110,100,86,111,108}), 0.5)
        clickSound.TimePosition = 0
        clickSound:Play()
    end)
end
local AimMain = TabAimbot:AddLeftGroupbox(OBF({77,97,105,110}))
safe(OBF({65,105,109,69,110,97,98,108,101,100}), function() AimMain:AddToggle(OBF({65,105,109,69,110,97,98,108,101,100}), { Text = OBF({69,110,97,98,108,101,100}), Default = false }) end)
local okBindLabel, bindLabelResult = pcall(function()
    return AimMain:AddLabel(OBF({65,105,109,32,98,105,110,100,58,32}) .. aimBindName())
end)
if okBindLabel then aimBindLabelObj = bindLabelResult else table.insert(buildErrors, OBF({65,105,109,66,105,110,100,76,97,98,101,108,58,32}) .. tostring(bindLabelResult)) end
safe(OBF({65,105,109,66,105,110,100,66,116,110}), function() AimMain:AddButton(OBF({83,101,116,32,65,105,109,32,66,105,110,100}), function() playClick(); startAimBind() end) end)
safe(OBF({65,105,109,65,108,119,97,121,115,79,110}), function() AimMain:AddToggle(OBF({65,105,109,65,108,119,97,121,115,79,110}), { Text = OBF({65,108,119,97,121,115,32,111,110}), Default = false }) end)
safe(OBF({65,105,109,77,101,116,104,111,100}), function() AimMain:AddDropdown(OBF({65,105,109,77,101,116,104,111,100}), { Values = {OBF({67,97,109,101,114,97}),OBF({77,111,117,115,101})}, Default = OBF({67,97,109,101,114,97}), Text = OBF({65,105,109,32,109,101,116,104,111,100}) }) end)
safe(OBF({65,105,109,77,111,117,115,101,83,101,110,115}), function() AimMain:AddSlider(OBF({65,105,109,77,111,117,115,101,83,101,110,115}), { Text = OBF({77,111,117,115,101,32,109,101,116,104,111,100,32,115,101,110,115,105,116,105,118,105,116,121}), Default = 500, Min = 50, Max = 2000, Rounding = 0 }) end)
safe(OBF({65,105,109,83,109,111,111,116,104}), function() AimMain:AddSlider(OBF({65,105,109,83,109,111,111,116,104}), { Text = OBF({83,109,111,111,116,104,110,101,115,115}), Default = 0.5, Min = 0.01, Max = 1, Rounding = 2 }) end)
safe(OBF({65,105,109,80,114,101,100,105,99,116,105,111,110}), function() AimMain:AddToggle(OBF({65,105,109,80,114,101,100,105,99,116,105,111,110}), { Text = OBF({80,114,101,100,105,99,116,105,111,110}), Default = true }) end)
safe(OBF({65,105,109,80,114,101,100,65,109,116}), function() AimMain:AddSlider(OBF({65,105,109,80,114,101,100,65,109,116}), { Text = OBF({80,114,101,100,105,99,116,105,111,110,32,97,109,111,117,110,116}), Default = 0.165, Min = 0, Max = 0.5, Rounding = 3 }) end)
safe(OBF({65,105,109,83,110,97,112,78,101,97,114}), function() AimMain:AddToggle(OBF({65,105,109,83,110,97,112,78,101,97,114}), { Text = OBF({83,110,97,112,32,78,101,97,114,32,84,97,114,103,101,116}), Default = false }) end)
safe(OBF({65,105,109,76,111,99,107,84,97,114,103,101,116}), function() AimMain:AddToggle(OBF({65,105,109,76,111,99,107,84,97,114,103,101,116}), { Text = OBF({76,111,99,107,32,84,97,114,103,101,116}), Default = false }) end)
safe(OBF({65,105,109,65,117,116,111,83,104,111,111,116}), function() AimMain:AddToggle(OBF({65,105,109,65,117,116,111,83,104,111,111,116}), { Text = OBF({65,117,116,111,32,83,104,111,111,116}), Default = false }) end)
safe(OBF({65,117,116,111,83,104,111,111,116,68,101,108,97,121}), function() AimMain:AddSlider(OBF({65,117,116,111,83,104,111,111,116,68,101,108,97,121}), { Text = OBF({65,117,116,111,32,83,104,111,111,116,32,100,101,108,97,121}), Default = 120, Min = 20, Max = 1000, Rounding = 0, Suffix = OBF({109,115}) }) end)
safe(OBF({65,105,109,83,119,105,116,99,104,68,101,108,97,121}), function() AimMain:AddSlider(OBF({65,105,109,83,119,105,116,99,104,68,101,108,97,121}), { Text = OBF({84,97,114,103,101,116,32,83,119,105,116,99,104,32,68,101,108,97,121}), Default = 30, Min = 0, Max = 500, Rounding = 0, Suffix = OBF({109,115}) }) end)
safe(OBF({65,105,109,73,103,110,111,114,101,83,112,97,119,110,80,114,111,116,101,99,116,105,111,110}), function() AimMain:AddToggle(OBF({65,105,109,73,103,110,111,114,101,83,112,97,119,110,80,114,111,116,101,99,116,105,111,110}), { Text = OBF({73,103,110,111,114,101,32,83,112,97,119,110,32,80,114,111,116,101,99,116,105,111,110}), Default = false }) end)
local AimTargeting = TabAimbot:AddRightGroupbox(OBF({84,97,114,103,101,116,105,110,103}))
safe(OBF({65,105,109,86,105,115,105,98,108,101,79,110,108,121}), function() AimTargeting:AddToggle(OBF({65,105,109,86,105,115,105,98,108,101,79,110,108,121}), { Text = OBF({86,105,115,105,98,108,101,32,79,110,108,121}), Default = false }) end)
safe(OBF({65,105,109,65,116,84,101,97,109,109,97,116,101,115}), function() AimTargeting:AddToggle(OBF({65,105,109,65,116,84,101,97,109,109,97,116,101,115}), { Text = OBF({65,116,32,84,101,97,109,109,97,116,101,115}), Default = false }) end)
safe(OBF({65,105,109,80,114,105,111,114,105,116,121}), function() AimTargeting:AddDropdown(OBF({65,105,109,80,114,105,111,114,105,116,121}), { Values = {OBF({77,111,117,115,101}),OBF({67,108,111,115,101,115,116}),OBF({76,111,119,101,115,116,32,72,80})}, Default = OBF({77,111,117,115,101}), Text = OBF({80,114,105,111,114,105,116,121}) }) end)
safe(OBF({65,105,109,72,105,116,98,111,120}), function() AimTargeting:AddDropdown(OBF({65,105,109,72,105,116,98,111,120}), { Values = {OBF({72,101,97,100}),OBF({84,111,114,115,111}),OBF({72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116})}, Default = OBF({72,101,97,100}), Text = OBF({72,105,116,98,111,120}) }) end)
safe(OBF({65,105,109,77,97,120,68,105,115,116,97,110,99,101}), function() AimTargeting:AddSlider(OBF({65,105,109,77,97,120,68,105,115,116,97,110,99,101}), { Text = OBF({77,97,120,32,68,105,115,116,97,110,99,101}), Default = 10000, Min = 0, Max = 10000, Rounding = 0, Suffix = OBF({115,116,117,100,115}) }) end)
safe(OBF({65,105,109,70,79,86}), function() AimTargeting:AddSlider(OBF({65,105,109,70,79,86}), { Text = OBF({70,79,86}), Default = 90, Min = 10, Max = 400, Rounding = 0, Suffix = OBF({112,120}) }) end)
safe(OBF({65,105,109,68,114,97,119,70,79,86}), function() AimTargeting:AddToggle(OBF({65,105,109,68,114,97,119,70,79,86}), { Text = OBF({68,114,97,119,32,70,79,86,32,67,105,114,99,108,101}), Default = true }) end)
safe(OBF({65,105,109,70,79,86,67,111,108,111,114}), function() AimTargeting:AddColorPicker(OBF({65,105,109,70,79,86,67,111,108,111,114}), { Default = Color3.new(1, 1, 1), Title = OBF({70,79,86,32,99,105,114,99,108,101,32,99,111,108,111,114}) }) end)
local EspL = TabVisual:AddLeftGroupbox(OBF({69,83,80}))
safe(OBF({69,115,112,69,110,97,98,108,101,100}), function() EspL:AddToggle(OBF({69,115,112,69,110,97,98,108,101,100}),  { Text = OBF({69,110,97,98,108,101,100}),        Default = false }) end)
safe(OBF({69,115,112,84,101,97,109,67,104,101,99,107}), function() EspL:AddToggle(OBF({69,115,112,84,101,97,109,67,104,101,99,107}),{ Text = OBF({69,110,101,109,105,101,115,32,111,110,108,121}),   Default = true }) end)
safe(OBF({69,115,112,66,111,120}), function() EspL:AddToggle(OBF({69,115,112,66,111,120}),      { Text = OBF({66,111,120}),            Default = true }) end)
safe(OBF({69,115,112,66,111,120,67,111,108,111,114}), function() EspL:AddColorPicker(OBF({69,115,112,66,111,120,67,111,108,111,114}), { Default = Color3.fromRGB(255, 60, 60), Title = OBF({66,111,120,32,99,111,108,111,114}) }) end)
safe(OBF({69,115,112,66,111,120,83,116,121,108,101}), function() EspL:AddDropdown(OBF({69,115,112,66,111,120,83,116,121,108,101}), { Values = {OBF({50,68,32,66,111,120}),OBF({67,111,114,110,101,114,32,66,111,120}),OBF({51,68,32,66,111,120})}, Default = OBF({50,68,32,66,111,120}), Text = OBF({66,111,120,32,115,116,121,108,101}) }) end)
safe(OBF({69,115,112,79,117,116,108,105,110,101,84,104,105,99,107}), function() EspL:AddSlider(OBF({69,115,112,79,117,116,108,105,110,101,84,104,105,99,107}), { Text = OBF({79,117,116,108,105,110,101,32,116,104,105,99,107,110,101,115,115}), Default = 3, Min = 1, Max = 6, Rounding = 0, Suffix = OBF({112,120}) }) end)
safe(OBF({69,115,112,83,107,101,108,101,116,111,110}), function() EspL:AddToggle(OBF({69,115,112,83,107,101,108,101,116,111,110}), { Text = OBF({83,107,101,108,101,116,111,110}), Default = false }) end)
safe(OBF({69,115,112,83,107,101,108,101,116,111,110,67,111,108,111,114}), function() EspL:AddColorPicker(OBF({69,115,112,83,107,101,108,101,116,111,110,67,111,108,111,114}), { Default = Color3.fromRGB(255, 255, 255), Title = OBF({83,107,101,108,101,116,111,110,32,99,111,108,111,114}) }) end)
safe(OBF({69,115,112,78,97,109,101}), function() EspL:AddToggle(OBF({69,115,112,78,97,109,101}),     { Text = OBF({78,97,109,101}),           Default = true }) end)
safe(OBF({69,115,112,78,97,109,101,67,111,108,111,114}), function() EspL:AddColorPicker(OBF({69,115,112,78,97,109,101,67,111,108,111,114}), { Default = Color3.fromRGB(255, 255, 255), Title = OBF({78,97,109,101,32,99,111,108,111,114}) }) end)
safe(OBF({69,115,112,72,101,97,108,116,104}), function() EspL:AddToggle(OBF({69,115,112,72,101,97,108,116,104}),   { Text = OBF({72,101,97,108,116,104,32,98,97,114}),     Default = true }) end)
safe(OBF({69,115,112,68,105,115,116,97,110,99,101}), function() EspL:AddToggle(OBF({69,115,112,68,105,115,116,97,110,99,101}), { Text = OBF({68,105,115,116,97,110,99,101}),       Default = true }) end)
safe(OBF({69,115,112,84,114,97,99,101,114}), function() EspL:AddToggle(OBF({69,115,112,84,114,97,99,101,114}),   { Text = OBF({84,114,97,99,101,114}),         Default = false }) end)
safe(OBF({69,115,112,84,114,97,99,101,114,67,111,108,111,114}), function() EspL:AddColorPicker(OBF({69,115,112,84,114,97,99,101,114,67,111,108,111,114}), { Default = Color3.fromRGB(255, 255, 255), Title = OBF({84,114,97,99,101,114,32,99,111,108,111,114}) }) end)
safe(OBF({69,115,112,82,97,105,110,98,111,119}), function() EspL:AddToggle(OBF({69,115,112,82,97,105,110,98,111,119}), { Text = OBF({82,97,105,110,98,111,119,32,99,111,108,111,114,115}), Default = false }) end)
safe(OBF({69,115,112,77,97,120,68,105,115,116}), function() EspL:AddSlider(OBF({69,115,112,77,97,120,68,105,115,116}),   { Text = OBF({82,101,110,100,101,114,32,100,105,115,116,97,110,99,101}), Default = 1500, Min = 10, Max = 3000, Rounding = 0, Suffix = OBF({115,116,117,100,115}) }) end)
local Chams = TabVisual:AddRightGroupbox(OBF({67,104,97,109,115}))
safe(OBF({69,115,112,67,104,97,109,115}), function() Chams:AddToggle(OBF({69,115,112,67,104,97,109,115}), { Text = OBF({69,110,97,98,108,101,100}), Default = false }) end)
safe(OBF({67,104,97,109,115,67,111,108,111,114}), function() Chams:AddColorPicker(OBF({67,104,97,109,115,67,111,108,111,114}), { Default = Color3.fromRGB(255, 60, 60), Title = OBF({67,104,97,109,115,32,99,111,108,111,114}) }) end)
safe(OBF({67,104,97,109,115,83,116,121,108,101}), function() Chams:AddDropdown(OBF({67,104,97,109,115,83,116,121,108,101}), { Values = {OBF({83,111,108,105,100}),OBF({79,117,116,108,105,110,101}),OBF({87,105,114,101,102,114,97,109,101})}, Default = OBF({83,111,108,105,100}), Text = OBF({83,116,121,108,101}) }) end)
safe(OBF({67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), function() Chams:AddDropdown(OBF({67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), { Values = {OBF({65,108,119,97,121,115}),OBF({86,105,115,105,98,108,101,32,79,110,108,121})}, Default = OBF({65,108,119,97,121,115}), Text = OBF({86,105,115,105,98,105,108,105,116,121}) }) end)
safe(OBF({67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), function() Chams:AddSlider(OBF({67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), { Text = OBF({84,114,97,110,115,112,97,114,101,110,99,121}), Default = 0.6, Min = 0, Max = 1, Rounding = 2 }) end)
safe(OBF({67,104,97,109,115,82,97,105,110,98,111,119}), function() Chams:AddToggle(OBF({67,104,97,109,115,82,97,105,110,98,111,119}), { Text = OBF({82,97,105,110,98,111,119}), Default = false }) end)
safe(OBF({67,104,97,109,115,80,117,108,115,101}), function() Chams:AddToggle(OBF({67,104,97,109,115,80,117,108,115,101}), { Text = OBF({80,117,108,115,101}), Default = false }) end)
local Wrld = TabEffects:AddLeftGroupbox(OBF({87,111,114,108,100}))
safe(OBF({70,117,108,108,66,114,105,103,104,116}), function() Wrld:AddToggle(OBF({70,117,108,108,66,114,105,103,104,116}), { Text = OBF({70,117,108,108,98,114,105,103,104,116}),       Default = false }) end)
safe(OBF({78,111,70,111,103}), function() Wrld:AddToggle(OBF({78,111,70,111,103}),      { Text = OBF({78,111,32,102,111,103}),           Default = false }) end)
safe(OBF({67,97,109,70,79,86,69,110}), function() Wrld:AddToggle(OBF({67,97,109,70,79,86,69,110}),   { Text = OBF({67,97,109,101,114,97,32,70,79,86}),       Default = false }) end)
safe(OBF({67,97,109,70,79,86}), function() Wrld:AddSlider(OBF({67,97,109,70,79,86}),     { Text = OBF({70,79,86}), Default = 90, Min = 60, Max = 120, Rounding = 0, Suffix = OBF({9516,9617}) }) end)
safe(OBF({84,105,109,101,79,102,68,97,121,69,110}), function() Wrld:AddToggle(OBF({84,105,109,101,79,102,68,97,121,69,110}), { Text = OBF({84,105,109,101,32,111,102,32,100,97,121}), Default = false }) end)
safe(OBF({84,105,109,101,79,102,68,97,121}), function() Wrld:AddSlider(OBF({84,105,109,101,79,102,68,97,121}), { Text = OBF({67,108,111,99,107,32,116,105,109,101}), Default = 14, Min = 0, Max = 24, Rounding = 1, Suffix = OBF({104}) }) end)
safe(OBF({65,109,98,105,101,110,116,66,114,105,103,104,116}), function() Wrld:AddSlider(OBF({65,109,98,105,101,110,116,66,114,105,103,104,116}), { Text = OBF({65,109,98,105,101,110,116,32,98,114,105,103,104,116,110,101,115,115}), Default = 0, Min = 0, Max = 1, Rounding = 2 }) end)
safe(OBF({65,109,98,105,101,110,116,67,111,108,111,114}), function() Wrld:AddDropdown(OBF({65,109,98,105,101,110,116,67,111,108,111,114}), { Values = COLOR_NAMES, Default = OBF({87,104,105,116,101}), Text = OBF({65,109,98,105,101,110,116,32,99,111,108,111,114}) }) end)
local Cross = TabEffects:AddRightGroupbox(OBF({67,114,111,115,115,104,97,105,114}))
safe(OBF({67,114,111,115,115,104,97,105,114,69,110}), function() Cross:AddToggle(OBF({67,114,111,115,115,104,97,105,114,69,110}), { Text = OBF({69,110,97,98,108,101,100}), Default = false }) end)
safe(OBF({67,114,111,115,115,104,97,105,114,83,105,122,101}), function() Cross:AddSlider(OBF({67,114,111,115,115,104,97,105,114,83,105,122,101}), { Text = OBF({83,105,122,101}), Default = 6, Min = 2, Max = 30, Rounding = 0, Suffix = OBF({112,120}) }) end)
safe(OBF({67,114,111,115,115,104,97,105,114,84,104,105,99,107}), function() Cross:AddSlider(OBF({67,114,111,115,115,104,97,105,114,84,104,105,99,107}), { Text = OBF({84,104,105,99,107,110,101,115,115}), Default = 2, Min = 1, Max = 6, Rounding = 0, Suffix = OBF({112,120}) }) end)
safe(OBF({67,114,111,115,115,104,97,105,114,71,97,112}), function() Cross:AddSlider(OBF({67,114,111,115,115,104,97,105,114,71,97,112}), { Text = OBF({71,97,112}), Default = 4, Min = 0, Max = 20, Rounding = 0, Suffix = OBF({112,120}) }) end)
safe(OBF({67,114,111,115,115,104,97,105,114,67,111,108,111,114}), function() Cross:AddColorPicker(OBF({67,114,111,115,115,104,97,105,114,67,111,108,111,114}), { Default = Color3.fromRGB(60, 220, 60), Title = OBF({67,114,111,115,115,104,97,105,114,32,99,111,108,111,114}) }) end)
local Stats = TabEffects:AddRightGroupbox(OBF({83,116,97,116,115}))
safe(OBF({83,116,97,116,115,69,110}), function() Stats:AddToggle(OBF({83,116,97,116,115,69,110}), { Text = OBF({70,80,83,32,47,32,112,105,110,103,32,111,118,101,114,108,97,121}), Default = true }) end)
local ScreenFX = TabEffects:AddLeftGroupbox(OBF({83,99,114,101,101,110,32,70,88}))
safe(OBF({67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,110}), function() ScreenFX:AddToggle(OBF({67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,110}), { Text = OBF({67,111,108,111,114,32,99,111,114,114,101,99,116,105,111,110}), Default = false }) end)
safe(OBF({67,67,83,97,116,117,114,97,116,105,111,110}), function() ScreenFX:AddSlider(OBF({67,67,83,97,116,117,114,97,116,105,111,110}), { Text = OBF({83,97,116,117,114,97,116,105,111,110}), Default = 0, Min = -1, Max = 1, Rounding = 2 }) end)
safe(OBF({67,67,67,111,110,116,114,97,115,116}), function() ScreenFX:AddSlider(OBF({67,67,67,111,110,116,114,97,115,116}), { Text = OBF({67,111,110,116,114,97,115,116}), Default = 0, Min = -1, Max = 1, Rounding = 2 }) end)
safe(OBF({67,67,66,114,105,103,104,116,110,101,115,115}), function() ScreenFX:AddSlider(OBF({67,67,66,114,105,103,104,116,110,101,115,115}), { Text = OBF({66,114,105,103,104,116,110,101,115,115}), Default = 0, Min = -1, Max = 1, Rounding = 2 }) end)
safe(OBF({66,108,111,111,109,69,110}), function() ScreenFX:AddToggle(OBF({66,108,111,111,109,69,110}), { Text = OBF({66,108,111,111,109}), Default = false }) end)
safe(OBF({66,108,111,111,109,73,110,116,101,110,115,105,116,121}), function() ScreenFX:AddSlider(OBF({66,108,111,111,109,73,110,116,101,110,115,105,116,121}), { Text = OBF({66,108,111,111,109,32,105,110,116,101,110,115,105,116,121}), Default = 1, Min = 0, Max = 5, Rounding = 2 }) end)
local GunChams = TabEffects:AddRightGroupbox(OBF({71,117,110,32,67,104,97,109,115}))
safe(OBF({71,117,110,67,104,97,109,115,69,110}), function() GunChams:AddToggle(OBF({71,117,110,67,104,97,109,115,69,110}), { Text = OBF({69,110,97,98,108,101,100}), Default = false }) end)
safe(OBF({71,117,110,67,104,97,109,115,83,116,121,108,101}), function() GunChams:AddDropdown(OBF({71,117,110,67,104,97,109,115,83,116,121,108,101}), { Values = {OBF({83,111,108,105,100}),OBF({79,117,116,108,105,110,101})}, Default = OBF({83,111,108,105,100}), Text = OBF({83,116,121,108,101}) }) end)
safe(OBF({71,117,110,67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), function() GunChams:AddDropdown(OBF({71,117,110,67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), { Values = {OBF({65,108,119,97,121,115}),OBF({86,105,115,105,98,108,101,32,79,110,108,121})}, Default = OBF({65,108,119,97,121,115}), Text = OBF({86,105,115,105,98,105,108,105,116,121}) }) end)
safe(OBF({71,117,110,67,104,97,109,115,67,111,108,111,114}), function() GunChams:AddColorPicker(OBF({71,117,110,67,104,97,109,115,67,111,108,111,114}), { Default = Color3.fromRGB(255, 140, 0), Title = OBF({71,117,110,32,99,104,97,109,115,32,99,111,108,111,114}) }) end)
safe(OBF({71,117,110,67,104,97,109,115,82,97,105,110,98,111,119}), function() GunChams:AddToggle(OBF({71,117,110,67,104,97,109,115,82,97,105,110,98,111,119}), { Text = OBF({82,97,105,110,98,111,119}), Default = false }) end)
safe(OBF({71,117,110,67,104,97,109,115,80,117,108,115,101}), function() GunChams:AddToggle(OBF({71,117,110,67,104,97,109,115,80,117,108,115,101}), { Text = OBF({80,117,108,115,101}), Default = false }) end)
safe(OBF({71,117,110,67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), function() GunChams:AddSlider(OBF({71,117,110,67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), { Text = OBF({84,114,97,110,115,112,97,114,101,110,99,121}), Default = 0.5, Min = 0, Max = 1, Rounding = 2 }) end)
local Mov = TabMisc:AddLeftGroupbox(OBF({77,111,118,101,109,101,110,116}))
safe(OBF({87,97,108,107,83,112,100,69,110}), function() Mov:AddToggle(OBF({87,97,108,107,83,112,100,69,110}), { Text = OBF({87,97,108,107,83,112,101,101,100}),   Default = false }) end)
safe(OBF({87,97,108,107,83,112,100}), function() Mov:AddSlider(OBF({87,97,108,107,83,112,100}),   { Text = OBF({83,112,101,101,100}), Default = 24, Min = 16, Max = 200, Rounding = 0 }) end)
safe(OBF({74,117,109,112,69,110}), function() Mov:AddToggle(OBF({74,117,109,112,69,110}),    { Text = OBF({74,117,109,112,32,66,111,111,115,116}),  Default = false }) end)
safe(OBF({74,117,109,112,80,111,119}), function() Mov:AddSlider(OBF({74,117,109,112,80,111,119}),   { Text = OBF({66,111,111,115,116,32,109,117,108,116,105,112,108,105,101,114}), Default = 1.5, Min = 1, Max = 4, Rounding = 2, Suffix = OBF({120}) }) end)
safe(OBF({73,110,102,74,117,109,112}), function() Mov:AddToggle(OBF({73,110,102,74,117,109,112}),   { Text = OBF({73,110,102,105,110,105,116,101,32,106,117,109,112}), Default = false }) end)
local Practice = TabMisc:AddLeftGroupbox(OBF({80,114,97,99,116,105,99,101}))
safe(OBF({78,111,82,101,99,111,105,108,67,97,109}), function() Practice:AddToggle(OBF({78,111,82,101,99,111,105,108,67,97,109}), { Text = OBF({78,111,45,114,101,99,111,105,108,32,99,97,109,101,114,97,32,108,111,99,107}), Default = false }) end)
safe(OBF({77,111,117,115,101,83,101,110,115}), function() Practice:AddSlider(OBF({77,111,117,115,101,83,101,110,115}),   { Text = OBF({77,111,117,115,101,32,115,101,110,115,105,116,105,118,105,116,121}), Default = 1, Min = 0.1, Max = 3, Rounding = 2 }) end)
local Extra = TabMisc:AddRightGroupbox(OBF({79,116,104,101,114}))
safe(OBF({66,116,110,82,101,106,111,105,110}), function() Extra:AddButton(OBF({82,101,106,111,105,110}), function()
    playClick()
    game:GetService(OBF({84,101,108,101,112,111,114,116,83,101,114,118,105,99,101})):Teleport(game.PlaceId, LP)
end) end)
safe(OBF({87,97,116,101,114,109,97,114,107}), function()
    Library:SetWatermarkVisibility(true)
    Library:SetWatermark(OBF({84,117,98,98,121,46,119,114,108,100,32,47,47,32,102,112,115,58,32,48,32,47,47,32,112,105,110,103,58,32,48}))
end)
local MenuGroup = TabUI:AddLeftGroupbox(OBF({77,101,110,117}))
safe(OBF({66,116,110,85,110,108,111,97,100,50}), function() MenuGroup:AddButton(OBF({85,110,108,111,97,100}), function()
    playClick()
    if getgenv().ArsenalHub.Unload then getgenv().ArsenalHub.Unload() end
end) end)
safe(OBF({77,101,110,117,75,101,121,76,97,98,101,108}), function() MenuGroup:AddLabel(OBF({77,101,110,117,32,98,105,110,100,58,32,100,101,102,97,117,108,116,32,108,105,98,114,97,114,121,32,107,101,121})) end)
local accentIndex = 1
local ThemeGroup = TabUI:AddRightGroupbox(OBF({84,104,101,109,101}))
safe(OBF({65,99,99,101,110,116,67,111,108,111,114,66,116,110}), function() ThemeGroup:AddButton(OBF({67,121,99,108,101,32,65,99,99,101,110,116,32,67,111,108,111,114}), function()
    playClick()
    accentIndex = accentIndex % #COLOR_NAMES + 1
    pcall(function() Library:Notify(OBF({65,99,99,101,110,116,32,99,111,108,111,114,58,32}) .. COLOR_NAMES[accentIndex], 3) end)
end) end)
safe(OBF({67,108,105,99,107,83,111,117,110,100,69,110}), function() ThemeGroup:AddToggle(OBF({67,108,105,99,107,83,111,117,110,100,69,110}), { Text = OBF({85,73,32,99,108,105,99,107,32,115,111,117,110,100}), Default = true }) end)
safe(OBF({67,108,105,99,107,83,111,117,110,100,86,111,108}), function() ThemeGroup:AddSlider(OBF({67,108,105,99,107,83,111,117,110,100,86,111,108}), { Text = OBF({67,108,105,99,107,32,118,111,108,117,109,101}), Default = 0.5, Min = 0, Max = 1, Rounding = 2 }) end)
if okTheme and ThemeManager then pcall(function()
    ThemeManager:SetLibrary(Library)
    ThemeManager:SetFolder(OBF({65,114,115,101,110,97,108,72,117,98}))
    ThemeManager:ApplyToTab(TabUI)
end) end
local ALL_TOGGLE_FLAGS = {
    OBF({65,105,109,69,110,97,98,108,101,100}), OBF({65,105,109,65,108,119,97,121,115,79,110}), OBF({65,105,109,80,114,101,100,105,99,116,105,111,110}), OBF({65,105,109,83,110,97,112,78,101,97,114}), OBF({65,105,109,76,111,99,107,84,97,114,103,101,116}), OBF({65,105,109,65,117,116,111,83,104,111,111,116}),
    OBF({65,105,109,73,103,110,111,114,101,83,112,97,119,110,80,114,111,116,101,99,116,105,111,110}), OBF({65,105,109,86,105,115,105,98,108,101,79,110,108,121}), OBF({65,105,109,65,116,84,101,97,109,109,97,116,101,115}), OBF({65,105,109,68,114,97,119,70,79,86}),
    OBF({69,115,112,69,110,97,98,108,101,100}), OBF({69,115,112,84,101,97,109,67,104,101,99,107}), OBF({69,115,112,66,111,120}), OBF({69,115,112,78,97,109,101}), OBF({69,115,112,72,101,97,108,116,104}), OBF({69,115,112,68,105,115,116,97,110,99,101}), OBF({69,115,112,84,114,97,99,101,114}), OBF({69,115,112,67,104,97,109,115}),
    OBF({69,115,112,83,107,101,108,101,116,111,110}), OBF({69,115,112,82,97,105,110,98,111,119}), OBF({67,104,97,109,115,82,97,105,110,98,111,119}), OBF({67,104,97,109,115,80,117,108,115,101}), OBF({67,108,105,99,107,83,111,117,110,100,69,110}),
    OBF({70,117,108,108,66,114,105,103,104,116}), OBF({78,111,70,111,103}), OBF({67,97,109,70,79,86,69,110}), OBF({67,114,111,115,115,104,97,105,114,69,110}), OBF({83,116,97,116,115,69,110}), OBF({84,105,109,101,79,102,68,97,121,69,110}), OBF({67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,110}), OBF({66,108,111,111,109,69,110}),
    OBF({87,97,108,107,83,112,100,69,110}), OBF({74,117,109,112,69,110}), OBF({73,110,102,74,117,109,112}), OBF({78,111,82,101,99,111,105,108,67,97,109}), OBF({71,117,110,67,104,97,109,115,69,110}), OBF({71,117,110,67,104,97,109,115,82,97,105,110,98,111,119}), OBF({71,117,110,67,104,97,109,115,80,117,108,115,101}),
}
for _, name in ipairs(ALL_TOGGLE_FLAGS) do
    local t = Toggles[name]
    if t then
        toggleState[name] = t.Value
        pcall(function()
            t:OnChanged(function()
                toggleState[name] = Toggles[name].Value
                playClick()
            end)
        end)
    end
end
local ALL_OPTION_FLAGS = {
    OBF({65,105,109,77,101,116,104,111,100}), OBF({65,105,109,77,111,117,115,101,83,101,110,115}), OBF({65,105,109,83,109,111,111,116,104}), OBF({65,105,109,80,114,101,100,65,109,116}), OBF({65,117,116,111,83,104,111,111,116,68,101,108,97,121}), OBF({65,105,109,83,119,105,116,99,104,68,101,108,97,121}),
    OBF({65,105,109,80,114,105,111,114,105,116,121}), OBF({65,105,109,72,105,116,98,111,120}), OBF({65,105,109,77,97,120,68,105,115,116,97,110,99,101}), OBF({65,105,109,70,79,86}), OBF({65,105,109,70,79,86,67,111,108,111,114}),
    OBF({69,115,112,66,111,120,83,116,121,108,101}), OBF({69,115,112,79,117,116,108,105,110,101,84,104,105,99,107}), OBF({69,115,112,77,97,120,68,105,115,116}),
    OBF({69,115,112,66,111,120,67,111,108,111,114}), OBF({69,115,112,83,107,101,108,101,116,111,110,67,111,108,111,114}), OBF({69,115,112,78,97,109,101,67,111,108,111,114}), OBF({69,115,112,84,114,97,99,101,114,67,111,108,111,114}),
    OBF({67,104,97,109,115,83,116,121,108,101}), OBF({67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), OBF({67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), OBF({67,104,97,109,115,67,111,108,111,114}), OBF({71,117,110,67,104,97,109,115,67,111,108,111,114}), OBF({67,114,111,115,115,104,97,105,114,67,111,108,111,114}),
    OBF({67,97,109,70,79,86}), OBF({84,105,109,101,79,102,68,97,121}), OBF({65,109,98,105,101,110,116,66,114,105,103,104,116}), OBF({65,109,98,105,101,110,116,67,111,108,111,114}),
    OBF({67,114,111,115,115,104,97,105,114,83,105,122,101}), OBF({67,114,111,115,115,104,97,105,114,84,104,105,99,107}), OBF({67,114,111,115,115,104,97,105,114,71,97,112}),
    OBF({67,67,83,97,116,117,114,97,116,105,111,110}), OBF({67,67,67,111,110,116,114,97,115,116}), OBF({67,67,66,114,105,103,104,116,110,101,115,115}), OBF({66,108,111,111,109,73,110,116,101,110,115,105,116,121}),
    OBF({71,117,110,67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), OBF({71,117,110,67,104,97,109,115,83,116,121,108,101}), OBF({71,117,110,67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}),
    OBF({67,108,105,99,107,83,111,117,110,100,86,111,108}),
    OBF({87,97,108,107,83,112,100}), OBF({74,117,109,112,80,111,119}), OBF({77,111,117,115,101,83,101,110,115}),
}
for _, name in ipairs(ALL_OPTION_FLAGS) do
    local o = Options[name]
    if o then
        optionState[name] = o.Value
        pcall(function()
            o:OnChanged(function()
                optionState[name] = Options[name].Value
                playClick()
            end)
        end)
    end
end
local fovCircle = Drawing.new(OBF({67,105,114,99,108,101}))
fovCircle.Thickness   = 1
fovCircle.NumSides    = 64
fovCircle.Transparency = 1
fovCircle.Visible     = false
local function makeLine(props)
    local l = Drawing.new(OBF({76,105,110,101}))
    l.Visible = false
    l.Transparency = 1
    for k, v in pairs(props) do l[k] = v end
    return l
end
local crosshair = {
    top    = makeLine({ Thickness = 2 }),
    bottom = makeLine({ Thickness = 2 }),
    left   = makeLine({ Thickness = 2 }),
    right  = makeLine({ Thickness = 2 }),
}
local fpsFrames, fpsTimer, fpsValue = 0, 0, 0
local pingValue = 0
local esp = {}
local function makeDrawing(class, props)
    local d = Drawing.new(class)
    for k, v in pairs(props) do d[k] = v end
    return d
end
local function ensureLines(e, key, count)
    if not e[key] then
        e[key] = {}
        for i = 1, count do
            e[key][i] = makeDrawing(OBF({76,105,110,101}), { Thickness = 1, Transparency = 1, Visible = false })
        end
    end
    return e[key]
end
local function hideLines(arr)
    if not arr then return end
    for _, l in ipairs(arr) do l.Visible = false end
end
local function clearWireframes(e)
    for _, adorn in pairs(e.wireframes) do pcall(function() adorn:Destroy() end) end
    e.wireframes = {}
end
local function killEsp(plr)
    if not esp[plr] then return end
    local e = esp[plr]
    for k, d in pairs(e) do
        if k == OBF({99,111,114,110,101,114}) or k == OBF({98,111,120,51,100}) or k == OBF({98,111,110,101,115}) then
            if d then for _, l in ipairs(d) do pcall(function() l:Remove() end) end end
        elseif k == OBF({119,105,114,101,102,114,97,109,101,115}) then
            for _, adorn in pairs(d) do pcall(function() adorn:Destroy() end) end
        elseif k ~= OBF({104,105,103,104,108,105,103,104,116}) and k ~= OBF({98,111,110,101,83,112,101,99}) and d then
            pcall(function() d:Remove() end)
        end
    end
    if e.highlight then pcall(function() e.highlight:Destroy() end) end
    esp[plr] = nil
end
local function newEsp(plr)
    esp[plr] = {
        box    = makeDrawing(OBF({83,113,117,97,114,101}), { Thickness = 1, Filled = false, Transparency = 1, Visible = false }),
        boxOut = makeDrawing(OBF({83,113,117,97,114,101}), { Thickness = 3, Filled = false, Transparency = 1, Color = Color3.new(0,0,0), Visible = false }),
        name   = makeDrawing(OBF({84,101,120,116}),   { Size = 13, Center = true, Outline = true, Font = 2, Visible = false }),
        hp     = makeDrawing(OBF({83,113,117,97,114,101}), { Thickness = 1, Filled = true, Visible = false }),
        hpbg   = makeDrawing(OBF({83,113,117,97,114,101}), { Thickness = 1, Filled = true, Color = Color3.new(0,0,0), Visible = false }),
        dist   = makeDrawing(OBF({84,101,120,116}),   { Size = 12, Center = true, Outline = true, Font = 2, Visible = false }),
        tracer = makeDrawing(OBF({76,105,110,101}),   { Thickness = 1, Transparency = 1, Visible = false }),
        corner = nil,
        box3d  = nil,
        bones  = nil,
        boneSpec = nil,
        wireframes = {},
    }
end
for _, p in ipairs(Players:GetPlayers()) do if p ~= LP then newEsp(p) end end
local cAdd = Players.PlayerAdded:Connect(function(p) newEsp(p) end)
local cRem = Players.PlayerRemoving:Connect(function(p) killEsp(p) end)
local function isEnemy(plr)
    if LP.Team and plr.Team then return plr.Team ~= LP.Team end
    return true
end
local function getChar(plr)
    local c = plr.Character
    if not c then return nil end
    local hum = c:FindFirstChildOfClass(OBF({72,117,109,97,110,111,105,100}))
    local hrp = c:FindFirstChild(OBF({72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116}))
    local head = c:FindFirstChild(OBF({72,101,97,100}))
    if not hum or not hrp or not head then return nil end
    if hum.Health <= 0 then return nil end
    return c, hum, hrp, head
end
local function findEquippedModels()
    local out = {}
    local c = LP.Character
    local tool = c and c:FindFirstChildOfClass(OBF({84,111,111,108}))
    if tool then table.insert(out, tool) end
    local cam = Workspace.CurrentCamera
    if cam then
        for _, child in ipairs(cam:GetChildren()) do
            if child:IsA(OBF({84,111,111,108})) or (child:IsA(OBF({77,111,100,101,108})) and child:FindFirstChild(OBF({72,97,110,100,108,101}))) then
                table.insert(out, child)
            end
        end
    end
    return out
end
local visParams = RaycastParams.new()
visParams.FilterType = Enum.RaycastFilterType.Exclude
local function visible(from, to, ignore)
    visParams.FilterDescendantsInstances = ignore
    local r = Workspace:Raycast(from, to - from, visParams)
    if not r then return true end
    return r.Instance:IsDescendantOf(ignore[2])
end
local function screen(v3)
    local v, on = Cam:WorldToViewportPoint(v3)
    return Vector2.new(v.X, v.Y), on and v.Z > 0, v.Z
end
local function targetPart(char)
    local part = char:FindFirstChild(OPV(OBF({65,105,109,72,105,116,98,111,120}), OBF({72,101,97,100})))
    if part then return part end
    return char:FindFirstChild(OBF({72,101,97,100})) or char:FindFirstChild(OBF({72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116}))
end
local function pickTarget()
    local best, bestScore, bestPos, bestChar, bestPlr
    local center = Vector2.new(Cam.ViewportSize.X/2, Cam.ViewportSize.Y/2)
    local fov = OPV(OBF({65,105,109,70,79,86}), 90)
    local priority = OPV(OBF({65,105,109,80,114,105,111,114,105,116,121}), OBF({77,111,117,115,101}))
    local maxDist = OPV(OBF({65,105,109,77,97,120,68,105,115,116,97,110,99,101}), 10000)
    local wantEnemy = not TG(OBF({65,105,109,65,116,84,101,97,109,109,97,116,101,115}), false)
    local ignoreSP = TG(OBF({65,105,109,73,103,110,111,114,101,83,112,97,119,110,80,114,111,116,101,99,116,105,111,110}), false)
    local camPos = Cam.CFrame.Position
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local ok, char, hum, hrp, head = pcall(getChar, plr)
            if ok and char and (isEnemy(plr) == wantEnemy) then
                if ignoreSP or not char:FindFirstChildOfClass(OBF({70,111,114,99,101,70,105,101,108,100})) then
                    local part = targetPart(char)
                    if part then
                        local worldDist = (camPos - part.Position).Magnitude
                        if worldDist <= maxDist then
                            local s, on = screen(part.Position)
                            if on then
                                local screenDist = (s - center).Magnitude
                                if screenDist <= fov then
                                    local score
                                    if priority == OBF({76,111,119,101,115,116,32,72,80}) then
                                        score = hum.Health
                                    elseif priority == OBF({67,108,111,115,101,115,116}) then
                                        score = worldDist
                                    else
                                        score = screenDist
                                    end
                                    if not bestScore or score < bestScore then
                                        bestScore, best, bestPos, bestChar, bestPlr = score, part, part.Position, char, plr
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    if best and TG(OBF({65,105,109,86,105,115,105,98,108,101,79,110,108,121}), false) and not visible(camPos, bestPos, {LP.Character, bestChar}) then
        return nil, nil
    end
    return best, bestPlr
end
local lockedPlr, lastSwitchTime = nil, 0
local gunHighlights = {}
local isDead = false
local lockedCFrame
local firingLast = false
local lastAutoShot = 0
local function frameTick(dt)
    Cam = Workspace.CurrentCamera
    if not Cam then return end
    local aimEnabled = TG(OBF({65,105,109,69,110,97,98,108,101,100}), false) or manualEnabledOverride
    if TG(OBF({65,105,109,68,114,97,119,70,79,86}), true) then
        fovCircle.Visible = true
        fovCircle.Position = Vector2.new(Cam.ViewportSize.X/2, Cam.ViewportSize.Y/2)
        fovCircle.Radius   = OPV(OBF({65,105,109,70,79,86}), 90)
        fovCircle.Color    = OPV(OBF({65,105,109,70,79,86,67,111,108,111,114}), Color3.new(1,1,1))
    else
        fovCircle.Visible = false
    end
    fpsFrames = fpsFrames + 1
    fpsTimer = fpsTimer + dt
    if fpsTimer >= 0.5 then
        fpsValue = math.floor(fpsFrames / fpsTimer + 0.5)
        fpsFrames, fpsTimer = 0, 0
        local okPing, p = pcall(function() return LP:GetNetworkPing() end)
        pingValue = (okPing and p and math.floor(p * 1000 + 0.5)) or pingValue
        if TG(OBF({83,116,97,116,115,69,110}), true) then
            pcall(function() Library:SetWatermark((OBF({84,117,98,98,121,46,119,114,108,100,32,47,47,32,102,112,115,58,32,37,100,32,47,47,32,112,105,110,103,58,32,37,100,109,115})):format(fpsValue, pingValue)) end)
        end
    end
    if TG(OBF({67,114,111,115,115,104,97,105,114,69,110}), false) then
        local cx, cy = Cam.ViewportSize.X/2, Cam.ViewportSize.Y/2
        local size, gap, thick, col = OPV(OBF({67,114,111,115,115,104,97,105,114,83,105,122,101}), 6), OPV(OBF({67,114,111,115,115,104,97,105,114,71,97,112}), 4), OPV(OBF({67,114,111,115,115,104,97,105,114,84,104,105,99,107}), 2), OPV(OBF({67,114,111,115,115,104,97,105,114,67,111,108,111,114}), Color3.fromRGB(60, 220, 60))
        crosshair.top.From = Vector2.new(cx, cy - gap - size); crosshair.top.To = Vector2.new(cx, cy - gap)
        crosshair.bottom.From = Vector2.new(cx, cy + gap); crosshair.bottom.To = Vector2.new(cx, cy + gap + size)
        crosshair.left.From = Vector2.new(cx - gap - size, cy); crosshair.left.To = Vector2.new(cx - gap, cy)
        crosshair.right.From = Vector2.new(cx + gap, cy); crosshair.right.To = Vector2.new(cx + gap + size, cy)
        for _, l in pairs(crosshair) do l.Thickness = thick; l.Color = col; l.Visible = true end
    else
        for _, l in pairs(crosshair) do l.Visible = false end
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and esp[plr] then
            local e = esp[plr]
            local char, hum, hrp, head = getChar(plr)
            local show = TG(OBF({69,115,112,69,110,97,98,108,101,100}), false) and char
                and (not TG(OBF({69,115,112,84,101,97,109,67,104,101,99,107}), true) or isEnemy(plr))
                and (Cam.CFrame.Position - hrp.Position).Magnitude <= OPV(OBF({69,115,112,77,97,120,68,105,115,116}), 1500)
            if show then
                local topS, topOn    = screen((head.CFrame + Vector3.new(0, head.Size.Y, 0)).Position)
                local botS, botOn    = screen((hrp.CFrame - Vector3.new(0, 3, 0)).Position)
                if topOn and botOn then
                    local h = (botS.Y - topS.Y)
                    local w = h / 2
                    local x = topS.X - w/2
                    local rainbowOn = TG(OBF({69,115,112,82,97,105,110,98,111,119}), false)
                    local col = rainbowOn and rainbowColor() or OPV(OBF({69,115,112,66,111,120,67,111,108,111,114}), Color3.fromRGB(255, 60, 60))
                    local skelCol = rainbowOn and rainbowColor(0.15) or OPV(OBF({69,115,112,83,107,101,108,101,116,111,110,67,111,108,111,114}), Color3.fromRGB(255, 255, 255))
                    local nameCol = rainbowOn and rainbowColor(0.3) or OPV(OBF({69,115,112,78,97,109,101,67,111,108,111,114}), Color3.fromRGB(255, 255, 255))
                    local tracerCol = rainbowOn and rainbowColor(0.45) or OPV(OBF({69,115,112,84,114,97,99,101,114,67,111,108,111,114}), Color3.fromRGB(255, 255, 255))
                    local outlineThick = OPV(OBF({69,115,112,79,117,116,108,105,110,101,84,104,105,99,107}), 3)
                    local boxStyle = OPV(OBF({69,115,112,66,111,120,83,116,121,108,101}), OBF({50,68,32,66,111,120}))
                    if TG(OBF({69,115,112,66,111,120}), true) and boxStyle == OBF({50,68,32,66,111,120}) then
                        e.boxOut.Thickness = outlineThick
                        e.boxOut.Visible = true; e.boxOut.Position = Vector2.new(x, topS.Y); e.boxOut.Size = Vector2.new(w, h)
                        e.box.Visible    = true; e.box.Position    = Vector2.new(x, topS.Y); e.box.Size    = Vector2.new(w, h); e.box.Color = col
                    else e.box.Visible, e.boxOut.Visible = false, false end
                    if TG(OBF({69,115,112,66,111,120}), true) and boxStyle == OBF({67,111,114,110,101,114,32,66,111,120}) then
                        local lines = ensureLines(e, OBF({99,111,114,110,101,114}), 8)
                        local cl = math.min(w, h) * 0.3
                        local pts = {
                            TL = Vector2.new(x, topS.Y), TR = Vector2.new(x + w, topS.Y),
                            BL = Vector2.new(x, topS.Y + h), BR = Vector2.new(x + w, topS.Y + h),
                        }
                        lines[1].From, lines[1].To = pts.TL, pts.TL + Vector2.new(cl, 0)
                        lines[2].From, lines[2].To = pts.TL, pts.TL + Vector2.new(0, cl)
                        lines[3].From, lines[3].To = pts.TR, pts.TR - Vector2.new(cl, 0)
                        lines[4].From, lines[4].To = pts.TR, pts.TR + Vector2.new(0, cl)
                        lines[5].From, lines[5].To = pts.BL, pts.BL + Vector2.new(cl, 0)
                        lines[6].From, lines[6].To = pts.BL, pts.BL - Vector2.new(0, cl)
                        lines[7].From, lines[7].To = pts.BR, pts.BR - Vector2.new(cl, 0)
                        lines[8].From, lines[8].To = pts.BR, pts.BR - Vector2.new(0, cl)
                        for _, l in ipairs(lines) do l.Thickness = outlineThick; l.Color = col; l.Visible = true end
                    elseif e.corner then hideLines(e.corner) end
                    if TG(OBF({69,115,112,66,111,120}), true) and boxStyle == OBF({51,68,32,66,111,120}) then
                        local lines = ensureLines(e, OBF({98,111,120,51,100}), 12)
                        local topWorld = (head.CFrame + Vector3.new(0, head.Size.Y, 0)).Position
                        local botWorld = (hrp.CFrame - Vector3.new(0, 3, 0)).Position
                        local right = hrp.CFrame.RightVector * 1.2
                        local back  = hrp.CFrame.LookVector * 1.2
                        local corners3d = {
                            topWorld + right + back, topWorld + right - back, topWorld - right - back, topWorld - right + back,
                            botWorld + right + back, botWorld + right - back, botWorld - right - back, botWorld - right + back,
                        }
                        local proj, allOn = {}, true
                        for i, p in ipairs(corners3d) do
                            local s, on = screen(p)
                            proj[i] = s
                            if not on then allOn = false end
                        end
                        if allOn then
                            local edges = { {1,2},{2,3},{3,4},{4,1}, {5,6},{6,7},{7,8},{8,5}, {1,5},{2,6},{3,7},{4,8} }
                            for i, edge in ipairs(edges) do
                                lines[i].From, lines[i].To = proj[edge[1]], proj[edge[2]]
                                lines[i].Thickness = outlineThick; lines[i].Color = col; lines[i].Visible = true
                            end
                        else
                            hideLines(lines)
                        end
                    elseif e.box3d then hideLines(e.box3d) end
                    if TG(OBF({69,115,112,83,107,101,108,101,116,111,110}), false) then
                        if not e.boneSpec then
                            local r15 = {
                                {OBF({72,101,97,100}),OBF({85,112,112,101,114,84,111,114,115,111})}, {OBF({85,112,112,101,114,84,111,114,115,111}),OBF({76,111,119,101,114,84,111,114,115,111})},
                                {OBF({85,112,112,101,114,84,111,114,115,111}),OBF({76,101,102,116,85,112,112,101,114,65,114,109})}, {OBF({76,101,102,116,85,112,112,101,114,65,114,109}),OBF({76,101,102,116,76,111,119,101,114,65,114,109})}, {OBF({76,101,102,116,76,111,119,101,114,65,114,109}),OBF({76,101,102,116,72,97,110,100})},
                                {OBF({85,112,112,101,114,84,111,114,115,111}),OBF({82,105,103,104,116,85,112,112,101,114,65,114,109})}, {OBF({82,105,103,104,116,85,112,112,101,114,65,114,109}),OBF({82,105,103,104,116,76,111,119,101,114,65,114,109})}, {OBF({82,105,103,104,116,76,111,119,101,114,65,114,109}),OBF({82,105,103,104,116,72,97,110,100})},
                                {OBF({76,111,119,101,114,84,111,114,115,111}),OBF({76,101,102,116,85,112,112,101,114,76,101,103})}, {OBF({76,101,102,116,85,112,112,101,114,76,101,103}),OBF({76,101,102,116,76,111,119,101,114,76,101,103})}, {OBF({76,101,102,116,76,111,119,101,114,76,101,103}),OBF({76,101,102,116,70,111,111,116})},
                                {OBF({76,111,119,101,114,84,111,114,115,111}),OBF({82,105,103,104,116,85,112,112,101,114,76,101,103})}, {OBF({82,105,103,104,116,85,112,112,101,114,76,101,103}),OBF({82,105,103,104,116,76,111,119,101,114,76,101,103})}, {OBF({82,105,103,104,116,76,111,119,101,114,76,101,103}),OBF({82,105,103,104,116,70,111,111,116})},
                            }
                            local r6 = {
                                {OBF({72,101,97,100}),OBF({84,111,114,115,111})}, {OBF({84,111,114,115,111}),OBF({76,101,102,116,32,65,114,109})}, {OBF({84,111,114,115,111}),OBF({82,105,103,104,116,32,65,114,109})},
                                {OBF({84,111,114,115,111}),OBF({76,101,102,116,32,76,101,103})}, {OBF({84,111,114,115,111}),OBF({82,105,103,104,116,32,76,101,103})},
                            }
                            e.boneSpec = char:FindFirstChild(OBF({85,112,112,101,114,84,111,114,115,111})) and r15 or r6
                        end
                        local lines = ensureLines(e, OBF({98,111,110,101,115}), #e.boneSpec)
                        for i, pair in ipairs(e.boneSpec) do
                            local p1, p2 = char:FindFirstChild(pair[1]), char:FindFirstChild(pair[2])
                            if p1 and p2 then
                                local s1, on1 = screen(p1.Position)
                                local s2, on2 = screen(p2.Position)
                                if on1 and on2 then
                                    lines[i].From, lines[i].To = s1, s2
                                    lines[i].Thickness = outlineThick; lines[i].Color = skelCol; lines[i].Visible = true
                                else
                                    lines[i].Visible = false
                                end
                            else
                                lines[i].Visible = false
                            end
                        end
                    elseif e.bones then hideLines(e.bones) end
                    if TG(OBF({69,115,112,78,97,109,101}), true) then
                        e.name.Visible  = true; e.name.Position = Vector2.new(topS.X, topS.Y - 15)
                        e.name.Text = plr.Name; e.name.Color = nameCol
                    else e.name.Visible = false end
                    if TG(OBF({69,115,112,72,101,97,108,116,104}), true) then
                        local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                        e.hpbg.Visible = true; e.hpbg.Position = Vector2.new(x - 6, topS.Y); e.hpbg.Size = Vector2.new(3, h)
                        e.hp.Visible   = true
                        e.hp.Size      = Vector2.new(3, h * ratio)
                        e.hp.Position  = Vector2.new(x - 6, topS.Y + h * (1 - ratio))
                        e.hp.Color     = Color3.fromRGB(255 * (1 - ratio), 255 * ratio, 40)
                    else e.hp.Visible, e.hpbg.Visible = false, false end
                    if TG(OBF({69,115,112,68,105,115,116,97,110,99,101}), true) then
                        local d = (Cam.CFrame.Position - hrp.Position).Magnitude
                        e.dist.Visible = true; e.dist.Position = Vector2.new(topS.X, botS.Y + 2)
                        e.dist.Text = string.format(OBF({37,100,109}), d); e.dist.Color = col
                    else e.dist.Visible = false end
                    if TG(OBF({69,115,112,84,114,97,99,101,114}), false) then
                        e.tracer.Visible = true
                        e.tracer.From = Vector2.new(Cam.ViewportSize.X/2, Cam.ViewportSize.Y)
                        e.tracer.To   = Vector2.new(topS.X, botS.Y)
                        e.tracer.Color = tracerCol
                    else e.tracer.Visible = false end
                    local chamsCol = TG(OBF({67,104,97,109,115,82,97,105,110,98,111,119}), false) and rainbowColor(0.5) or OPV(OBF({67,104,97,109,115,67,111,108,111,114}), Color3.fromRGB(255, 60, 60))
                    if TG(OBF({69,115,112,67,104,97,109,115}), false) and OPV(OBF({67,104,97,109,115,83,116,121,108,101}), OBF({83,111,108,105,100})) == OBF({87,105,114,101,102,114,97,109,101}) then
                        if e.highlight then e.highlight.Parent = nil end
                        local seenParts = {}
                        for _, part in ipairs(char:GetChildren()) do
                            if part:IsA(OBF({66,97,115,101,80,97,114,116})) then
                                seenParts[part] = true
                                local adorn = e.wireframes[part]
                                if not adorn or not adorn.Parent then
                                    adorn = Instance.new(OBF({87,105,114,101,102,114,97,109,101,72,97,110,100,108,101,65,100,111,114,110,109,101,110,116}))
                                    adorn.Adornee = part
                                    adorn.AlwaysOnTop = OPV(OBF({67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), OBF({65,108,119,97,121,115})) == OBF({65,108,119,97,121,115})
                                    adorn.Parent = part
                                    e.wireframes[part] = adorn
                                end
                                adorn.Color3 = chamsCol
                                adorn.Transparency = OPV(OBF({67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), 0.6)
                            end
                        end
                        for part, adorn in pairs(e.wireframes) do
                            if not seenParts[part] then
                                pcall(function() adorn:Destroy() end)
                                e.wireframes[part] = nil
                            end
                        end
                    elseif TG(OBF({69,115,112,67,104,97,109,115}), false) then
                        for _, adorn in pairs(e.wireframes) do pcall(function() adorn:Destroy() end) end
                        e.wireframes = {}
                        if not e.highlight or not e.highlight.Parent then
                            e.highlight = Instance.new(OBF({72,105,103,104,108,105,103,104,116}))
                        end
                        e.highlight.Parent = char
                        e.highlight.FillColor = chamsCol
                        e.highlight.OutlineColor = chamsCol
                        e.highlight.DepthMode = OPV(OBF({67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), OBF({65,108,119,97,121,115})) == OBF({86,105,115,105,98,108,101,32,79,110,108,121})
                            and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop
                        local pulse = TG(OBF({67,104,97,109,115,80,117,108,115,101}), false) and (math.sin(tick() * 4) * 0.5 + 0.5) or 0
                        local baseTrans = OPV(OBF({67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), 0.6)
                        if OPV(OBF({67,104,97,109,115,83,116,121,108,101}), OBF({83,111,108,105,100})) == OBF({79,117,116,108,105,110,101}) then
                            e.highlight.FillTransparency = 1
                            e.highlight.OutlineTransparency = pulse * 0.8
                        else
                            e.highlight.FillTransparency = math.clamp(baseTrans + pulse * (1 - baseTrans), 0, 1)
                            e.highlight.OutlineTransparency = 0
                        end
                    else
                        if e.highlight then e.highlight.Parent = nil end
                        for _, adorn in pairs(e.wireframes) do pcall(function() adorn:Destroy() end) end
                        e.wireframes = {}
                    end
                else
                    e.box.Visible, e.boxOut.Visible = false, false
                    e.name.Visible, e.hp.Visible, e.hpbg.Visible = false, false, false
                    e.dist.Visible, e.tracer.Visible = false, false
                    hideLines(e.corner); hideLines(e.box3d); hideLines(e.bones)
                    clearWireframes(e)
                end
            else
                e.box.Visible, e.boxOut.Visible = false, false
                e.name.Visible, e.hp.Visible, e.hpbg.Visible = false, false, false
                e.dist.Visible, e.tracer.Visible = false, false
                hideLines(e.corner); hideLines(e.box3d); hideLines(e.bones)
                clearWireframes(e)
                if e.highlight then e.highlight.Parent = nil end
            end
        end
    end
    do
        local models = TG(OBF({71,117,110,67,104,97,109,115,69,110}), false) and findEquippedModels() or {}
        local seen = {}
        local pulse = TG(OBF({71,117,110,67,104,97,109,115,80,117,108,115,101}), false) and (math.sin(tick() * 4) * 0.5 + 0.5) or 0
        local baseTrans = OPV(OBF({71,117,110,67,104,97,109,115,84,114,97,110,115,112,97,114,101,110,99,121}), 0.5)
        for _, model in ipairs(models) do
            seen[model] = true
            if not gunHighlights[model] or not gunHighlights[model].Parent then
                gunHighlights[model] = Instance.new(OBF({72,105,103,104,108,105,103,104,116}))
                gunHighlights[model].Parent = model
            end
            local h = gunHighlights[model]
            local col = TG(OBF({71,117,110,67,104,97,109,115,82,97,105,110,98,111,119}), false) and rainbowColor(0.25) or OPV(OBF({71,117,110,67,104,97,109,115,67,111,108,111,114}), Color3.fromRGB(255, 140, 0))
            h.FillColor = col
            h.OutlineColor = col
            h.DepthMode = OPV(OBF({71,117,110,67,104,97,109,115,86,105,115,105,98,105,108,105,116,121}), OBF({65,108,119,97,121,115})) == OBF({86,105,115,105,98,108,101,32,79,110,108,121})
                and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop
            if OPV(OBF({71,117,110,67,104,97,109,115,83,116,121,108,101}), OBF({83,111,108,105,100})) == OBF({79,117,116,108,105,110,101}) then
                h.FillTransparency = 1
                h.OutlineTransparency = pulse * 0.8
            else
                h.FillTransparency = math.clamp(baseTrans + pulse * (1 - baseTrans), 0, 1)
                h.OutlineTransparency = 0
            end
        end
        for model, h in pairs(gunHighlights) do
            if not seen[model] then
                pcall(function() h:Destroy() end)
                gunHighlights[model] = nil
            end
        end
    end
    local mb2Held = isAimKeyHeld()
    local always = TG(OBF({65,105,109,65,108,119,97,121,115,79,110}), false)
    local ownChar = LP.Character
    local ownHum = ownChar and ownChar:FindFirstChildOfClass(OBF({72,117,109,97,110,111,105,100}))
    local alive = not isDead and ownHum ~= nil and ownHum.Health > 0
    local aimActive = alive and aimEnabled and (always or mb2Held)
    if aimActive then
        local switchDelayOk = (tick() - lastSwitchTime) * 1000 < OPV(OBF({65,105,109,83,119,105,116,99,104,68,101,108,97,121}), 30)
        local part, plr
        if lockedPlr then
            local ok, char = pcall(getChar, lockedPlr)
            if ok and char and (TG(OBF({65,105,109,76,111,99,107,84,97,114,103,101,116}), false) or switchDelayOk) then
                part = targetPart(char)
                plr = lockedPlr
            end
        end
        if not part then
            part, plr = pickTarget()
            if plr then lockedPlr, lastSwitchTime = plr, tick() end
        end
        if part then
            local pos = part.Position
            if TG(OBF({65,105,109,80,114,101,100,105,99,116,105,111,110}), true) then
                local hrp = part.Parent and part.Parent:FindFirstChild(OBF({72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116}))
                if hrp then pos = pos + hrp.AssemblyLinearVelocity * OPV(OBF({65,105,109,80,114,101,100,65,109,116}), 0.165) end
            end
            local look = CFrame.new(Cam.CFrame.Position, pos)
            local smooth = math.clamp(OPV(OBF({65,105,109,83,109,111,111,116,104}), 0.5), 0.01, 1)
            local timeConstant = smooth * 0.4
            local alpha = 1 - math.exp(-dt / math.max(timeConstant, 0.001))
            local snapNow = false
            if TG(OBF({65,105,109,83,110,97,112,78,101,97,114}), false) then
                local s = screen(pos)
                local center = Vector2.new(Cam.ViewportSize.X/2, Cam.ViewportSize.Y/2)
                if (s - center).Magnitude <= 20 then snapNow = true; alpha = 1 end
            end
            if OPV(OBF({65,105,109,77,101,116,104,111,100}), OBF({67,97,109,101,114,97})) == OBF({77,111,117,115,101}) then
                local relative = Cam.CFrame:ToObjectSpace(look)
                local rx, ry = relative:ToOrientation()
                local sens = OPV(OBF({65,105,109,77,111,117,115,101,83,101,110,115}), 500)
                local dx = ry * sens * (snapNow and 1 or alpha)
                local dy = -rx * sens * (snapNow and 1 or alpha)
                pcall(function() mousemoverel(dx, dy) end)
            else
                Cam.CFrame = Cam.CFrame:Lerp(look, math.clamp(alpha, 0, 1))
            end
            local shootDelay = math.max(OPV(OBF({65,117,116,111,83,104,111,111,116,68,101,108,97,121}), 120), 20) / 1000
            if TG(OBF({65,105,109,65,117,116,111,83,104,111,111,116}), false) and (tick() - lastAutoShot) > shootDelay then
                lastAutoShot = tick()
                local fired = false
                pcall(function()
                    local tool = ownChar and ownChar:FindFirstChildOfClass(OBF({84,111,111,108}))
                    if tool then tool:Activate(); fired = true end
                end)
                pcall(function()
                    local vim = game:GetService(OBF({86,105,114,116,117,97,108,73,110,112,117,116,77,97,110,97,103,101,114}))
                    local cx, cy = Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2
                    vim:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
                    vim:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
                    fired = true
                end)
                if not fired then pcall(function() mouse1click() end) end
            end
        else
            lockedPlr = nil
        end
    else
        lockedPlr = nil
    end
    if TG(OBF({67,97,109,70,79,86,69,110}), false) then
        Cam.FieldOfView = OPV(OBF({67,97,109,70,79,86}), 90)
    end
    if TG(OBF({78,111,82,101,99,111,105,108,67,97,109}), false) then
        local firing = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        if firing and not firingLast then
            lockedCFrame = Cam.CFrame
        end
        if firing and lockedCFrame then
            Cam.CFrame = lockedCFrame
        end
        firingLast = firing
    else
        firingLast = false
    end
end
function rainbowColor(offset)
    return Color3.fromHSV((tick() * 0.2 + (offset or 0)) % 1, 1, 1)
end
local RENDER_NAME = OBF({65,114,115,101,110,97,108,72,117,98,70,114,97,109,101})
pcall(function() RunService:UnbindFromRenderStep(RENDER_NAME) end)
RunService:BindToRenderStep(RENDER_NAME, Enum.RenderPriority.Camera.Value + 1, function(dt)
    local ok, err = pcall(frameTick, dt)
    if not ok then
        warn(OBF({91,84,117,98,98,121,46,119,114,108,100,93,32,102,114,97,109,101,32,101,114,114,111,114,58,32}) .. tostring(err))
    end
end)
local walkPrev = nil
local walkWasOn, jumpWasOn = false, false
local jumpBaseline = nil
local function applyMovement()
    local c = LP.Character
    local hum = c and c:FindFirstChildOfClass(OBF({72,117,109,97,110,111,105,100}))
    if not hum then return end
    local walkOn = TG(OBF({87,97,108,107,83,112,100,69,110}), false)
    if walkOn and not walkWasOn then
        walkPrev = hum.WalkSpeed
        hum.WalkSpeed = OPV(OBF({87,97,108,107,83,112,100}), 24)
    elseif walkOn then
        hum.WalkSpeed = OPV(OBF({87,97,108,107,83,112,100}), 24)
    elseif not walkOn and walkWasOn then
        hum.WalkSpeed = walkPrev or hum.WalkSpeed
    end
    walkWasOn = walkOn
    local jumpOn = TG(OBF({74,117,109,112,69,110}), false)
    if jumpOn and not jumpWasOn then
        if hum.UseJumpPower then
            jumpBaseline = hum.JumpPower
        else
            local g = Workspace.Gravity > 0 and Workspace.Gravity or 196.2
            jumpBaseline = math.sqrt(2 * g * math.max(hum.JumpHeight, 0.1))
        end
        pcall(function() hum.UseJumpPower = true end)
        hum.JumpPower = jumpBaseline * OPV(OBF({74,117,109,112,80,111,119}), 1.5)
    elseif jumpOn then
        hum.JumpPower = (jumpBaseline or 50) * OPV(OBF({74,117,109,112,80,111,119}), 1.5)
    elseif jumpWasOn then
        pcall(function() hum.UseJumpPower = false end)
    end
    jumpWasOn = jumpOn
end
local humDiedConn
local function onCharacterAdded(c)
    walkWasOn, jumpWasOn = false, false
    walkPrev = nil
    jumpBaseline = nil
    isDead = false
    local hum = c:WaitForChild(OBF({72,117,109,97,110,111,105,100}), 5)
    if humDiedConn then humDiedConn:Disconnect() end
    if hum then
        humDiedConn = hum.Died:Connect(function()
            isDead = true
            pcall(function()
                local hrp = c:FindFirstChild(OBF({72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116}))
                local cam = Workspace.CurrentCamera
                if hrp and cam then
                    cam.CFrame = CFrame.new(cam.CFrame.Position, cam.CFrame.Position + hrp.CFrame.LookVector)
                end
            end)
        end)
    end
end
local charConn = LP.CharacterAdded:Connect(onCharacterAdded)
if LP.Character then onCharacterAdded(LP.Character) end
local moveConn = RunService.Heartbeat:Connect(function()
    local ok, err = pcall(applyMovement)
    if not ok then warn(OBF({91,84,117,98,98,121,46,119,114,108,100,93,32,109,111,118,101,109,101,110,116,32,101,114,114,111,114,58,32}) .. tostring(err)) end
end)
local infJumpConn = UserInputService.JumpRequest:Connect(function()
    if not TG(OBF({73,110,102,74,117,109,112}), false) then return end
    local c = LP.Character
    local hum = c and c:FindFirstChildOfClass(OBF({72,117,109,97,110,111,105,100}))
    if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)
local infJumpKeyConn = UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe or not TG(OBF({73,110,102,74,117,109,112}), false) then return end
    if input.KeyCode == Enum.KeyCode.Space then
        local c = LP.Character
        local hum = c and c:FindFirstChildOfClass(OBF({72,117,109,97,110,111,105,100}))
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
local savedAmb, savedOut, savedFog = Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.FogEnd
local savedClockTime = Lighting.ClockTime
local ccEffect = Instance.new(OBF({67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,102,102,101,99,116}))
ccEffect.Name = OBF({65,114,115,101,110,97,108,72,117,98,67,111,108,111,114,67,111,114,114,101,99,116,105,111,110})
ccEffect.Enabled = false
ccEffect.Parent = Lighting
local bloomEffect = Instance.new(OBF({66,108,111,111,109,69,102,102,101,99,116}))
bloomEffect.Name = OBF({65,114,115,101,110,97,108,72,117,98,66,108,111,111,109})
bloomEffect.Enabled = false
bloomEffect.Parent = Lighting
local worldConn = RunService.Heartbeat:Connect(function()
    if TG(OBF({70,117,108,108,66,114,105,103,104,116}), false) then
        Lighting.Ambient         = Color3.new(1,1,1)
        Lighting.OutdoorAmbient  = Color3.new(1,1,1)
    else
        local b = OPV(OBF({65,109,98,105,101,110,116,66,114,105,103,104,116}), 0)
        if b > 0 then
            local base = OPVCOLOR(OBF({65,109,98,105,101,110,116,67,111,108,111,114}), Color3.new(1, 1, 1))
            local amb = Color3.new(base.R * b, base.G * b, base.B * b)
            Lighting.Ambient, Lighting.OutdoorAmbient = amb, amb
        else
            Lighting.Ambient, Lighting.OutdoorAmbient = savedAmb, savedOut
        end
    end
    if TG(OBF({78,111,70,111,103}), false) then
        Lighting.FogEnd = 1e6
    else
        Lighting.FogEnd = savedFog
    end
    if TG(OBF({84,105,109,101,79,102,68,97,121,69,110}), false) then
        Lighting.ClockTime = OPV(OBF({84,105,109,101,79,102,68,97,121}), 14)
    else
        Lighting.ClockTime = savedClockTime
    end
    ccEffect.Enabled = TG(OBF({67,111,108,111,114,67,111,114,114,101,99,116,105,111,110,69,110}), false)
    if ccEffect.Enabled then
        ccEffect.Saturation = OPV(OBF({67,67,83,97,116,117,114,97,116,105,111,110}), 0)
        ccEffect.Contrast   = OPV(OBF({67,67,67,111,110,116,114,97,115,116}), 0)
        ccEffect.Brightness = OPV(OBF({67,67,66,114,105,103,104,116,110,101,115,115}), 0)
    end
    bloomEffect.Enabled = TG(OBF({66,108,111,111,109,69,110}), false)
    if bloomEffect.Enabled then
        bloomEffect.Intensity = OPV(OBF({66,108,111,111,109,73,110,116,101,110,115,105,116,121}), 1)
    end
    UserInputService.MouseDeltaSensitivity = OPV(OBF({77,111,117,115,101,83,101,110,115}), 1)
end)
local alreadyUnloaded = false
getgenv().ArsenalHub.Unload = function()
    if alreadyUnloaded then return end
    alreadyUnloaded = true
    pcall(function() RunService:UnbindFromRenderStep(RENDER_NAME) end)
    for _, c in ipairs(inputConns) do pcall(function() c:Disconnect() end) end
    pcall(function() moveConn:Disconnect() end)
    pcall(function() worldConn:Disconnect() end)
    pcall(function() infJumpConn:Disconnect() end)
    pcall(function() infJumpKeyConn:Disconnect() end)
    pcall(function() charConn:Disconnect() end)
    pcall(function() if humDiedConn then humDiedConn:Disconnect() end end)
    pcall(function() cAdd:Disconnect() end)
    pcall(function() cRem:Disconnect() end)
    pcall(function() fovCircle:Remove() end)
    for _, h in pairs(gunHighlights) do pcall(function() h:Destroy() end) end
    for _, l in pairs(crosshair) do pcall(function() l:Remove() end) end
    pcall(function()
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass(OBF({72,117,109,97,110,111,105,100}))
            if hum then
                if walkWasOn and walkPrev then hum.WalkSpeed = walkPrev end
                if jumpWasOn then pcall(function() hum.UseJumpPower = false end) end
            end
        end
    end)
    for p, _ in pairs(esp) do killEsp(p) end
    Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.FogEnd = savedAmb, savedOut, savedFog
    pcall(function() Lighting.ClockTime = savedClockTime end)
    pcall(function() ccEffect:Destroy() end)
    pcall(function() bloomEffect:Destroy() end)
    pcall(function() Cam.FieldOfView = 70 end)
    pcall(function() Cam.CameraType = Enum.CameraType.Custom end)
    pcall(function() UserInputService.MouseDeltaSensitivity = 1 end)
    pcall(function() Library:Unload() end)
    pcall(function()
        local gui = Library.ScreenGui or Library.GUI or Library.Holder or Library.Root or Library.Main
        if gui and gui.Destroy then gui:Destroy() end
    end)
    pcall(function()
        local containers = { game:GetService(OBF({67,111,114,101,71,117,105})) }
        local pg = LP:FindFirstChildOfClass(OBF({80,108,97,121,101,114,71,117,105}))
        if pg then table.insert(containers, pg) end
        for _, container in ipairs(containers) do
            for _, g in ipairs(container:GetChildren()) do
                if g:IsA(OBF({83,99,114,101,101,110,71,117,105})) then
                    local n = g.Name:lower()
                    if n:find(OBF({108,105,110,111,114,105,97})) or n:find(OBF({108,105,98,114,97,114,121})) or n:find(OBF({116,117,98,98,121})) then
                        pcall(function() g:Destroy() end)
                    end
                end
            end
        end
    end)
    getgenv().ArsenalHub = nil
end
Library.OnUnload = getgenv().ArsenalHub.Unload
pcall(function() Library:Notify(OBF({115,99,114,105,112,116,32,108,111,97,100,101,100}), 3) end)