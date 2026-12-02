-- =====================================================================
-- เรื่องโปร Hub | ProScript · 99 คืนในป่า (UI สมบูรณ์แบบ — PC & มือถือ 100%)
-- ช่องนี้เรื่องโปร | ดิสคอร์ด: https://discord.gg/vUx3GPDEQ6
-- อ้างอิงโครงสร้างและ RemoteEvents จริงจาก PlaceId 126509999114328
-- =====================================================================

if not game:IsLoaded() then
    pcall(function() game.Loaded:Wait() end)
end

-- Services
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local RS = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local Stats = game:GetService("Stats")
local HttpService = game:GetService("HttpService")
local ProximityPromptService = game:GetService("ProximityPromptService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera

local LOGO_URL = "https://i.postimg.cc/BQHJQMyH/loko-kemm-ng-P-re-xng-por-Hub-(1).png"
local DEFAULT_LOGO = "rbxassetid://10723414902"
local DISCORD_URL = "https://discord.gg/vUx3GPDEQ6"

-- กันรันซ้ำ: ปิด UI และระบบเก่าทั้งหมดก่อนเริ่มใหม่
pcall(function()
    local env = (getgenv and getgenv()) or _G
    if env.PROSCRIPT_99N_UI and env.PROSCRIPT_99N_UI.Shutdown then
        env.PROSCRIPT_99N_UI.Shutdown()
    end
end)

local function GetExternalGuiParent()
    local okHui, hui = pcall(function()
        if type(gethui) == "function" then return gethui() end
        return nil
    end)
    if okHui and hui then return hui end

    local okCore, coreRef = pcall(function()
        local probe = Instance.new("Folder")
        probe.Parent = CoreGui
        probe:Destroy()
        return CoreGui
    end)
    if okCore and coreRef then return coreRef end

    return PlayerGui
end

local TargetGuiParent = GetExternalGuiParent()

for _, oldName in ipairs({ "ProScriptHub", "ProScript_99Nights", "NAPHUB_99Nights" }) do
    pcall(function()
        local f = TargetGuiParent:FindFirstChild(oldName)
        if f then f:Destroy() end
    end)
    pcall(function()
        local f2 = PlayerGui:FindFirstChild(oldName)
        if f2 then f2:Destroy() end
    end)
end
if Lighting:FindFirstChild("ProScriptBlur") then
    Lighting.ProScriptBlur:Destroy()
end

----------------------------------------------------------------
-- ธีมสี & การตั้งค่า UI (สไตล์ UI สมบูรณ์แบบ เรื่องโปร Hub)
----------------------------------------------------------------
local ThemePresets = {
    ["เขียวมรกต-ดำ"] = {
        Background = Color3.fromRGB(11, 16, 13),
        Sidebar = Color3.fromRGB(15, 22, 18),
        ColumnBg = Color3.fromRGB(18, 27, 22),
        CardBg = Color3.fromRGB(24, 36, 29),
        CardHover = Color3.fromRGB(31, 47, 38),
        CardStroke = Color3.fromRGB(38, 64, 49),
        AccentLight = Color3.fromRGB(72, 232, 134),
        AccentDark = Color3.fromRGB(34, 197, 94),
        Stroke = Color3.fromRGB(48, 88, 63),
        TextPrimary = Color3.fromRGB(242, 252, 245),
        TextSecondary = Color3.fromRGB(166, 202, 178),
        DangerBg = Color3.fromRGB(64, 22, 28),
        DangerHover = Color3.fromRGB(220, 48, 60),
        DangerStroke = Color3.fromRGB(235, 75, 85),
        DangerIcon = Color3.fromRGB(255, 105, 115)
    },
    ["เขียวนีออน-ไซเบอร์"] = {
        Background = Color3.fromRGB(8, 13, 11),
        Sidebar = Color3.fromRGB(11, 19, 16),
        ColumnBg = Color3.fromRGB(14, 24, 20),
        CardBg = Color3.fromRGB(19, 33, 27),
        CardHover = Color3.fromRGB(25, 44, 36),
        CardStroke = Color3.fromRGB(32, 78, 56),
        AccentLight = Color3.fromRGB(0, 255, 157),
        AccentDark = Color3.fromRGB(0, 210, 125),
        Stroke = Color3.fromRGB(36, 115, 80),
        TextPrimary = Color3.fromRGB(240, 255, 248),
        TextSecondary = Color3.fromRGB(155, 215, 185),
        DangerBg = Color3.fromRGB(64, 22, 28),
        DangerHover = Color3.fromRGB(220, 48, 60),
        DangerStroke = Color3.fromRGB(235, 75, 85),
        DangerIcon = Color3.fromRGB(255, 105, 115)
    },
    ["ดำมินิมอล"] = {
        Background = Color3.fromRGB(12, 12, 14),
        Sidebar = Color3.fromRGB(17, 17, 20),
        ColumnBg = Color3.fromRGB(21, 21, 25),
        CardBg = Color3.fromRGB(28, 28, 33),
        CardHover = Color3.fromRGB(36, 36, 42),
        CardStroke = Color3.fromRGB(52, 52, 60),
        AccentLight = Color3.fromRGB(240, 240, 245),
        AccentDark = Color3.fromRGB(200, 205, 215),
        Stroke = Color3.fromRGB(68, 68, 78),
        TextPrimary = Color3.fromRGB(248, 248, 252),
        TextSecondary = Color3.fromRGB(175, 178, 188),
        DangerBg = Color3.fromRGB(64, 22, 28),
        DangerHover = Color3.fromRGB(220, 48, 60),
        DangerStroke = Color3.fromRGB(235, 75, 85),
        DangerIcon = Color3.fromRGB(255, 105, 115)
    },
    ["น้ำเงินมิดไนท์"] = {
        Background = Color3.fromRGB(10, 14, 24),
        Sidebar = Color3.fromRGB(14, 20, 34),
        ColumnBg = Color3.fromRGB(17, 25, 42),
        CardBg = Color3.fromRGB(23, 34, 56),
        CardHover = Color3.fromRGB(30, 44, 72),
        CardStroke = Color3.fromRGB(42, 64, 104),
        AccentLight = Color3.fromRGB(86, 180, 255),
        AccentDark = Color3.fromRGB(46, 138, 235),
        Stroke = Color3.fromRGB(54, 86, 138),
        TextPrimary = Color3.fromRGB(240, 247, 255),
        TextSecondary = Color3.fromRGB(165, 192, 228),
        DangerBg = Color3.fromRGB(64, 22, 28),
        DangerHover = Color3.fromRGB(220, 48, 60),
        DangerStroke = Color3.fromRGB(235, 75, 85),
        DangerIcon = Color3.fromRGB(255, 105, 115)
    },
    ["ม่วงอเมทิสต์"] = {
        Background = Color3.fromRGB(16, 11, 24),
        Sidebar = Color3.fromRGB(22, 16, 33),
        ColumnBg = Color3.fromRGB(27, 20, 41),
        CardBg = Color3.fromRGB(36, 27, 54),
        CardHover = Color3.fromRGB(46, 35, 68),
        CardStroke = Color3.fromRGB(68, 50, 102),
        AccentLight = Color3.fromRGB(192, 132, 252),
        AccentDark = Color3.fromRGB(152, 85, 235),
        Stroke = Color3.fromRGB(88, 64, 132),
        TextPrimary = Color3.fromRGB(248, 242, 255),
        TextSecondary = Color3.fromRGB(195, 172, 224),
        DangerBg = Color3.fromRGB(64, 22, 28),
        DangerHover = Color3.fromRGB(220, 48, 60),
        DangerStroke = Color3.fromRGB(235, 75, 85),
        DangerIcon = Color3.fromRGB(255, 105, 115)
    }
}

local Theme = {}
for k, v in pairs(ThemePresets["เขียวมรกต-ดำ"]) do Theme[k] = v end

local ESPColorPresets = {
    {Name = "เขียว", Color = Color3.fromRGB(62, 235, 130)},
    {Name = "เหลือง", Color = Color3.fromRGB(255, 215, 65)},
    {Name = "แดง", Color = Color3.fromRGB(255, 70, 80)},
    {Name = "ฟ้า", Color = Color3.fromRGB(55, 195, 255)},
    {Name = "ม่วง", Color = Color3.fromRGB(185, 105, 255)},
    {Name = "ชมพู", Color = Color3.fromRGB(255, 105, 195)},
    {Name = "ส้ม", Color = Color3.fromRGB(255, 145, 50)},
    {Name = "ขาว", Color = Color3.fromRGB(255, 255, 255)}
}

local Typography = {
    FontHeading = Enum.Font.GothamBlack,
    FontBold = Enum.Font.GothamBold,
    FontMedium = Enum.Font.GothamMedium,
    TitleSize = 16,
    SubTitleSize = 11,
    SectionHeader = 14,
    TabText = 13,
    ItemTitle = 13,
    ItemDesc = 11,
    ControlText = 12,
    ProfileTitle = 13,
    ProfileSub = 11
}

local SmoothInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local FastInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

local function Tween(instance, info, properties)
    local tween = TweenService:Create(instance, info, properties)
    tween:Play()
    return tween
end

local alive = true
local conns = {}
local function track(c) conns[#conns + 1] = c; return c end

local function safe(cb, ...)
    if not cb then return end
    local ok, err = pcall(cb, ...)
    if not ok then warn("[เรื่องโปร Hub | ProScript] " .. tostring(err)) end
end

----------------------------------------------------------------
-- ตัวแปรสถานะของฟีเจอร์ทั้งหมด (แมพ 99 คืนในป่า + UI & ESP)
----------------------------------------------------------------
local S = {
    -- การเคลื่อนไหว & แสง
    walk = 16, jump = 50, infJump = false, fly = false, flySpeed = 1, noclip = false,
    antiRagdoll = false, clickTP = false,
    noFog = false, bright = false, dayLock = false, unlockZoom = false,
    autoHeal = false, healPct = 60,
    spectatePlayer = false, followPlayer = false,

    -- ฟาร์ม & ต่อสู้
    autoChop = false, chopTP = false, autoCook = false,
    chopDist = 150, chopMaxHits = 30, explore = false, exploreMax = 1000,
    autoCoin = false, autoFlower = false, instantInteract = false,
    kill = false, killRange = 100, killTP = false,

    -- อัตโนมัติ & โหมดพิเศษ
    noHunger = false, autoEat = false, eatPct = 50, autoFuel = false, fuelEvery = 20, antiAFK = true,
    chopInfected = false, foodChoice = nil,
    warpLow = false, warpHP = 30, warpNight = false,
    buildCount = 12, buildRadius = 12,
    god = true, plantRadius = 22, plantCount = 12,
    crystal = false, infectedHL = false, autoKid = false, autoLoadMap = false,
    autoTame = false, stunDeer = false, temple = false,

    -- เพิ่มเติม & มองทะลุ
    easyFish = false, chestHL = false, fastOpen = false, lag = false, disable3D = false,
    playerESP = false, espBox = true, espTracer = false, espName = true, espHealth = true, espChams = true,
    espColor = Color3.fromRGB(62, 235, 130),

    -- ตั้งค่า UI
    uiTheme = "เขียวมรกต-ดำ",
    uiFontScale = 100,
    uiTransparency = 0.04,
    uiBlur = false,
}

local function sleepWhile(flagKey, t)
    local e = 0
    while alive and S[flagKey] and e < t do task.wait(0.1); e += 0.1 end
end
local function loopWhile(flagKey, interval, fn)
    task.spawn(function()
        while alive and S[flagKey] do
            local ok, err = pcall(fn)
            if not ok then warn("[เรื่องโปร Hub | ProScript] " .. tostring(err)) end
            sleepWhile(flagKey, interval)
        end
    end)
end

----------------------------------------------------------------
-- สร้าง External UI.ScreenGui + Blur + Toast + Floating Toggle Button
----------------------------------------------------------------
local UI, G = {}, {}

UI.BlurEffect = Instance.new("BlurEffect")
UI.BlurEffect.Name = "ProScriptBlur"
UI.BlurEffect.Size = 12
UI.BlurEffect.Enabled = S.uiBlur
UI.BlurEffect.Parent = Lighting

UI.ScreenGui = Instance.new("ScreenGui")
UI.ScreenGui.Name = "ProScriptHub"
UI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
UI.ScreenGui.DisplayOrder = 999999999
UI.ScreenGui.ResetOnSpawn = false
UI.ScreenGui.IgnoreGuiInset = true

pcall(function()
    if syn and syn.protect_gui then syn.protect_gui(UI.ScreenGui) end
end)
UI.ScreenGui.Parent = TargetGuiParent

UI.TransparentFrames = { Main = {}, Sub = {}, Cards = {} }
UI.ThemeListeners = {}
function UI.OnThemeChanged(fn) table.insert(UI.ThemeListeners, fn) end

local RegisteredTexts = {}
function UI.RegisterText(label, baseSize)
    label.TextSize = baseSize
    table.insert(RegisteredTexts, {Instance = label, BaseSize = baseSize})
end

function UI.ApplyFontScale(scalePercent)
    S.uiFontScale = scalePercent
    local mult = scalePercent / 100
    for _, item in ipairs(RegisteredTexts) do
        if item.Instance and item.Instance.Parent then
            item.Instance.TextSize = math.clamp(math.floor(item.BaseSize * mult + 0.5), 10, 26)
        end
    end
end

function UI.ApplyTransparency(val)
    S.uiTransparency = val
    local subTrans = math.clamp(val * 0.85, 0, 0.88)
    local cardTrans = math.clamp(val * 0.65, 0, 0.82)
    for _, f in ipairs(UI.TransparentFrames.Main) do Tween(f, FastInfo, {BackgroundTransparency = val}) end
    for _, f in ipairs(UI.TransparentFrames.Sub) do Tween(f, FastInfo, {BackgroundTransparency = subTrans}) end
    for _, f in ipairs(UI.TransparentFrames.Cards) do Tween(f, FastInfo, {BackgroundTransparency = cardTrans}) end
end

local function MakeDraggable(handle, targetFrame, onTapCallback)
    local dragging, activeInput = false, nil
    local dragStart, startPos, movedDistance = nil, nil, 0

    track(handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            activeInput = input
            dragStart = input.Position
            startPos = targetFrame.Position
            movedDistance = 0
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End and activeInput == input then
                    dragging = false
                    activeInput = nil
                    if onTapCallback and movedDistance < 10 then onTapCallback() end
                end
            end)
        end
    end))

    track(UserInputService.InputChanged:Connect(function(input)
        if dragging and input == activeInput then
            local delta = input.Position - dragStart
            movedDistance = delta.Magnitude
            targetFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end))
end

-- Toast Notification System
local ToastHolder = Instance.new("Frame")
ToastHolder.Name = "ToastHolder"
ToastHolder.Parent = UI.ScreenGui
ToastHolder.AnchorPoint = Vector2.new(1, 1)
ToastHolder.BackgroundTransparency = 1
ToastHolder.Position = UDim2.new(1, -18, 1, -18)
ToastHolder.Size = UDim2.new(0, 290, 0, 180)
ToastHolder.ZIndex = 250

local ToastList = Instance.new("UIListLayout")
ToastList.Parent = ToastHolder
ToastList.HorizontalAlignment = Enum.HorizontalAlignment.Right
ToastList.VerticalAlignment = Enum.VerticalAlignment.Bottom
ToastList.Padding = UDim.new(0, 8)

function UI.ShowToast(titleMsg, descMsg)
    if not UI.ScreenGui.Parent then return end
    local ToastCard = Instance.new("Frame")
    ToastCard.Parent = ToastHolder
    ToastCard.BackgroundColor3 = Theme.Sidebar
    ToastCard.BackgroundTransparency = 0.05
    ToastCard.Size = UDim2.new(1, 0, 0, descMsg and 52 or 38)
    ToastCard.ClipsDescendants = true
    ToastCard.ZIndex = 251
    local TC = Instance.new("UICorner"); TC.CornerRadius = UDim.new(0, 10); TC.Parent = ToastCard
    local TS = Instance.new("UIStroke"); TS.Color = Theme.AccentLight; TS.Thickness = 1.4; TS.Transparency = 0.15; TS.Parent = ToastCard
    local Strip = Instance.new("Frame"); Strip.Parent = ToastCard; Strip.BackgroundColor3 = Theme.AccentLight; Strip.BorderSizePixel = 0; Strip.Size = UDim2.new(0, 4, 1, 0); Strip.ZIndex = 252

    local TTitle = Instance.new("TextLabel")
    TTitle.Parent = ToastCard; TTitle.BackgroundTransparency = 1; TTitle.Position = UDim2.new(0, 14, 0, descMsg and 6 or 9)
    TTitle.Size = UDim2.new(1, -22, 0, 18); TTitle.Font = Typography.FontBold; TTitle.Text = tostring(titleMsg)
    TTitle.TextColor3 = Theme.AccentLight; TTitle.TextSize = 12; TTitle.TextXAlignment = Enum.TextXAlignment.Left
    TTitle.TextTruncate = Enum.TextTruncate.AtEnd; TTitle.ZIndex = 252

    local TDesc
    if descMsg then
        TDesc = Instance.new("TextLabel")
        TDesc.Parent = ToastCard; TDesc.BackgroundTransparency = 1; TDesc.Position = UDim2.new(0, 14, 0, 25)
        TDesc.Size = UDim2.new(1, -22, 0, 18); TDesc.Font = Typography.FontMedium; TDesc.Text = tostring(descMsg)
        TDesc.TextColor3 = Theme.TextPrimary; TDesc.TextSize = 11; TDesc.TextXAlignment = Enum.TextXAlignment.Left
        TDesc.TextTruncate = Enum.TextTruncate.AtEnd; TDesc.ZIndex = 252
    end

    local Bar = Instance.new("Frame")
    Bar.Parent = ToastCard; Bar.BackgroundColor3 = Theme.AccentDark; Bar.BorderSizePixel = 0; Bar.Position = UDim2.new(0, 0, 1, -2); Bar.Size = UDim2.new(1, 0, 0, 2); Bar.ZIndex = 253
    Tween(Bar, TweenInfo.new(2.3, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 0, 2)})
    task.delay(2.35, function()
        if ToastCard and ToastCard.Parent then
            Tween(ToastCard, FastInfo, {BackgroundTransparency = 1})
            Tween(TS, FastInfo, {Transparency = 1})
            Tween(TTitle, FastInfo, {TextTransparency = 1})
            if TDesc then Tween(TDesc, FastInfo, {TextTransparency = 1}) end
            task.delay(0.16, function() if ToastCard then ToastCard:Destroy() end end)
        end
    end)
end

function UI.notify(msg)
    UI.ShowToast("เรื่องโปร Hub | ProScript", tostring(msg))
end

-- Floating Toggle Button
UI.DefaultOpenBtnPos = UDim2.new(0.28, 0, 0.08, 0)
UI.OpenButton = Instance.new("TextButton")
UI.OpenButton.Name = "OpenButton"; UI.OpenButton.Parent = UI.ScreenGui
UI.OpenButton.AnchorPoint = Vector2.new(0.5, 0.5); UI.OpenButton.BackgroundColor3 = Theme.Background
UI.OpenButton.BackgroundTransparency = 0.03; UI.OpenButton.Position = UI.DefaultOpenBtnPos
UI.OpenButton.Size = UDim2.new(0, 56, 0, 56); UI.OpenButton.AutoButtonColor = false; UI.OpenButton.Text = ""; UI.OpenButton.ZIndex = 200
local OC = Instance.new("UICorner"); OC.CornerRadius = UDim.new(1, 0); OC.Parent = UI.OpenButton
local OS = Instance.new("UIStroke"); OS.Color = Theme.AccentLight; OS.Thickness = 2.2; OS.Transparency = 0.08; OS.Parent = UI.OpenButton

local OpenLogo = Instance.new("ImageLabel")
OpenLogo.Parent = UI.OpenButton; OpenLogo.BackgroundTransparency = 1; OpenLogo.Position = UDim2.new(0, 4, 0, 4)
OpenLogo.Size = UDim2.new(1, -8, 1, -8); OpenLogo.Image = DEFAULT_LOGO; OpenLogo.ScaleType = Enum.ScaleType.Fit; OpenLogo.ZIndex = 201
local OLC = Instance.new("UICorner"); OLC.CornerRadius = UDim.new(1, 0); OLC.Parent = OpenLogo

local OpenStatusDot = Instance.new("Frame")
OpenStatusDot.Parent = UI.OpenButton; OpenStatusDot.BackgroundColor3 = Theme.AccentLight
OpenStatusDot.Position = UDim2.new(1, -14, 1, -14); OpenStatusDot.Size = UDim2.new(0, 12, 0, 12); OpenStatusDot.ZIndex = 202
local ODC = Instance.new("UICorner"); ODC.CornerRadius = UDim.new(1, 0); ODC.Parent = OpenStatusDot
local ODS = Instance.new("UIStroke"); ODS.Color = Theme.Background; ODS.Thickness = 2; ODS.Parent = OpenStatusDot

-- Main Window Frame
UI.DefaultW, UI.DefaultH = 760, 465
local MinW, MinH = 560, 340
local MaxW, MaxH = 980, 620

UI.MainFrame = Instance.new("Frame")
UI.MainFrame.Name = "MainFrame"; UI.MainFrame.Parent = UI.ScreenGui
UI.MainFrame.BackgroundColor3 = Theme.Background; UI.MainFrame.BackgroundTransparency = S.uiTransparency
UI.MainFrame.BorderSizePixel = 0; UI.MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
UI.MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0); UI.MainFrame.Size = UDim2.new(0, UI.DefaultW, 0, UI.DefaultH)
UI.MainFrame.ClipsDescendants = true; UI.MainFrame.Visible = true; UI.MainFrame.Active = true; UI.MainFrame.ZIndex = 100
table.insert(UI.TransparentFrames.Main, UI.MainFrame)

local MainGrad = Instance.new("UIGradient")
MainGrad.Rotation = 135
MainGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.65, Color3.fromRGB(238, 246, 241)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(218, 238, 226))
})
MainGrad.Parent = UI.MainFrame

UI.MainScale = Instance.new("UIScale"); UI.MainScale.Parent = UI.MainFrame
local function GetResponsiveBaseScale()
    local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
    if vp.Y < 430 then return math.clamp(vp.Y / 500, 0.72, 1)
    elseif vp.Y < 550 then return math.clamp(vp.Y / 525, 0.82, 1) end
    return 1
end
local BaseScale = GetResponsiveBaseScale()
UI.MainScale.Scale = BaseScale
track(Camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
    BaseScale = GetResponsiveBaseScale()
    if UI.MainFrame.Visible then UI.MainScale.Scale = BaseScale end
end))

local MC = Instance.new("UICorner"); MC.CornerRadius = UDim.new(0, 15); MC.Parent = UI.MainFrame
local MS = Instance.new("UIStroke"); MS.Color = Theme.Stroke; MS.Thickness = 1.8; MS.Transparency = 0.12; MS.Parent = UI.MainFrame

UI.isWindowOpen, UI.isMinimized = true, false
function UI.SetWindowVisible(state)
    UI.isWindowOpen = state
    BaseScale = GetResponsiveBaseScale()
    if state then
        UI.MainFrame.Visible = true
        UI.MainScale.Scale = BaseScale * 0.92
        Tween(UI.MainScale, SmoothInfo, {Scale = BaseScale})
        Tween(UI.OpenButton, FastInfo, {Size = UDim2.new(0, 56, 0, 56)})
        Tween(OpenStatusDot, FastInfo, {BackgroundColor3 = Theme.AccentLight})
        if S.uiBlur and not UI.isMinimized then UI.BlurEffect.Enabled = true; Tween(UI.BlurEffect, SmoothInfo, {Size = 12}) end
    else
        Tween(UI.MainScale, FastInfo, {Scale = BaseScale * 0.92})
        Tween(UI.OpenButton, FastInfo, {Size = UDim2.new(0, 50, 0, 50)})
        Tween(OpenStatusDot, FastInfo, {BackgroundColor3 = Theme.DangerHover})
        if S.uiBlur then
            Tween(UI.BlurEffect, FastInfo, {Size = 0})
            task.delay(0.16, function() if not UI.isWindowOpen then UI.BlurEffect.Enabled = false end end)
        end
        task.delay(0.15, function() if not UI.isWindowOpen then UI.MainFrame.Visible = false end end)
    end
end

MakeDraggable(UI.OpenButton, UI.OpenButton, function() UI.SetWindowVisible(not UI.isWindowOpen) end)

-- Top Header Bar
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"; TopBar.Parent = UI.MainFrame; TopBar.BackgroundColor3 = Theme.Sidebar
TopBar.BackgroundTransparency = S.uiTransparency * 0.85; TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 58); TopBar.Active = true
table.insert(UI.TransparentFrames.Sub, TopBar)
local TopC = Instance.new("UICorner"); TopC.CornerRadius = UDim.new(0, 15); TopC.Parent = TopBar

UI.TopFix = Instance.new("Frame"); UI.TopFix.Parent = TopBar; UI.TopFix.BackgroundColor3 = Theme.Sidebar
UI.TopFix.BackgroundTransparency = S.uiTransparency * 0.85; UI.TopFix.BorderSizePixel = 0
UI.TopFix.Position = UDim2.new(0, 0, 1, -15); UI.TopFix.Size = UDim2.new(1, 0, 0, 15)
table.insert(UI.TransparentFrames.Sub, UI.TopFix)

UI.TopDivider = Instance.new("Frame"); UI.TopDivider.Parent = TopBar; UI.TopDivider.BackgroundColor3 = Theme.AccentLight
UI.TopDivider.BackgroundTransparency = 0.25; UI.TopDivider.BorderSizePixel = 0
UI.TopDivider.Position = UDim2.new(0, 0, 1, -2); UI.TopDivider.Size = UDim2.new(1, 0, 0, 2)

MakeDraggable(TopBar, UI.MainFrame)
MakeDraggable(UI.MainFrame, UI.MainFrame)

local HeaderLogo = Instance.new("ImageLabel"); HeaderLogo.Parent = TopBar; HeaderLogo.BackgroundColor3 = Theme.CardBg
HeaderLogo.Position = UDim2.new(0, 14, 0.5, -20); HeaderLogo.Size = UDim2.new(0, 40, 0, 40); HeaderLogo.Image = DEFAULT_LOGO
local HLC = Instance.new("UICorner"); HLC.CornerRadius = UDim.new(1, 0); HLC.Parent = HeaderLogo
local HLS = Instance.new("UIStroke"); HLS.Color = Theme.AccentLight; HLS.Thickness = 1.6; HLS.Parent = HeaderLogo

task.spawn(function()
    pcall(function()
        local getAsset = getcustomasset or getsynasset
        if type(getAsset) == "function" and type(writefile) == "function" and type(isfile) == "function" then
            local fileName = "ProScript_Logo_99N_V4.png"
            if not isfile(fileName) then
                local req = (syn and syn.request) or http_request or request
                local imgData
                if type(req) == "function" then
                    local r = req({ Url = LOGO_URL, Method = "GET" })
                    if r and r.Body then imgData = r.Body end
                else
                    imgData = game:HttpGet(LOGO_URL)
                end
                if imgData and #imgData > 100 then writefile(fileName, imgData) end
            end
            if isfile(fileName) then
                local customId = getAsset(fileName)
                if customId then OpenLogo.Image = customId; HeaderLogo.Image = customId end
            end
        end
    end)
end)

local TitleRow = Instance.new("Frame"); TitleRow.Parent = TopBar; TitleRow.BackgroundTransparency = 1
TitleRow.Position = UDim2.new(0, 64, 0, 8); TitleRow.Size = UDim2.new(1, -295, 0, 22)
local TitleLayout = Instance.new("UIListLayout"); TitleLayout.Parent = TitleRow
TitleLayout.FillDirection = Enum.FillDirection.Horizontal; TitleLayout.VerticalAlignment = Enum.VerticalAlignment.Center; TitleLayout.Padding = UDim.new(0, 8)

local TitleLabel = Instance.new("TextLabel"); TitleLabel.Parent = TitleRow; TitleLabel.BackgroundTransparency = 1
TitleLabel.AutomaticSize = Enum.AutomaticSize.X; TitleLabel.Size = UDim2.new(0, 0, 1, 0)
TitleLabel.Font = Typography.FontHeading; TitleLabel.Text = "เรื่องโปร Hub | ProScript"; TitleLabel.TextColor3 = Theme.TextPrimary
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(TitleLabel, Typography.TitleSize)

local VerBadge = Instance.new("Frame"); VerBadge.Parent = TitleRow; VerBadge.BackgroundColor3 = Theme.AccentDark; VerBadge.Size = UDim2.new(0, 82, 0, 18)
local VC = Instance.new("UICorner"); VC.CornerRadius = UDim.new(1, 0); VC.Parent = VerBadge
local VerText = Instance.new("TextLabel"); VerText.Parent = VerBadge; VerText.BackgroundTransparency = 1; VerText.Size = UDim2.new(1, 0, 1, 0)
VerText.Font = Typography.FontHeading; VerText.Text = "99 คืนในป่า"; VerText.TextColor3 = Theme.Background; VerText.TextSize = 10

local CreditButton = Instance.new("TextButton"); CreditButton.Parent = TopBar; CreditButton.BackgroundTransparency = 1
CreditButton.Position = UDim2.new(0, 64, 0, 32); CreditButton.Size = UDim2.new(1, -295, 0, 18)
CreditButton.Font = Typography.FontMedium; CreditButton.Text = "ช่องนี้เรื่องโปร | ดิสคอร์ด: " .. DISCORD_URL
CreditButton.TextColor3 = Theme.AccentLight; CreditButton.TextXAlignment = Enum.TextXAlignment.Left; CreditButton.TextTruncate = Enum.TextTruncate.AtEnd
UI.RegisterText(CreditButton, Typography.SubTitleSize)
CreditButton.MouseButton1Click:Connect(function()
    pcall(function()
        local clip = (type(setclipboard) == "function" and setclipboard) or (type(toclipboard) == "function" and toclipboard)
        if clip then clip(DISCORD_URL); UI.ShowToast("คัดลอกลิงก์ดิสคอร์ดแล้ว!", DISCORD_URL)
        else UI.ShowToast("ดิสคอร์ด", DISCORD_URL) end
    end)
end)

local TelemetryPill = Instance.new("Frame"); TelemetryPill.Name = "TelemetryPill"; TelemetryPill.Parent = TopBar
TelemetryPill.AnchorPoint = Vector2.new(1, 0.5); TelemetryPill.BackgroundColor3 = Theme.CardBg; TelemetryPill.BackgroundTransparency = 0.1
TelemetryPill.Position = UDim2.new(1, -98, 0.5, 0); TelemetryPill.Size = UDim2.new(0, 128, 0, 28)
local TeleC = Instance.new("UICorner"); TeleC.CornerRadius = UDim.new(0, 8); TeleC.Parent = TelemetryPill
local TeleS = Instance.new("UIStroke"); TeleS.Color = Theme.CardStroke; TeleS.Thickness = 1; TeleS.Parent = TelemetryPill
UI.TeleLabel = Instance.new("TextLabel"); UI.TeleLabel.Parent = TelemetryPill; UI.TeleLabel.BackgroundTransparency = 1
UI.TeleLabel.Size = UDim2.new(1, 0, 1, 0); UI.TeleLabel.Font = Typography.FontBold; UI.TeleLabel.Text = "60 FPS • 45 ms"
UI.TeleLabel.TextColor3 = Theme.AccentLight; UI.TeleLabel.TextSize = 11

local MinimizeButton = Instance.new("TextButton"); MinimizeButton.Name = "MinimizeButton"; MinimizeButton.Parent = TopBar
MinimizeButton.BackgroundColor3 = Theme.CardBg; MinimizeButton.BackgroundTransparency = 0.1
MinimizeButton.Position = UDim2.new(1, -90, 0.5, -17); MinimizeButton.Size = UDim2.new(0, 34, 0, 34)
MinimizeButton.AutoButtonColor = false; MinimizeButton.Text = ""
local MinC = Instance.new("UICorner"); MinC.CornerRadius = UDim.new(0, 9); MinC.Parent = MinimizeButton
local MinS = Instance.new("UIStroke"); MinS.Color = Theme.Stroke; MinS.Thickness = 1.2; MinS.Transparency = 0.25; MinS.Parent = MinimizeButton
local MinBarH = Instance.new("Frame"); MinBarH.Parent = MinimizeButton; MinBarH.AnchorPoint = Vector2.new(0.5, 0.5)
MinBarH.BackgroundColor3 = Theme.TextPrimary; MinBarH.BorderSizePixel = 0; MinBarH.Position = UDim2.new(0.5, 0, 0.5, 0); MinBarH.Size = UDim2.new(0, 14, 0, 2.5)
UI.MinBarV = Instance.new("Frame"); UI.MinBarV.Parent = MinimizeButton; UI.MinBarV.AnchorPoint = Vector2.new(0.5, 0.5)
UI.MinBarV.BackgroundColor3 = Theme.TextPrimary; UI.MinBarV.BorderSizePixel = 0; UI.MinBarV.Position = UDim2.new(0.5, 0, 0.5, 0); UI.MinBarV.Size = UDim2.new(0, 2.5, 0, 0); UI.MinBarV.Visible = false

local CloseButton = Instance.new("TextButton"); CloseButton.Name = "CloseButton"; CloseButton.Parent = TopBar
CloseButton.BackgroundColor3 = Theme.DangerBg; CloseButton.BackgroundTransparency = 0.08
CloseButton.Position = UDim2.new(1, -48, 0.5, -17); CloseButton.Size = UDim2.new(0, 34, 0, 34)
CloseButton.AutoButtonColor = false; CloseButton.Text = ""
local CloseC = Instance.new("UICorner"); CloseC.CornerRadius = UDim.new(0, 9); CloseC.Parent = CloseButton
local CloseS = Instance.new("UIStroke"); CloseS.Color = Theme.DangerStroke; CloseS.Thickness = 1.3; CloseS.Transparency = 0.15; CloseS.Parent = CloseButton
local X1 = Instance.new("Frame"); X1.Parent = CloseButton; X1.AnchorPoint = Vector2.new(0.5, 0.5); X1.BackgroundColor3 = Theme.DangerIcon; X1.BorderSizePixel = 0; X1.Position = UDim2.new(0.5, 0, 0.5, 0); X1.Size = UDim2.new(0, 16, 0, 2.5); X1.Rotation = 45
local X2 = Instance.new("Frame"); X2.Parent = CloseButton; X2.AnchorPoint = Vector2.new(0.5, 0.5); X2.BackgroundColor3 = Theme.DangerIcon; X2.BorderSizePixel = 0; X2.Position = UDim2.new(0.5, 0, 0.5, 0); X2.Size = UDim2.new(0, 16, 0, 2.5); X2.Rotation = -45

UI.BodyFrame = Instance.new("Frame"); UI.BodyFrame.Name = "BodyFrame"; UI.BodyFrame.Parent = UI.MainFrame
UI.BodyFrame.BackgroundTransparency = 1; UI.BodyFrame.Position = UDim2.new(0, 0, 0, 58); UI.BodyFrame.Size = UDim2.new(1, 0, 1, -58)

UI.ResizeHandle = Instance.new("TextButton"); UI.ResizeHandle.Name = "ResizeHandle"; UI.ResizeHandle.Parent = UI.MainFrame
UI.ResizeHandle.BackgroundTransparency = 1; UI.ResizeHandle.Position = UDim2.new(1, -26, 1, -26); UI.ResizeHandle.Size = UDim2.new(0, 26, 0, 26)
UI.ResizeHandle.AutoButtonColor = false; UI.ResizeHandle.Text = ""; UI.ResizeHandle.ZIndex = 115
local RG1 = Instance.new("Frame"); RG1.Parent = UI.ResizeHandle; RG1.AnchorPoint = Vector2.new(0.5, 0.5); RG1.BackgroundColor3 = Theme.AccentLight; RG1.BorderSizePixel = 0; RG1.Position = UDim2.new(0.58, 0, 0.58, 0); RG1.Rotation = -45; RG1.Size = UDim2.new(0, 13, 0, 2)
local RG2 = Instance.new("Frame"); RG2.Parent = UI.ResizeHandle; RG2.AnchorPoint = Vector2.new(0.5, 0.5); RG2.BackgroundColor3 = Theme.AccentLight; RG2.BorderSizePixel = 0; RG2.Position = UDim2.new(0.74, 0, 0.74, 0); RG2.Rotation = -45; RG2.Size = UDim2.new(0, 7, 0, 2)

UI.savedSize = UDim2.new(0, UI.DefaultW, 0, UI.DefaultH)
MinimizeButton.MouseButton1Click:Connect(function()
    UI.isMinimized = not UI.isMinimized
    if UI.isMinimized then
        UI.savedSize = UI.MainFrame.Size
        UI.BodyFrame.Visible = false; UI.ResizeHandle.Visible = false; UI.TopDivider.Visible = false; UI.TopFix.Visible = false
        UI.MinBarV.Visible = true; Tween(UI.MinBarV, FastInfo, {Size = UDim2.new(0, 2.5, 0, 14)})
        Tween(UI.MainFrame, SmoothInfo, {Size = UDim2.new(0, UI.savedSize.X.Offset, 0, 58)})
        if S.uiBlur then Tween(UI.BlurEffect, FastInfo, {Size = 0}) end
    else
        Tween(UI.MinBarV, FastInfo, {Size = UDim2.new(0, 2.5, 0, 0)})
        task.delay(0.12, function() if not UI.isMinimized then UI.MinBarV.Visible = false end end)
        UI.TopDivider.Visible = true; UI.TopFix.Visible = true
        Tween(UI.MainFrame, SmoothInfo, {Size = UI.savedSize})
        if S.uiBlur then UI.BlurEffect.Enabled = true; Tween(UI.BlurEffect, SmoothInfo, {Size = 12}) end
        task.delay(0.12, function() if not UI.isMinimized then UI.BodyFrame.Visible = true; UI.ResizeHandle.Visible = true end end)
    end
end)
CloseButton.MouseButton1Click:Connect(function() UI.SetWindowVisible(false) end)

do
    local isResizing, resizeInput, resizeStart, initialSize = false, nil, nil, nil
    track(UI.ResizeHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isResizing = true; resizeInput = input; resizeStart = input.Position; initialSize = UI.MainFrame.Size
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End and resizeInput == input then isResizing = false; resizeInput = nil end
            end)
        end
    end))
    track(UserInputService.InputChanged:Connect(function(input)
        if input == resizeInput and isResizing and not UI.isMinimized then
            local delta = input.Position - resizeStart
            local scaleDiv = UI.MainScale.Scale > 0 and UI.MainScale.Scale or 1
            local newW = math.clamp(initialSize.X.Offset + (delta.X / scaleDiv), MinW, MaxW)
            local newH = math.clamp(initialSize.Y.Offset + (delta.Y / scaleDiv), MinH, MaxH)
            UI.MainFrame.Size = UDim2.new(0, newW, 0, newH)
            UI.savedSize = UI.MainFrame.Size
        end
    end))
end

-- Sidebar + Search + Profile
local Sidebar = Instance.new("Frame"); Sidebar.Name = "Sidebar"; Sidebar.Parent = UI.BodyFrame
Sidebar.BackgroundColor3 = Theme.Sidebar; Sidebar.BackgroundTransparency = S.uiTransparency * 0.85; Sidebar.BorderSizePixel = 0
Sidebar.Position = UDim2.new(0, 10, 0, 10); Sidebar.Size = UDim2.new(0, 182, 1, -20)
table.insert(UI.TransparentFrames.Sub, Sidebar)
local SBC = Instance.new("UICorner"); SBC.CornerRadius = UDim.new(0, 12); SBC.Parent = Sidebar
local SBS = Instance.new("UIStroke"); SBS.Color = Theme.Stroke; SBS.Thickness = 1.1; SBS.Transparency = 0.28; SBS.Parent = Sidebar

local SearchBoxFrame = Instance.new("Frame"); SearchBoxFrame.Parent = Sidebar; SearchBoxFrame.BackgroundColor3 = Theme.CardBg
SearchBoxFrame.BackgroundTransparency = 0.1; SearchBoxFrame.Position = UDim2.new(0, 8, 0, 8); SearchBoxFrame.Size = UDim2.new(1, -16, 0, 30)
local SC = Instance.new("UICorner"); SC.CornerRadius = UDim.new(0, 8); SC.Parent = SearchBoxFrame
local SS = Instance.new("UIStroke"); SS.Color = Theme.CardStroke; SS.Thickness = 1; SS.Parent = SearchBoxFrame

local SearchInput = Instance.new("TextBox"); SearchInput.Parent = SearchBoxFrame; SearchInput.BackgroundTransparency = 1
SearchInput.Position = UDim2.new(0, 10, 0, 0); SearchInput.Size = UDim2.new(1, -20, 1, 0); SearchInput.Font = Typography.FontMedium
SearchInput.PlaceholderText = "ค้นหาฟังก์ชัน..."; SearchInput.PlaceholderColor3 = Theme.TextSecondary
SearchInput.Text = ""; SearchInput.TextColor3 = Theme.TextPrimary; SearchInput.TextSize = 11
SearchInput.TextXAlignment = Enum.TextXAlignment.Left; SearchInput.ClearTextOnFocus = false

local SidebarScroll = Instance.new("ScrollingFrame"); SidebarScroll.Parent = Sidebar; SidebarScroll.Active = true
SidebarScroll.BackgroundTransparency = 1; SidebarScroll.BorderSizePixel = 0; SidebarScroll.Position = UDim2.new(0, 8, 0, 44)
SidebarScroll.Size = UDim2.new(1, -16, 1, -104); SidebarScroll.CanvasSize = UDim2.new(0, 0, 0, 340)
SidebarScroll.ScrollBarThickness = 2; SidebarScroll.ScrollBarImageColor3 = Theme.AccentLight
local SidebarLayout = Instance.new("UIListLayout"); SidebarLayout.Parent = SidebarScroll
SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder; SidebarLayout.Padding = UDim.new(0, 5)
SidebarLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    SidebarScroll.CanvasSize = UDim2.new(0, 0, 0, SidebarLayout.AbsoluteContentSize.Y + 12)
end)

local ProfileFrame = Instance.new("Frame"); ProfileFrame.Parent = Sidebar; ProfileFrame.BackgroundColor3 = Theme.CardBg
ProfileFrame.BackgroundTransparency = S.uiTransparency * 0.65; ProfileFrame.Position = UDim2.new(0, 8, 1, -54); ProfileFrame.Size = UDim2.new(1, -16, 0, 46)
table.insert(UI.TransparentFrames.Cards, ProfileFrame)
local PFC = Instance.new("UICorner"); PFC.CornerRadius = UDim.new(0, 9); PFC.Parent = ProfileFrame
local PFS = Instance.new("UIStroke"); PFS.Color = Theme.CardStroke; PFS.Thickness = 1; PFS.Transparency = 0.35; PFS.Parent = ProfileFrame
local AvatarIcon = Instance.new("ImageLabel"); AvatarIcon.Parent = ProfileFrame; AvatarIcon.BackgroundColor3 = Theme.Background
AvatarIcon.Position = UDim2.new(0, 7, 0.5, -16); AvatarIcon.Size = UDim2.new(0, 32, 0, 32)
AvatarIcon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150"
local AC = Instance.new("UICorner"); AC.CornerRadius = UDim.new(1, 0); AC.Parent = AvatarIcon
local ProfileName = Instance.new("TextLabel"); ProfileName.Parent = ProfileFrame; ProfileName.BackgroundTransparency = 1
ProfileName.Position = UDim2.new(0, 46, 0, 6); ProfileName.Size = UDim2.new(1, -52, 0, 17)
ProfileName.Font = Typography.FontBold; ProfileName.Text = string.sub(LocalPlayer.Name, 1, 5) .. "***"
ProfileName.TextColor3 = Theme.TextPrimary; ProfileName.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(ProfileName, Typography.ProfileTitle)
local ProfileStatus = Instance.new("TextLabel"); ProfileStatus.Parent = ProfileFrame; ProfileStatus.BackgroundTransparency = 1
ProfileStatus.Position = UDim2.new(0, 46, 0, 23); ProfileStatus.Size = UDim2.new(1, -52, 0, 16)
ProfileStatus.Font = Typography.FontMedium; ProfileStatus.Text = "99 คืนในป่า • พร้อมใช้งาน"
ProfileStatus.TextColor3 = Theme.AccentLight; ProfileStatus.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(ProfileStatus, Typography.ProfileSub)

UI.OnThemeChanged(function()
    Tween(UI.OpenButton, FastInfo, {BackgroundColor3 = Theme.Background})
    Tween(OS, FastInfo, {Color = Theme.AccentLight})
    Tween(ODS, FastInfo, {Color = Theme.Background})
    Tween(UI.MainFrame, SmoothInfo, {BackgroundColor3 = Theme.Background})
    Tween(MS, SmoothInfo, {Color = Theme.Stroke})
    Tween(TopBar, SmoothInfo, {BackgroundColor3 = Theme.Sidebar})
    Tween(UI.TopFix, SmoothInfo, {BackgroundColor3 = Theme.Sidebar})
    Tween(UI.TopDivider, SmoothInfo, {BackgroundColor3 = Theme.AccentLight})
    Tween(TitleLabel, SmoothInfo, {TextColor3 = Theme.TextPrimary})
    Tween(VerBadge, SmoothInfo, {BackgroundColor3 = Theme.AccentDark})
    Tween(VerText, SmoothInfo, {TextColor3 = Theme.Background})
    Tween(CreditButton, SmoothInfo, {TextColor3 = Theme.AccentLight})
    Tween(TelemetryPill, SmoothInfo, {BackgroundColor3 = Theme.CardBg})
    Tween(TeleS, SmoothInfo, {Color = Theme.CardStroke})
    Tween(MinimizeButton, SmoothInfo, {BackgroundColor3 = Theme.CardBg})
    Tween(MinS, SmoothInfo, {Color = Theme.Stroke})
    RG1.BackgroundColor3 = Theme.AccentLight
    RG2.BackgroundColor3 = Theme.AccentLight
    Tween(Sidebar, SmoothInfo, {BackgroundColor3 = Theme.Sidebar})
    Tween(SBS, SmoothInfo, {Color = Theme.Stroke})
    Tween(SearchBoxFrame, SmoothInfo, {BackgroundColor3 = Theme.CardBg})
    Tween(SS, SmoothInfo, {Color = Theme.CardStroke})
    SearchInput.PlaceholderColor3 = Theme.TextSecondary
    SearchInput.TextColor3 = Theme.TextPrimary
    SidebarScroll.ScrollBarImageColor3 = Theme.AccentLight
    Tween(ProfileFrame, SmoothInfo, {BackgroundColor3 = Theme.CardBg})
    Tween(PFS, SmoothInfo, {Color = Theme.CardStroke})
    ProfileName.TextColor3 = Theme.TextPrimary
    ProfileStatus.TextColor3 = Theme.AccentLight
end)

UI.PagesHolder = Instance.new("Frame"); UI.PagesHolder.Name = "PagesHolder"; UI.PagesHolder.Parent = UI.BodyFrame
UI.PagesHolder.BackgroundTransparency = 1; UI.PagesHolder.Position = UDim2.new(0, 202, 0, 10); UI.PagesHolder.Size = UDim2.new(1, -212, 1, -20)

UI.AllTabs = {}
UI.ActiveTabEntry = nil
UI.AllFeatureCards = {}

function UI.ActivateTab(targetEntry)
    if not targetEntry then return end
    UI.ActiveTabEntry = targetEntry
    for _, item in ipairs(UI.AllTabs) do
        item.Page.Visible = false
        Tween(item.Button, FastInfo, {BackgroundColor3 = Theme.CardBg})
        Tween(item.Label, FastInfo, {TextColor3 = Theme.TextSecondary})
        Tween(item.Badge, FastInfo, {BackgroundColor3 = Theme.Sidebar})
        Tween(item.BadgeText, FastInfo, {TextColor3 = Theme.AccentLight})
        Tween(item.Pill, FastInfo, {BackgroundColor3 = Theme.TextSecondary, Size = UDim2.new(0, 3, 0, 12)})
    end
    targetEntry.Page.Visible = true
    targetEntry.Page.Position = UDim2.new(0, 0, 0, 6)
    Tween(targetEntry.Page, SmoothInfo, {Position = UDim2.new(0, 0, 0, 0)})
    Tween(targetEntry.Button, FastInfo, {BackgroundColor3 = Theme.AccentDark})
    Tween(targetEntry.Label, FastInfo, {TextColor3 = Theme.Background})
    Tween(targetEntry.Badge, FastInfo, {BackgroundColor3 = Theme.Background})
    Tween(targetEntry.BadgeText, FastInfo, {TextColor3 = Theme.AccentLight})
    Tween(targetEntry.Pill, FastInfo, {BackgroundColor3 = Theme.Background, Size = UDim2.new(0, 3, 0, 20)})
end

function UI.CreateCategoryTab(tabName, glyph, orderIndex, leftHeaderTitle, rightHeaderTitle)
    local TabButton = Instance.new("TextButton"); TabButton.Name = tabName .. "Tab"; TabButton.Parent = SidebarScroll
    TabButton.BackgroundColor3 = Theme.CardBg; TabButton.BackgroundTransparency = S.uiTransparency * 0.65
    TabButton.BorderSizePixel = 0; TabButton.Size = UDim2.new(1, 0, 0, 36); TabButton.AutoButtonColor = false
    TabButton.Text = ""; TabButton.LayoutOrder = orderIndex
    table.insert(UI.TransparentFrames.Cards, TabButton)
    local TBC = Instance.new("UICorner"); TBC.CornerRadius = UDim.new(0, 8); TBC.Parent = TabButton

    local IndicatorPill = Instance.new("Frame"); IndicatorPill.Parent = TabButton; IndicatorPill.AnchorPoint = Vector2.new(0, 0.5)
    IndicatorPill.BackgroundColor3 = Theme.TextSecondary; IndicatorPill.Position = UDim2.new(0, 6, 0.5, 0); IndicatorPill.Size = UDim2.new(0, 3, 0, 12)
    local IPC = Instance.new("UICorner"); IPC.CornerRadius = UDim.new(1, 0); IPC.Parent = IndicatorPill

    local Badge = Instance.new("Frame"); Badge.Parent = TabButton; Badge.AnchorPoint = Vector2.new(0, 0.5)
    Badge.BackgroundColor3 = Theme.Sidebar; Badge.Position = UDim2.new(0, 13, 0.5, 0); Badge.Size = UDim2.new(0, 22, 0, 22)
    local BBC = Instance.new("UICorner"); BBC.CornerRadius = UDim.new(0, 6); BBC.Parent = Badge
    local BadgeText = Instance.new("TextLabel"); BadgeText.Parent = Badge; BadgeText.BackgroundTransparency = 1
    BadgeText.Size = UDim2.new(1, 0, 1, 0); BadgeText.Font = Typography.FontBold; BadgeText.Text = glyph; BadgeText.TextColor3 = Theme.AccentLight; BadgeText.TextSize = 12

    local TabLabel = Instance.new("TextLabel"); TabLabel.Parent = TabButton; TabLabel.BackgroundTransparency = 1
    TabLabel.Position = UDim2.new(0, 41, 0, 0); TabLabel.Size = UDim2.new(1, -45, 1, 0)
    TabLabel.Font = Typography.FontBold; TabLabel.Text = tabName; TabLabel.TextColor3 = Theme.TextSecondary
    TabLabel.TextXAlignment = Enum.TextXAlignment.Left; TabLabel.TextTruncate = Enum.TextTruncate.AtEnd; UI.RegisterText(TabLabel, Typography.TabText)

    local PageFrame = Instance.new("Frame"); PageFrame.Name = tabName .. "Page"; PageFrame.Parent = UI.PagesHolder
    PageFrame.BackgroundTransparency = 1; PageFrame.Size = UDim2.new(1, 0, 1, 0); PageFrame.Visible = false

    local function BuildColumn(headerText, posScale, sizeScale)
        local ColBox = Instance.new("Frame"); ColBox.Parent = PageFrame; ColBox.BackgroundColor3 = Theme.ColumnBg
        ColBox.BackgroundTransparency = S.uiTransparency * 0.85; ColBox.Position = posScale; ColBox.Size = sizeScale
        table.insert(UI.TransparentFrames.Sub, ColBox)
        local CBC = Instance.new("UICorner"); CBC.CornerRadius = UDim.new(0, 12); CBC.Parent = ColBox
        local CBS = Instance.new("UIStroke"); CBS.Color = Theme.Stroke; CBS.Thickness = 1.1; CBS.Transparency = 0.28; CBS.Parent = ColBox

        local HeaderDot = Instance.new("Frame"); HeaderDot.Parent = ColBox; HeaderDot.BackgroundColor3 = Theme.AccentLight
        HeaderDot.Position = UDim2.new(0, 12, 0, 14); HeaderDot.Size = UDim2.new(0, 6, 0, 12)
        local HDC = Instance.new("UICorner"); HDC.CornerRadius = UDim.new(1, 0); HDC.Parent = HeaderDot

        local HeaderLbl = Instance.new("TextLabel"); HeaderLbl.Parent = ColBox; HeaderLbl.BackgroundTransparency = 1
        HeaderLbl.Position = UDim2.new(0, 24, 0, 9); HeaderLbl.Size = UDim2.new(1, -34, 0, 22)
        HeaderLbl.Font = Typography.FontHeading; HeaderLbl.Text = headerText; HeaderLbl.TextColor3 = Theme.AccentLight
        HeaderLbl.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(HeaderLbl, Typography.SectionHeader)

        local HeaderLine = Instance.new("Frame"); HeaderLine.Parent = ColBox; HeaderLine.BackgroundColor3 = Theme.Stroke
        HeaderLine.BackgroundTransparency = 0.55; HeaderLine.BorderSizePixel = 0; HeaderLine.Position = UDim2.new(0, 12, 0, 35); HeaderLine.Size = UDim2.new(1, -24, 0, 1)

        local Scroll = Instance.new("ScrollingFrame"); Scroll.Parent = ColBox; Scroll.Active = true
        Scroll.BackgroundTransparency = 1; Scroll.BorderSizePixel = 0; Scroll.Position = UDim2.new(0, 8, 0, 41)
        Scroll.Size = UDim2.new(1, -16, 1, -48); Scroll.CanvasSize = UDim2.new(0, 0, 0, 340)
        Scroll.ScrollBarThickness = 2; Scroll.ScrollBarImageColor3 = Theme.AccentLight

        local List = Instance.new("UIListLayout"); List.Parent = Scroll; List.SortOrder = Enum.SortOrder.LayoutOrder; List.Padding = UDim.new(0, 7)
        List:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            Scroll.CanvasSize = UDim2.new(0, 0, 0, List.AbsoluteContentSize.Y + 14)
        end)
        return Scroll
    end

    local LeftColumn = BuildColumn(leftHeaderTitle, UDim2.new(0, 0, 0, 0), UDim2.new(0.5, -5, 1, 0))
    local RightColumn = BuildColumn(rightHeaderTitle, UDim2.new(0.5, 5, 0, 0), UDim2.new(0.5, -5, 1, 0))

    local tabEntry = {
        Name = tabName, Button = TabButton, Label = TabLabel, Badge = Badge,
        BadgeText = BadgeText, Pill = IndicatorPill, Page = PageFrame, Left = LeftColumn, Right = RightColumn
    }
    table.insert(UI.AllTabs, tabEntry)
    TabButton.MouseButton1Click:Connect(function() UI.ActivateTab(tabEntry) end)
    return tabEntry
end

local function RegisterCard(card, searchText, strokeObj)
    table.insert(UI.TransparentFrames.Cards, card)
    table.insert(UI.AllFeatureCards, {
        Card = card,
        Text = string.lower(searchText or ""),
        Page = card.Parent and card.Parent.Parent and card.Parent.Parent.Parent or nil
    })
    card.MouseEnter:Connect(function()
        Tween(card, FastInfo, {BackgroundColor3 = Theme.CardHover})
        if strokeObj then Tween(strokeObj, FastInfo, {Color = Theme.AccentLight, Transparency = 0.25}) end
    end)
    card.MouseLeave:Connect(function()
        Tween(card, FastInfo, {BackgroundColor3 = Theme.CardBg})
        if strokeObj then Tween(strokeObj, FastInfo, {Color = Theme.CardStroke, Transparency = 0.4}) end
    end)
end

SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower((SearchInput.Text or ""):gsub("^%s+", ""):gsub("%s+$", ""))
    if q == "" then
        for _, item in ipairs(UI.AllFeatureCards) do item.Card.Visible = true end
        return
    end
    local firstMatchedPage = nil
    for _, item in ipairs(UI.AllFeatureCards) do
        local matched = string.find(item.Text, q, 1, true) ~= nil
        item.Card.Visible = matched
        if matched and not firstMatchedPage and item.Page then firstMatchedPage = item.Page end
    end
    if firstMatchedPage and (not UI.ActiveTabEntry or UI.ActiveTabEntry.Page ~= firstMatchedPage) then
        for _, tab in ipairs(UI.AllTabs) do
            if tab.Page == firstMatchedPage then UI.ActivateTab(tab); break end
        end
    end
end)

function UI.CreateSectionLabel(parentScroll, text)
    local Banner = Instance.new("Frame"); Banner.Parent = parentScroll; Banner.BackgroundColor3 = Theme.Sidebar
    Banner.BackgroundTransparency = 0.25; Banner.Size = UDim2.new(1, 0, 0, 26)
    local BC = Instance.new("UICorner"); BC.CornerRadius = UDim.new(0, 6); BC.Parent = Banner
    local Bar = Instance.new("Frame"); Bar.Parent = Banner; Bar.BackgroundColor3 = Theme.AccentLight
    Bar.BorderSizePixel = 0; Bar.Position = UDim2.new(0, 0, 0, 4); Bar.Size = UDim2.new(0, 3, 1, -8)
    local Lbl = Instance.new("TextLabel"); Lbl.Parent = Banner; Lbl.BackgroundTransparency = 1
    Lbl.Position = UDim2.new(0, 10, 0, 0); Lbl.Size = UDim2.new(1, -16, 1, 0)
    Lbl.Font = Typography.FontBold; Lbl.Text = text; Lbl.TextColor3 = Theme.AccentLight; Lbl.TextSize = 11; Lbl.TextXAlignment = Enum.TextXAlignment.Left
    return Banner
end

function UI.CreateToggle(parentScroll, titleText, descText, defaultState, callback)
    local hasDesc = descText and descText ~= ""
    local Card = Instance.new("Frame"); Card.Parent = parentScroll; Card.BackgroundColor3 = Theme.CardBg
    Card.BackgroundTransparency = S.uiTransparency * 0.65; Card.Size = UDim2.new(1, 0, 0, hasDesc and 60 or 44)
    local CC = Instance.new("UICorner"); CC.CornerRadius = UDim.new(0, 9); CC.Parent = Card
    local CS = Instance.new("UIStroke"); CS.Color = Theme.CardStroke; CS.Thickness = 1; CS.Transparency = 0.4; CS.Parent = Card
    RegisterCard(Card, titleText .. " " .. (descText or ""), CS)

    local Title = Instance.new("TextLabel"); Title.Parent = Card; Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 12, 0, hasDesc and 7 or 0); Title.Size = UDim2.new(1, -66, 0, hasDesc and 20 or 44)
    Title.Font = Typography.FontBold; Title.Text = titleText; Title.TextColor3 = Theme.TextPrimary
    Title.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(Title, Typography.ItemTitle)

    if hasDesc then
        local Desc = Instance.new("TextLabel"); Desc.Parent = Card; Desc.BackgroundTransparency = 1
        Desc.Position = UDim2.new(0, 12, 0, 27); Desc.Size = UDim2.new(1, -66, 0, 28)
        Desc.Font = Typography.FontMedium; Desc.Text = descText; Desc.TextColor3 = Theme.TextSecondary
        Desc.TextWrapped = true; Desc.TextXAlignment = Enum.TextXAlignment.Left; Desc.TextYAlignment = Enum.TextYAlignment.Top
        UI.RegisterText(Desc, Typography.ItemDesc)
    end

    local SwitchBtn = Instance.new("TextButton"); SwitchBtn.Parent = Card
    SwitchBtn.BackgroundColor3 = defaultState and Theme.AccentDark or Theme.Sidebar
    SwitchBtn.Position = UDim2.new(1, -50, 0.5, -11); SwitchBtn.Size = UDim2.new(0, 40, 0, 22)
    SwitchBtn.AutoButtonColor = false; SwitchBtn.Text = ""
    local SWC = Instance.new("UICorner"); SWC.CornerRadius = UDim.new(1, 0); SWC.Parent = SwitchBtn
    local SWS = Instance.new("UIStroke"); SWS.Color = defaultState and Theme.AccentLight or Theme.Stroke; SWS.Thickness = 1.2; SWS.Transparency = 0.3; SWS.Parent = SwitchBtn

    local Circle = Instance.new("Frame"); Circle.Parent = SwitchBtn
    Circle.BackgroundColor3 = defaultState and Theme.Background or Theme.TextSecondary
    Circle.Position = defaultState and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
    Circle.Size = UDim2.new(0, 18, 0, 18)
    local CRC = Instance.new("UICorner"); CRC.CornerRadius = UDim.new(1, 0); CRC.Parent = Circle

    local toggled = defaultState or false
    local function SetState(val, silent)
        toggled = val and true or false
        Tween(SwitchBtn, SmoothInfo, {BackgroundColor3 = toggled and Theme.AccentDark or Theme.Sidebar})
        Tween(SWS, SmoothInfo, {Color = toggled and Theme.AccentLight or Theme.Stroke})
        Tween(Circle, SmoothInfo, {
            Position = toggled and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9),
            BackgroundColor3 = toggled and Theme.Background or Theme.TextSecondary
        })
        if not silent and callback then task.spawn(safe, callback, toggled) end
    end
    SwitchBtn.MouseButton1Click:Connect(function() SetState(not toggled, false) end)
    if toggled and callback then task.spawn(safe, callback, true) end
    return { Set = SetState, Get = function() return toggled end }
end

function UI.CreateSlider(parentScroll, titleText, minVal, maxVal, defaultVal, callback)
    local Card = Instance.new("Frame"); Card.Parent = parentScroll; Card.BackgroundColor3 = Theme.CardBg
    Card.BackgroundTransparency = S.uiTransparency * 0.65; Card.Size = UDim2.new(1, 0, 0, 58)
    local CC = Instance.new("UICorner"); CC.CornerRadius = UDim.new(0, 9); CC.Parent = Card
    local CS = Instance.new("UIStroke"); CS.Color = Theme.CardStroke; CS.Thickness = 1; CS.Transparency = 0.4; CS.Parent = Card
    RegisterCard(Card, titleText, CS)

    local Title = Instance.new("TextLabel"); Title.Parent = Card; Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 12, 0, 7); Title.Size = UDim2.new(0.56, 0, 0, 20)
    Title.Font = Typography.FontBold; Title.Text = titleText; Title.TextColor3 = Theme.TextPrimary
    Title.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(Title, Typography.ItemTitle)

    local MinusBtn = Instance.new("TextButton"); MinusBtn.Parent = Card; MinusBtn.BackgroundColor3 = Theme.Sidebar
    MinusBtn.Position = UDim2.new(1, -86, 0, 7); MinusBtn.Size = UDim2.new(0, 20, 0, 20)
    MinusBtn.AutoButtonColor = false; MinusBtn.Font = Typography.FontBold; MinusBtn.Text = "-"; MinusBtn.TextColor3 = Theme.TextSecondary; MinusBtn.TextSize = 13
    local MBC = Instance.new("UICorner"); MBC.CornerRadius = UDim.new(0, 5); MBC.Parent = MinusBtn

    local ValueLbl = Instance.new("TextLabel"); ValueLbl.Parent = Card; ValueLbl.BackgroundTransparency = 1
    ValueLbl.Position = UDim2.new(1, -64, 0, 7); ValueLbl.Size = UDim2.new(0, 30, 0, 20)
    ValueLbl.Font = Typography.FontHeading; ValueLbl.Text = tostring(defaultVal); ValueLbl.TextColor3 = Theme.AccentLight
    ValueLbl.TextXAlignment = Enum.TextXAlignment.Center; UI.RegisterText(ValueLbl, Typography.ItemTitle)

    local PlusBtn = Instance.new("TextButton"); PlusBtn.Parent = Card; PlusBtn.BackgroundColor3 = Theme.Sidebar
    PlusBtn.Position = UDim2.new(1, -32, 0, 7); PlusBtn.Size = UDim2.new(0, 20, 0, 20)
    PlusBtn.AutoButtonColor = false; PlusBtn.Font = Typography.FontBold; PlusBtn.Text = "+"; PlusBtn.TextColor3 = Theme.TextSecondary; PlusBtn.TextSize = 13
    local PBC = Instance.new("UICorner"); PBC.CornerRadius = UDim.new(0, 5); PBC.Parent = PlusBtn

    local SliderBtn = Instance.new("TextButton"); SliderBtn.Parent = Card; SliderBtn.BackgroundColor3 = Theme.Sidebar
    SliderBtn.Position = UDim2.new(0, 12, 0, 36); SliderBtn.Size = UDim2.new(1, -24, 0, 8); SliderBtn.AutoButtonColor = false; SliderBtn.Text = ""
    local SBC = Instance.new("UICorner"); SBC.CornerRadius = UDim.new(1, 0); SBC.Parent = SliderBtn

    local startPercent = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
    local Fill = Instance.new("Frame"); Fill.Parent = SliderBtn; Fill.BackgroundColor3 = Theme.AccentDark; Fill.Size = UDim2.new(startPercent, 0, 1, 0)
    local FLC = Instance.new("UICorner"); FLC.CornerRadius = UDim.new(1, 0); FLC.Parent = Fill
    local Knob = Instance.new("Frame"); Knob.Parent = SliderBtn; Knob.BackgroundColor3 = Theme.AccentLight
    Knob.Position = UDim2.new(startPercent, -7, 0.5, -7); Knob.Size = UDim2.new(0, 14, 0, 14)
    local KBC = Instance.new("UICorner"); KBC.CornerRadius = UDim.new(1, 0); KBC.Parent = Knob

    local currentVal = defaultVal
    local function SetValue(val, silent)
        currentVal = math.clamp(math.floor(val + 0.5), minVal, maxVal)
        local ratio = math.clamp((currentVal - minVal) / (maxVal - minVal), 0, 1)
        ValueLbl.Text = tostring(currentVal)
        Fill.Size = UDim2.new(ratio, 0, 1, 0)
        Knob.Position = UDim2.new(ratio, -7, 0.5, -7)
        if not silent and callback then task.spawn(safe, callback, currentVal) end
    end
    MinusBtn.MouseButton1Click:Connect(function() SetValue(currentVal - 1, false) end)
    PlusBtn.MouseButton1Click:Connect(function() SetValue(currentVal + 1, false) end)

    local isSliding, activeInput = false, nil
    local function UpdateFromInput(input)
        local barPos = SliderBtn.AbsolutePosition.X
        local barSize = SliderBtn.AbsoluteSize.X
        if barSize <= 0 then return end
        local ratio = math.clamp((input.Position.X - barPos) / barSize, 0, 1)
        SetValue(minVal + (maxVal - minVal) * ratio, false)
    end
    SliderBtn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isSliding = true; activeInput = input; parentScroll.ScrollingEnabled = false; UpdateFromInput(input)
        end
    end)
    track(UserInputService.InputEnded:Connect(function(input)
        if input == activeInput then isSliding = false; activeInput = nil; parentScroll.ScrollingEnabled = true end
    end))
    track(UserInputService.InputChanged:Connect(function(input)
        if isSliding and input == activeInput then UpdateFromInput(input) end
    end))
    return { Set = SetValue, Get = function() return currentVal end }
end

function UI.CreateDropdown(parentScroll, titleText, options, callback, placeholder, multi)
    local Card = Instance.new("Frame"); Card.Parent = parentScroll; Card.BackgroundColor3 = Theme.CardBg
    Card.BackgroundTransparency = S.uiTransparency * 0.65; Card.Size = UDim2.new(1, 0, 0, 62); Card.ClipsDescendants = true
    local CC = Instance.new("UICorner"); CC.CornerRadius = UDim.new(0, 9); CC.Parent = Card
    local CS = Instance.new("UIStroke"); CS.Color = Theme.CardStroke; CS.Thickness = 1; CS.Transparency = 0.4; CS.Parent = Card
    RegisterCard(Card, titleText, CS)

    local Title = Instance.new("TextLabel"); Title.Parent = Card; Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 12, 0, 6); Title.Size = UDim2.new(1, -24, 0, 18)
    Title.Font = Typography.FontBold; Title.Text = titleText; Title.TextColor3 = Theme.TextPrimary
    Title.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(Title, Typography.ItemTitle)

    local DropBtn = Instance.new("TextButton"); DropBtn.Parent = Card; DropBtn.BackgroundColor3 = Theme.Sidebar
    DropBtn.Position = UDim2.new(0, 12, 0, 28); DropBtn.Size = UDim2.new(1, -24, 0, 26); DropBtn.AutoButtonColor = false; DropBtn.Text = ""
    local DBC = Instance.new("UICorner"); DBC.CornerRadius = UDim.new(0, 6); DBC.Parent = DropBtn
    local DBS = Instance.new("UIStroke"); DBS.Color = Theme.Stroke; DBS.Thickness = 1; DBS.Transparency = 0.35; DBS.Parent = DropBtn

    local DropText = Instance.new("TextLabel"); DropText.Parent = DropBtn; DropText.BackgroundTransparency = 1
    DropText.Position = UDim2.new(0, 10, 0, 0); DropText.Size = UDim2.new(1, -30, 1, 0)
    DropText.Font = Typography.FontMedium; DropText.Text = placeholder or "แตะเพื่อเลือก..."; DropText.TextColor3 = Theme.TextPrimary
    DropText.TextXAlignment = Enum.TextXAlignment.Left; DropText.TextTruncate = Enum.TextTruncate.AtEnd; UI.RegisterText(DropText, Typography.ControlText)

    local ArrowLbl = Instance.new("TextLabel"); ArrowLbl.Parent = DropBtn; ArrowLbl.BackgroundTransparency = 1
    ArrowLbl.Position = UDim2.new(1, -24, 0, 0); ArrowLbl.Size = UDim2.new(0, 20, 1, 0)
    ArrowLbl.Font = Typography.FontBold; ArrowLbl.Text = "▾"; ArrowLbl.TextColor3 = Theme.AccentLight; ArrowLbl.TextSize = 13

    local ListScroll = Instance.new("ScrollingFrame"); ListScroll.Parent = Card; ListScroll.BackgroundColor3 = Theme.Sidebar
    ListScroll.BorderSizePixel = 0; ListScroll.Position = UDim2.new(0, 12, 0, 60); ListScroll.Size = UDim2.new(1, -24, 0, 110)
    ListScroll.CanvasSize = UDim2.new(0, 0, 0, 0); ListScroll.ScrollBarThickness = 2; ListScroll.ScrollBarImageColor3 = Theme.AccentLight; ListScroll.Visible = false
    local LSC = Instance.new("UICorner"); LSC.CornerRadius = UDim.new(0, 6); LSC.Parent = ListScroll
    local LLayout = Instance.new("UIListLayout"); LLayout.Parent = ListScroll; LLayout.SortOrder = Enum.SortOrder.LayoutOrder; LLayout.Padding = UDim.new(0, 3)
    local LPad = Instance.new("UIPadding"); LPad.PaddingTop = UDim.new(0, 4); LPad.PaddingBottom = UDim.new(0, 4); LPad.PaddingLeft = UDim.new(0, 4); LPad.PaddingRight = UDim.new(0, 4); LPad.Parent = ListScroll

    local isOpen, selected, selMap, selOrder, api = false, nil, {}, {}, {}
    local function updateLbl()
        if #selOrder == 0 then DropText.Text = placeholder or "แตะเพื่อเลือก..."
        elseif #selOrder == 1 then DropText.Text = selMap[selOrder[1]].text
        else DropText.Text = "เลือกแล้ว " .. #selOrder .. " รายการ" end
    end
    local function getList()
        local raw = type(options) == "function" and options() or options
        local out = {}
        for _, o in ipairs(raw or {}) do
            if type(o) == "table" then out[#out + 1] = o else out[#out + 1] = { text = tostring(o), value = o } end
        end
        return out
    end
    local function build()
        for _, c in ipairs(ListScroll:GetChildren()) do if c:IsA("TextButton") or c:IsA("TextLabel") then c:Destroy() end end
        local items = getList()
        if #items == 0 then
            local e = Instance.new("TextLabel"); e.Parent = ListScroll; e.BackgroundTransparency = 1; e.Size = UDim2.new(1, 0, 0, 24)
            e.Font = Typography.FontMedium; e.Text = "(ไม่มีรายการ)"; e.TextColor3 = Theme.TextSecondary; e.TextSize = 11
            ListScroll.CanvasSize = UDim2.new(0, 0, 0, 32); ListScroll.Size = UDim2.new(1, -24, 0, 34)
            if isOpen then Tween(Card, FastInfo, {Size = UDim2.new(1, 0, 0, 100)}) end
            return
        end
        for i, o in ipairs(items) do
            local b = Instance.new("TextButton"); b.Parent = ListScroll; b.Text = "  " .. o.text
            b.Font = Typography.FontMedium; b.TextSize = 11; b.TextColor3 = Theme.TextPrimary
            b.TextXAlignment = Enum.TextXAlignment.Left; b.TextTruncate = Enum.TextTruncate.AtEnd
            b.AutoButtonColor = false; b.Size = UDim2.new(1, 0, 0, 24); b.LayoutOrder = i; b.BorderSizePixel = 0
            local BC = Instance.new("UICorner"); BC.CornerRadius = UDim.new(0, 5); BC.Parent = b
            local function paint()
                local on = multi and selMap[o.value] ~= nil
                b.BackgroundColor3 = on and Theme.AccentDark or Theme.CardBg
                b.TextColor3 = on and Theme.Background or Theme.TextPrimary
            end
            paint()
            b.MouseButton1Click:Connect(function()
                if multi then
                    if selMap[o.value] then
                        selMap[o.value] = nil
                        for i2, v2 in ipairs(selOrder) do if v2 == o.value then table.remove(selOrder, i2); break end end
                    else
                        selMap[o.value] = o; selOrder[#selOrder + 1] = o.value
                    end
                    paint(); updateLbl(); task.spawn(safe, callback, api.GetAll())
                    return
                end
                selected = o; DropText.Text = o.text; isOpen = false; ArrowLbl.Text = "▾"; ListScroll.Visible = false
                Tween(Card, FastInfo, {Size = UDim2.new(1, 0, 0, 62)})
                task.spawn(safe, callback, o.value, o.text)
            end)
        end
        local n = math.min(math.max(#items, 1), 4)
        local listH = n * 27 + 8
        ListScroll.Size = UDim2.new(1, -24, 0, listH); ListScroll.CanvasSize = UDim2.new(0, 0, 0, #items * 27 + 8)
        if isOpen then Tween(Card, FastInfo, {Size = UDim2.new(1, 0, 0, 66 + listH)}) end
    end
    function api.Refresh() if isOpen and ListScroll.Visible then build() end end
    function api.Get() if multi then return selOrder[1] end; return selected and selected.value or nil end
    function api.GetAll()
        if multi then return table.clone(selOrder) end
        local v = selected and selected.value; return v ~= nil and { v } or {}
    end
    function api.GetText() return selected and selected.text or nil end
    function api.SetText(t) DropText.Text = t end
    function api.Set(value)
        for _, o in ipairs(getList()) do
            if o.value == value or o.text == value then
                if multi then
                    if not selMap[o.value] then selMap[o.value] = o; selOrder[#selOrder + 1] = o.value end
                    updateLbl()
                else
                    selected = o; DropText.Text = o.text
                end
                return
            end
        end
    end
    function api.Clear() selected = nil; selMap, selOrder = {}, {}; DropText.Text = placeholder or "แตะเพื่อเลือก..." end
    DropBtn.MouseButton1Click:Connect(function()
        isOpen = not isOpen; ArrowLbl.Text = isOpen and "▴" or "▾"
        if isOpen then build(); ListScroll.Visible = true
        else ListScroll.Visible = false; Tween(Card, FastInfo, {Size = UDim2.new(1, 0, 0, 62)}) end
    end)
    return api
end

function UI.CreateButton(parentScroll, titleText, btnLabel, callback)
    local Card = Instance.new("Frame"); Card.Parent = parentScroll; Card.BackgroundColor3 = Theme.CardBg
    Card.BackgroundTransparency = S.uiTransparency * 0.65; Card.Size = UDim2.new(1, 0, 0, 46)
    local CC = Instance.new("UICorner"); CC.CornerRadius = UDim.new(0, 9); CC.Parent = Card
    local CS = Instance.new("UIStroke"); CS.Color = Theme.CardStroke; CS.Thickness = 1; CS.Transparency = 0.4; CS.Parent = Card
    RegisterCard(Card, titleText .. " " .. btnLabel, CS)

    local Title = Instance.new("TextLabel"); Title.Parent = Card; Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 12, 0, 0); Title.Size = UDim2.new(0.56, 0, 1, 0)
    Title.Font = Typography.FontBold; Title.Text = titleText; Title.TextColor3 = Theme.TextPrimary
    Title.TextXAlignment = Enum.TextXAlignment.Left; Title.TextTruncate = Enum.TextTruncate.AtEnd; UI.RegisterText(Title, Typography.ItemTitle)

    local ActBtn = Instance.new("TextButton"); ActBtn.Parent = Card; ActBtn.BackgroundColor3 = Theme.AccentDark
    ActBtn.Position = UDim2.new(0.58, 0, 0.5, -13); ActBtn.Size = UDim2.new(0.42, -12, 0, 26)
    ActBtn.AutoButtonColor = false; ActBtn.Font = Typography.FontBold; ActBtn.Text = btnLabel; ActBtn.TextColor3 = Theme.Background
    UI.RegisterText(ActBtn, Typography.ControlText)
    local BC = Instance.new("UICorner"); BC.CornerRadius = UDim.new(0, 6); BC.Parent = ActBtn
    ActBtn.MouseButton1Click:Connect(function()
        Tween(ActBtn, FastInfo, {BackgroundColor3 = Theme.AccentLight})
        task.delay(0.14, function() if ActBtn.Parent then Tween(ActBtn, FastInfo, {BackgroundColor3 = Theme.AccentDark}) end end)
        task.spawn(safe, callback, ActBtn)
    end)
end

function UI.CreateColorPalette(parentScroll, titleText, presets, callback)
    local Card = Instance.new("Frame"); Card.Parent = parentScroll; Card.BackgroundColor3 = Theme.CardBg
    Card.BackgroundTransparency = S.uiTransparency * 0.65; Card.Size = UDim2.new(1, 0, 0, 66)
    local CC = Instance.new("UICorner"); CC.CornerRadius = UDim.new(0, 9); CC.Parent = Card
    local CS = Instance.new("UIStroke"); CS.Color = Theme.CardStroke; CS.Thickness = 1; CS.Transparency = 0.4; CS.Parent = Card
    RegisterCard(Card, titleText, CS)

    local Title = Instance.new("TextLabel"); Title.Parent = Card; Title.BackgroundTransparency = 1
    Title.Position = UDim2.new(0, 12, 0, 6); Title.Size = UDim2.new(0.65, 0, 0, 18)
    Title.Font = Typography.FontBold; Title.Text = titleText; Title.TextColor3 = Theme.TextPrimary
    Title.TextXAlignment = Enum.TextXAlignment.Left; UI.RegisterText(Title, Typography.ItemTitle)

    local SelectedLbl = Instance.new("TextLabel"); SelectedLbl.Parent = Card; SelectedLbl.BackgroundTransparency = 1
    SelectedLbl.Position = UDim2.new(0.65, 0, 0, 6); SelectedLbl.Size = UDim2.new(0.35, -12, 0, 18)
    SelectedLbl.Font = Typography.FontBold; SelectedLbl.Text = presets[1].Name; SelectedLbl.TextColor3 = presets[1].Color
    SelectedLbl.TextXAlignment = Enum.TextXAlignment.Right; UI.RegisterText(SelectedLbl, Typography.ControlText)

    local SwatchRow = Instance.new("Frame"); SwatchRow.Parent = Card; SwatchRow.BackgroundTransparency = 1
    SwatchRow.Position = UDim2.new(0, 12, 0, 30); SwatchRow.Size = UDim2.new(1, -24, 0, 26)
    local SwatchLayout = Instance.new("UIListLayout"); SwatchLayout.Parent = SwatchRow
    SwatchLayout.FillDirection = Enum.FillDirection.Horizontal; SwatchLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    SwatchLayout.VerticalAlignment = Enum.VerticalAlignment.Center; SwatchLayout.Padding = UDim.new(0, 6)

    local SwatchStrokes = {}
    for idx, preset in ipairs(presets) do
        local SwatchBtn = Instance.new("TextButton"); SwatchBtn.Parent = SwatchRow; SwatchBtn.BackgroundColor3 = preset.Color
        SwatchBtn.Size = UDim2.new(0, 22, 0, 22); SwatchBtn.AutoButtonColor = false; SwatchBtn.Text = ""
        local SC = Instance.new("UICorner"); SC.CornerRadius = UDim.new(1, 0); SC.Parent = SwatchBtn
        local SS = Instance.new("UIStroke"); SS.Color = Color3.fromRGB(255, 255, 255); SS.Thickness = (idx == 1) and 2.2 or 0; SS.Parent = SwatchBtn
        table.insert(SwatchStrokes, SS)
        SwatchBtn.MouseButton1Click:Connect(function()
            for _, st in ipairs(SwatchStrokes) do st.Thickness = 0 end
            SS.Thickness = 2.2; SelectedLbl.Text = preset.Name; SelectedLbl.TextColor3 = preset.Color
            if callback then task.spawn(safe, callback, preset.Color) end
        end)
    end
end

function UI.CreateInfoNote(parentScroll, text)
    local Card = Instance.new("Frame"); Card.Parent = parentScroll; Card.BackgroundColor3 = Theme.Sidebar
    Card.BackgroundTransparency = 0.2; Card.AutomaticSize = Enum.AutomaticSize.Y; Card.Size = UDim2.new(1, 0, 0, 32)
    local CC = Instance.new("UICorner"); CC.CornerRadius = UDim.new(0, 8); CC.Parent = Card
    local Pad = Instance.new("UIPadding"); Pad.PaddingTop = UDim.new(0, 7); Pad.PaddingBottom = UDim.new(0, 7)
    Pad.PaddingLeft = UDim.new(0, 10); Pad.PaddingRight = UDim.new(0, 10); Pad.Parent = Card
    local Lbl = Instance.new("TextLabel"); Lbl.Parent = Card; Lbl.BackgroundTransparency = 1
    Lbl.AutomaticSize = Enum.AutomaticSize.Y; Lbl.Size = UDim2.new(1, 0, 0, 0); Lbl.Font = Typography.FontMedium
    Lbl.Text = text; Lbl.TextColor3 = Theme.TextSecondary; Lbl.TextSize = 11; Lbl.TextWrapped = true; Lbl.TextXAlignment = Enum.TextXAlignment.Left
    return Lbl
end

----------------------------------------------------------------
-- ตัวช่วยเกม 99 คืนในป่า (PlaceId 126509999114328 — Dynamic RemoteEvents)
----------------------------------------------------------------
do
function G.getRE()
    return RS:FindFirstChild("RemoteEvents") or RS:WaitForChild("RemoteEvents", 3)
end

function G.getRemote(name)
    local re = G.getRE()
    return re and re:FindFirstChild(name)
end

function G.callRemote(name, ...)
    local r = G.getRemote(name)
    if not r then return false end
    local ok, res = pcall(function(...)
        if r:IsA("RemoteFunction") then return r:InvokeServer(...) end
        r:FireServer(...)
        return true
    end, ...)
    return ok, res
end

function G.getChar() return LocalPlayer.Character end
function G.getHum()
    local c = G.getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end
function G.getHRP()
    local c = G.getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

function G.posOf(inst)
    if not inst then return nil end
    if inst:IsA("BasePart") then return inst.Position end
    if inst:IsA("Model") then
        if inst.PrimaryPart then return inst.PrimaryPart.Position end
        local ok, cf = pcall(function() return inst:GetPivot() end)
        if ok then return cf.Position end
    end
    return nil
end

function G.dist(a, b) return (a - b).Magnitude end

function G.tpTo(cf)
    local hrp = G.getHRP()
    if hrp and cf then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = cf + Vector3.new(0, 4, 0)
    end
end

function G.rnd(a) return (math.random() - 0.5) * 2 * a end

function G.itemsFolder() return Workspace:FindFirstChild("Items") end
function G.charactersFolder() return Workspace:FindFirstChild("Characters") end
function G.mapFolder() return Workspace:FindFirstChild("Map") end

G.fireCache = nil
function G.getFire()
    if G.fireCache and G.fireCache.Parent then return G.fireCache end
    local map = G.mapFolder()
    if not map then return nil end
    local camp = map:FindFirstChild("Campground")
    if camp then
        local f = camp:FindFirstChild("MainFire") or camp:FindFirstChild("Campfire") or camp:FindFirstChild("Fire")
        if f then G.fireCache = f; return f end
    end
    for _, d in ipairs(map:GetDescendants()) do
        if (d:IsA("Model") or d:IsA("BasePart")) and (d.Name == "MainFire" or d.Name == "Campfire") then
            G.fireCache = d; return d
        end
    end
    return nil
end

G.fireOverride = nil
function G.fireTouchPart()
    local fire = G.getFire()
    if not fire then return nil end
    for _, n in ipairs({ "InnerTouchZone", "OuterTouchZone", "Center" }) do
        local c = fire:FindFirstChild(n, true)
        if c and c:IsA("BasePart") then return c end
    end
    if fire:IsA("BasePart") then return fire end
    return fire:FindFirstChildWhichIsA("BasePart", true)
end

function G.firePos()
    if G.fireOverride then return G.fireOverride end
    local tp = G.fireTouchPart()
    if tp then return tp.Position end
    local fire = G.getFire()
    return fire and G.posOf(fire) or nil
end

function G.benchPos()
    local map = G.mapFolder()
    local cg = map and map:FindFirstChild("Campground")
    local bench = cg and cg:FindFirstChild("CraftingBench")
    if not bench then return nil end
    local sum, n = Vector3.zero, 0
    for _, c in ipairs(bench:GetChildren()) do
        if c:IsA("BasePart") then sum += c.Position; n += 1 end
    end
    if n > 0 then return sum / n end
    return G.posOf(bench)
end

function G.lowerEq(a, b) return a:lower() == b:lower() end

function G.nameMatches(name, key)
    if type(key) == "table" then
        for _, k in ipairs(key) do if G.nameMatches(name, k) then return true end end
        return false
    end
    if key:sub(1, 1) == "~" then return name:lower():find(key:sub(2):lower(), 1, true) ~= nil end
    return G.lowerEq(name, key)
end

function G.findItems(key)
    local out, f = {}, G.itemsFolder()
    if not f then return out end
    for _, it in ipairs(f:GetChildren()) do
        if G.nameMatches(it.Name, key) then out[#out + 1] = it end
    end
    return out
end

local function setItemPivotAndZeroVel(item, cf)
    if not (item and item.Parent) then return end
    pcall(function()
        item:PivotTo(cf)
        if item:IsA("BasePart") then
            item.CFrame = cf
            item.AssemblyLinearVelocity = Vector3.zero
            item.AssemblyAngularVelocity = Vector3.zero
        else
            for _, bp in ipairs(item:GetDescendants()) do
                if bp:IsA("BasePart") then
                    bp.AssemblyLinearVelocity = Vector3.zero
                    bp.AssemblyAngularVelocity = Vector3.zero
                end
            end
        end
    end)
end

function G.touchPartWith(item, targetPart)
    if not (item and item.Parent and targetPart) then return end
    if type(firetouchinterest) ~= "function" then return end
    pcall(function()
        if item:IsA("BasePart") then
            firetouchinterest(item, targetPart, 0)
            firetouchinterest(item, targetPart, 1)
        else
            for _, bp in ipairs(item:GetDescendants()) do
                if bp:IsA("BasePart") then
                    firetouchinterest(bp, targetPart, 0)
                    firetouchinterest(bp, targetPart, 1)
                    break
                end
            end
        end
    end)
end

-- ย้ายไอเทม: รอให้เซิร์ฟเวอร์ย้ายเข้า TempStorage (ซิงก์ NetworkOwnership) ก่อนวาง CFrame แล้วค่อย StopDraggingItem
function G.moveItem(item, cf, touchTarget)
    if not (item and item.Parent) then return end
    local temp = RS:FindFirstChild("TempStorage")
    G.callRemote("RequestStartDraggingItem", item)
    local t0 = os.clock()
    while alive and item.Parent and temp and item.Parent ~= temp and (os.clock() - t0) < 0.35 do
        task.wait(0.02)
    end
    setItemPivotAndZeroVel(item, cf)
    RunService.Heartbeat:Wait()
    setItemPivotAndZeroVel(item, cf)
    G.callRemote("StopDraggingItem", item)
    task.wait(0.03)
    setItemPivotAndZeroVel(item, cf)
    if touchTarget then
        G.touchPartWith(item, touchTarget)
    end
end

G.pullTargetName = "ตัวละคร"
function G.destinationCF(target)
    local mode = target or G.pullTargetName
    if mode == "กองไฟ" then
        local p = G.firePos()
        if p then return CFrame.new(p + Vector3.new(G.rnd(0.9), 0.7, G.rnd(0.9))), p, 5 end
        return nil
    end
    if mode == "โต๊ะคราฟ" then
        local p = G.benchPos()
        if p then return CFrame.new(p + Vector3.new(G.rnd(1.2), 2.5, G.rnd(1.2))), p, 6 end
        return nil
    end
    local hrp = G.getHRP()
    if hrp then
        return hrp.CFrame * CFrame.new(G.rnd(2.5), 0.8, -4.5 + G.rnd(1.5)), hrp.Position, 7
    end
    return nil
end

local FUEL_SET = { ["log"] = true, ["coal"] = true, ["fuel canister"] = true, ["oil barrel"] = true, ["biofuel"] = true }
function G.isFuelKey(key)
    if type(key) == "table" then
        for _, k in ipairs(key) do if G.isFuelKey(k) then return true end end
        return false
    end
    return FUEL_SET[tostring(key):lower()] == true
end

function G.burnItem(item)
    local fire, fp = G.getFire(), G.firePos()
    if not (fire and item and item.Parent) then return false end
    local touchZone = G.fireTouchPart()
    local burnCF = CFrame.new((fp or Vector3.zero) + Vector3.new(G.rnd(0.5), 0.5, G.rnd(0.5)))
    local temp = RS:FindFirstChild("TempStorage")

    G.callRemote("RequestStartDraggingItem", item)
    local t0 = os.clock()
    while alive and item.Parent and temp and item.Parent ~= temp and (os.clock() - t0) < 0.35 do
        task.wait(0.02)
    end
    setItemPivotAndZeroVel(item, burnCF)
    RunService.Heartbeat:Wait()
    setItemPivotAndZeroVel(item, burnCF)

    -- ยิงเผาทั้งตอนกำลังถือใน TempStorage และหลังวางลงบนกองไฟ + แตะ Trigger Zone จริง
    G.callRemote("RequestBurnItem", fire, item)
    G.callRemote("StopDraggingItem", item)
    task.wait(0.04)
    if item.Parent then
        setItemPivotAndZeroVel(item, burnCF)
        if touchZone then G.touchPartWith(item, touchZone) end
        G.callRemote("RequestBurnItem", fire, item)
        G.callRemote("RequestBurnItem", item)
    end
    return true
end

G.pullCount = 10
function G.pullItems(key, count, target)
    local mode = target or G.pullTargetName
    local _, center, skipR = G.destinationCF(mode)
    if not center then UI.notify("ไม่พบจุดปลายทาง"); return 0 end
    local burnMode = (mode == "กองไฟ") and G.isFuelKey(key)
    local touchZone = (mode == "กองไฟ") and G.fireTouchPart() or nil

    if burnMode then
        local found = G.findItems(key)
        local fp = center
        table.sort(found, function(a, b)
            return G.dist(G.posOf(a) or Vector3.zero, fp) < G.dist(G.posOf(b) or Vector3.zero, fp)
        end)
        local n = 0
        for _, it in ipairs(found) do
            if n >= (count or G.pullCount) then break end
            if it.Parent and G.burnItem(it) then n += 1; task.wait(0.06) end
        end
        return n
    end

    local found = G.findItems(key)
    table.sort(found, function(a, b)
        local pa, pb = G.posOf(a), G.posOf(b)
        return (pa and G.dist(pa, center) or 1e9) < (pb and G.dist(pb, center) or 1e9)
    end)
    local n = 0
    for _, it in ipairs(found) do
        if n >= (count or G.pullCount) then break end
        local p = G.posOf(it)
        if p and G.dist(p, center) > skipR then
            local cf = G.destinationCF(mode)
            if cf then
                G.moveItem(it, cf, touchZone)
                if mode == "กองไฟ" then
                    G.callRemote("RequestCookItem", it)
                end
                n += 1
            end
            task.wait(0.04)
        end
    end
    return n
end

function G.inventoryFolder() return LocalPlayer:FindFirstChild("Inventory") end

function G.allTools()
    local t, seen = {}, {}
    local inv = G.inventoryFolder()
    if inv then
        for _, x in ipairs(inv:GetChildren()) do
            if not seen[x] then seen[x] = true; t[#t + 1] = x end
        end
    end
    local c = G.getChar()
    if c then
        for _, x in ipairs(c:GetChildren()) do
            if (x:IsA("Tool") or x:IsA("Model")) and not seen[x] then
                if x:IsA("Tool") or x:FindFirstChild("Owner") or x:GetAttribute("Tool") then
                    seen[x] = true; t[#t + 1] = x
                end
            end
        end
    end
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    if bp then
        for _, x in ipairs(bp:GetChildren()) do
            if x:IsA("Tool") and not seen[x] then seen[x] = true; t[#t + 1] = x end
        end
    end
    return t
end

function G.findTool(patterns, exactOnly)
    local tools = G.allTools()
    for _, p in ipairs(patterns) do
        for _, t in ipairs(tools) do
            if t.Name:lower() == p:lower() then return t end
        end
    end
    if exactOnly then return nil end
    for _, p in ipairs(patterns) do
        for _, t in ipairs(tools) do
            if t.Name:lower():find(p:lower(), 1, true) then return t end
        end
    end
    return nil
end

local equipT = 0
function G.equip(tool)
    if not tool then return nil end
    local c = G.getChar()
    if c and c:GetAttribute("Equipped") == tool.Name then return tool end
    if os.clock() - equipT < 0.6 then return tool end
    equipT = os.clock()
    if tool.Parent == G.inventoryFolder() then
        G.callRemote("EquipItemHandle", "FireAllClients", tool)
    else
        local hum = G.getHum()
        if hum and tool:IsA("Tool") and tool.Parent ~= c then
            pcall(function() hum:EquipTool(tool) end)
        else
            G.callRemote("EquipItemHandle", "FireAllClients", tool)
        end
    end
    task.wait(0.08)
    return tool
end

local hitCounter = 0
local function nextHitId()
    hitCounter += 1
    return tostring(hitCounter) .. "_" .. tostring(LocalPlayer.UserId)
end

function G.damage(target, tool, flag)
    local hrp = G.getHRP()
    if not (target and tool and hrp) then return end
    local tp = G.posOf(target)
    local cf = tp and CFrame.new(tp + Vector3.new(math.random(-3, 3), 2, math.random(-3, 3)), tp) or hrp.CFrame
    local id = nextHitId()
    task.spawn(function()
        G.callRemote("ToolDamageObject", target, tool, id, cf, flag and true or false)
    end)
end

----------------------------------------------------------------
-- รายการชื่อไอเทม (ไทย -> ชื่อในเกม)
----------------------------------------------------------------
G.FUEL = {
    { text = "ไม้ฟืน", value = "Log" }, { text = "ถ่าน", value = "Coal" },
    { text = "ถังน้ำมันเล็ก", value = "Fuel Canister" }, { text = "ถังน้ำมันใหญ่", value = "Oil Barrel" },
    { text = "ไบโอฟูเอล", value = "Biofuel" },
}
G.FOODS = {
    { text = "แครอท", value = "Carrot" }, { text = "เนื้อดิบ", value = "Morsel" },
    { text = "เนื้อสุก", value = "Cooked Morsel" }, { text = "สเต็กดิบ", value = "Steak" },
    { text = "สเต็กสุก", value = "Cooked Steak" }, { text = "ซี่โครงดิบ", value = "Ribs" },
    { text = "ซี่โครงสุก", value = "Cooked Ribs" }, { text = "ปลาแมคเคอเรล", value = "Mackerel" },
    { text = "ปลาแซลมอน", value = "Salmon" }, { text = "ข้าวโพด", value = "Corn" },
    { text = "ฟักทอง", value = "Pumpkin" }, { text = "เค้ก", value = "Cake" },
    { text = "ซุปตุ๋น", value = "Stew" }, { text = "แอปเปิล", value = "Apple" },
    { text = "เบอร์รี", value = "Berry" }, { text = "พริก", value = "Chili" },
}
G.SCRAP = {
    { text = "เศษเหล็กทั้งหมด", value = { "Bolt", "Sheet Metal", "Old Radio", "Tyre", "Broken Fan", "Broken Microwave", "Washing Machine", "Old Car Engine", "UFO Scrap", "Metal Chair" } },
    { text = "สลักเกลียว", value = "Bolt" }, { text = "แผ่นเหล็ก", value = "Sheet Metal" },
    { text = "วิทยุเก่า", value = "Old Radio" }, { text = "ยางรถ", value = "Tyre" },
    { text = "พัดลมพัง", value = "Broken Fan" }, { text = "ไมโครเวฟพัง", value = "Broken Microwave" },
    { text = "เครื่องซักผ้า", value = "Washing Machine" }, { text = "เครื่องยนต์เก่า", value = "Old Car Engine" },
    { text = "เศษยูเอฟโอ", value = "UFO Scrap" }, { text = "เก้าอี้เหล็ก", value = "Metal Chair" },
}
G.WEAPONS = {
    { text = "หอก", value = "Spear" }, { text = "ขวานดี", value = "Good Axe" },
    { text = "ขวานแกร่ง", value = "Strong Axe" }, { text = "ปืนไรเฟิล", value = "Rifle" },
    { text = "กระสุนไรเฟิล", value = "Rifle Ammo" }, { text = "ปืนลูกโม่", value = "Revolver" },
    { text = "กระสุนลูกโม่", value = "Revolver Ammo" }, { text = "ดาบคาตานะ", value = "Katana" },
    { text = "เลื่อยยนต์", value = "Chainsaw" },
}
G.MEDS = {
    { text = "ยา/ของรักษาทั้งหมด", value = { "Bandage", "MedKit" } },
    { text = "ผ้าพันแผล", value = "Bandage" }, { text = "ชุดปฐมพยาบาล", value = "MedKit" },
}
G.QUEST = {
    { text = "กุญแจแดง", value = "Red Key" }, { text = "กุญแจน้ำเงิน", value = "Blue Key" },
    { text = "กุญแจทอง", value = "Gold Key" }, { text = "กุญแจเงิน", value = "Silver Key" },
    { text = "เพชร", value = "Diamond" }, { text = "กุญแจทั้งหมด", value = "~Key" },
}

----------------------------------------------------------------
-- ระบบเคลื่อนไหว / แสง / คลิกวาร์ป / ส่องผู้เล่น
----------------------------------------------------------------
G.SelectedTargetPlayer = nil
G.SavedWaypointCFrame = nil

track(RunService.Heartbeat:Connect(function()
    local hum = G.getHum()
    if not hum then return end
    if S.walk ~= 16 then hum.WalkSpeed = S.walk end
    if S.jump ~= 50 then hum.UseJumpPower = true; hum.JumpPower = S.jump end
    if S.antiRagdoll then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
            local st = hum:GetState()
            if st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Ragdoll then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end
end))

track(UserInputService.JumpRequest:Connect(function()
    if S.infJump then
        local hum = G.getHum()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

-- Click / Tap Teleport
local function PerformClickTeleport(screenPos)
    local cam = Workspace.CurrentCamera
    local hrp = G.getHRP()
    if not (cam and hrp) then return end
    local ray = cam:ViewportPointToRay(screenPos.X, screenPos.Y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {G.getChar()}
    local hit = Workspace:Raycast(ray.Origin, ray.Direction * 1500, params)
    if hit then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3.5, 0))
    end
end

track(UserInputService.InputBegan:Connect(function(input, gp)
    if not gp and S.clickTP and not UI.isWindowOpen then
        if input.UserInputType == Enum.UserInputType.Touch then
            PerformClickTeleport(input.Position)
        elseif input.UserInputType == Enum.UserInputType.MouseButton1 and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            PerformClickTeleport(input.Position)
        end
    end
end))

-- บิน
local flyBV, flyBG
function G.stopFly()
    if flyBV then pcall(function() flyBV:Destroy() end); flyBV = nil end
    if flyBG then pcall(function() flyBG:Destroy() end); flyBG = nil end
    local hum = G.getHum()
    if hum then hum.PlatformStand = false end
end
local function startFly()
    local hrp, hum = G.getHRP(), G.getHum()
    if not (hrp and hum) then return end
    G.stopFly()
    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9); flyBV.Velocity = Vector3.zero; flyBV.Parent = hrp
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9); flyBG.P = 1e4; flyBG.CFrame = hrp.CFrame; flyBG.Parent = hrp
    hum.PlatformStand = true
end
track(RunService.RenderStepped:Connect(function()
    if G.SelectedTargetPlayer and G.SelectedTargetPlayer.Character then
        local tHum = G.SelectedTargetPlayer.Character:FindFirstChildOfClass("Humanoid")
        local tHrp = G.SelectedTargetPlayer.Character:FindFirstChild("HumanoidRootPart")
        if S.spectatePlayer and tHum then Camera.CameraSubject = tHum end
        local myHrp = G.getHRP()
        if S.followPlayer and myHrp and tHrp then
            myHrp.AssemblyLinearVelocity = Vector3.zero
            myHrp.CFrame = tHrp.CFrame * CFrame.new(0, 0.5, 3.2)
        end
    end

    if not S.fly then return end
    local hrp, hum = G.getHRP(), G.getHum()
    if not (hrp and hum) then return end
    if not (flyBV and flyBV.Parent) then startFly(); if not flyBV then return end end
    local cam = Workspace.CurrentCamera
    local md = hum.MoveDirection
    local spd = S.flySpeed * 50
    local look = cam.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    local vel = Vector3.zero
    if md.Magnitude > 0 and flat.Magnitude > 0.01 then
        local fwd = md:Dot(flat.Unit)
        local vy = math.clamp(look.Y / flat.Magnitude * fwd * spd, -spd, spd)
        vel = md * spd + Vector3.new(0, vy, 0)
    end
    flyBV.Velocity = vel
    flyBG.CFrame = cam.CFrame
end))

-- เดินทะลุ
track(RunService.Stepped:Connect(function()
    if not S.noclip then return end
    local c = G.getChar()
    if c then
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end
end))

-- แสงและเงา
G.lightOrig = {
    Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
    GlobalShadows = Lighting.GlobalShadows, FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart,
    ClockTime = Lighting.ClockTime,
}
local atmoOrig = {}
function G.restoreFog()
    Lighting.FogEnd = G.lightOrig.FogEnd; Lighting.FogStart = G.lightOrig.FogStart
    for a, o in pairs(atmoOrig) do
        if a.Parent then a.Density = o.Density; a.Haze = o.Haze end
    end
end
function G.restoreBright()
    Lighting.Brightness = G.lightOrig.Brightness; Lighting.Ambient = G.lightOrig.Ambient
    Lighting.OutdoorAmbient = G.lightOrig.OutdoorAmbient; Lighting.GlobalShadows = G.lightOrig.GlobalShadows
end
task.spawn(function()
    while alive do
        task.wait(0.5)
        pcall(function()
            if S.noFog then
                Lighting.FogEnd = 1e9; Lighting.FogStart = 1e9
                for _, a in ipairs(Lighting:GetChildren()) do
                    if a:IsA("Atmosphere") then
                        if not atmoOrig[a] then atmoOrig[a] = { Density = a.Density, Haze = a.Haze } end
                        a.Density = 0; a.Haze = 0
                    end
                end
            end
            if S.bright then
                Lighting.Brightness = 3; Lighting.GlobalShadows = false
                Lighting.Ambient = Color3.fromRGB(170, 170, 170); Lighting.OutdoorAmbient = Color3.fromRGB(170, 170, 170)
            end
            if S.dayLock then Lighting.ClockTime = 14 end
        end)
    end
end)

----------------------------------------------------------------
-- ฟีเจอร์: รักษา / กิน / ฟาร์ม / คิลออร่า / สัตว์เลี้ยง / กล่อง / ตกปลา
----------------------------------------------------------------
local function findInContainer(container, patterns)
    if not container then return nil end
    local children = container:GetChildren()
    for _, p in ipairs(patterns) do
        local pl = p:lower()
        for _, item in ipairs(children) do
            if item.Name:lower() == pl and not item.Name:lower():find("rotten", 1, true) then
                return item
            end
        end
    end
    for _, p in ipairs(patterns) do
        local pl = p:lower()
        for _, item in ipairs(children) do
            if item.Name:lower():find(pl, 1, true) and not item.Name:lower():find("rotten", 1, true) then
                return item
            end
        end
    end
    return nil
end

local SACK_NAMES = { "Santa Sack", "Giant Sack", "Infernal Sack", "Good Sack", "Old Sack" }

local function tryConsumeInstance(item)
    if not (item and item.Parent) then return false end
    -- ลองถือไอเทมก่อน + เรียก RequestConsumeItem:InvokeServer(item)
    G.callRemote("EquipItemHandle", "FireAllClients", item)
    local ok = G.callRemote("RequestConsumeItem", item)
    if ok then
        task.wait(0.06)
        if not item.Parent then return true end
    end
    local c = G.getChar()
    if item:IsA("Tool") or (c and item.Parent == c) then
        G.equip(item)
        task.wait(0.08)
        pcall(function()
            if item:IsA("Tool") then item:Activate() end
        end)
        G.callRemote("RequestConsumeItem", item)
        return true
    end
    return ok and true or false
end

local function consumeBest(names)
    local inv = G.inventoryFolder()

    -- 1) ตรวจใน Inventory (ช่องเก็บของหลักของเกม)
    local invItem = findInContainer(inv, names)
    if invItem then
        return tryConsumeInstance(invItem)
    end

    -- 2) ตรวจใน Character และ Backpack
    local c = G.getChar()
    local charItem = findInContainer(c, names)
    if charItem then
        return tryConsumeInstance(charItem)
    end

    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    local bpItem = findInContainer(bp, names)
    if bpItem then
        return tryConsumeInstance(bpItem)
    end

    -- 3) ตรวจในถุงเก็บของ (ItemBag / Sack) -> หยิบออกจากถุงแล้วรอกินทันที
    local bag = LocalPlayer:FindFirstChild("ItemBag")
    local bagItem = findInContainer(bag, names)
    if bagItem then
        if tryConsumeInstance(bagItem) and not bagItem.Parent then
            return true
        end
        local sack = G.findTool(SACK_NAMES, false)
        if sack then
            local targetName = bagItem.Name
            G.callRemote("RequestBagDropItem", sack, bagItem)
            local t0 = os.clock()
            local dropped = nil
            while alive and (os.clock() - t0) < 0.45 do
                dropped = findInContainer(G.itemsFolder(), { targetName })
                if dropped then break end
                task.wait(0.04)
            end
            if dropped then
                return tryConsumeInstance(dropped)
            end
        end
        return true
    end

    -- 4) ตรวจไอเทมบนพื้น (Workspace.Items) -> ดึงมาประชิดตัวด้วย TempStorage sync แล้วสั่งกิน/ใช้ทันที
    local hrp = G.getHRP()
    if hrp then
        for _, n in ipairs(names) do
            if not tostring(n):lower():find("rotten", 1, true) then
                local list = G.findItems(n)
                if #list > 0 then
                    table.sort(list, function(a, b)
                        return G.dist(G.posOf(a) or hrp.Position, hrp.Position) < G.dist(G.posOf(b) or hrp.Position, hrp.Position)
                    end)
                    local groundItem = list[1]
                    if groundItem and groundItem.Parent then
                        if G.dist(G.posOf(groundItem) or hrp.Position, hrp.Position) > 10 then
                            G.moveItem(groundItem, hrp.CFrame * CFrame.new(0, 0.5, -2.5))
                            task.wait(0.06)
                        end
                        G.callRemote("RequestConsumeItem", groundItem)
                        task.wait(0.06)
                        if groundItem.Parent then
                            G.callRemote("RequestHotbarItem", groundItem)
                            task.wait(0.08)
                            local hotItem = findInContainer(inv, { groundItem.Name })
                            if hotItem then
                                tryConsumeInstance(hotItem)
                            end
                        end
                        return true
                    end
                end
            end
        end
    end

    return false
end

G.healWarned = false
local lastHealAttempt = 0
function G.healTick()
    local hum = G.getHum()
    if not hum or hum.Health <= 0 or hum.MaxHealth <= 0 then return end
    local hpPct = (hum.Health / hum.MaxHealth) * 100
    if hpPct > S.healPct then
        G.healWarned = false
        return
    end
    if os.clock() - lastHealAttempt < 0.45 then return end
    lastHealAttempt = os.clock()

    if consumeBest({ "MedKit", "Medkit", "Bandage" }) then
        G.healWarned = false
    elseif not G.healWarned then
        G.healWarned = true
        UI.notify("ไม่พบผ้าพันแผล/ชุดปฐมพยาบาล (ในตัว/ถุง/พื้น)")
    end
end

G.hungerWarned = false
local function normalizeHunger(val, maxVal)
    if type(val) ~= "number" then return nil end
    if type(maxVal) == "number" and maxVal > 0 then
        return math.clamp((val / maxVal) * 100, 0, 100)
    end
    if val > 0 and val <= 1.001 then
        return math.clamp(val * 100, 0, 100)
    end
    return math.clamp(val, 0, 100)
end

local cachedHungerBar = nil
local function getHunger()
    local c = G.getChar()
    local hum = G.getHum()
    for _, targetObj in ipairs({ LocalPlayer, c, hum }) do
        if targetObj then
            for _, attrName in ipairs({ "Hunger", "Food", "Saturation", "Stomach" }) do
                local v = targetObj:GetAttribute(attrName)
                if type(v) == "number" then
                    return normalizeHunger(v, targetObj:GetAttribute("Max" .. attrName))
                end
            end
        end
    end

    for _, rootObj in ipairs({ LocalPlayer, c }) do
        if rootObj then
            for _, d in ipairs(rootObj:GetDescendants()) do
                if (d:IsA("NumberValue") or d:IsA("IntValue")) then
                    local nl = d.Name:lower()
                    if nl:find("hunger", 1, true) or nl == "food" then
                        return normalizeHunger(d.Value, 100)
                    end
                end
            end
        end
    end

    if cachedHungerBar and cachedHungerBar.Parent then
        if cachedHungerBar:IsA("TextLabel") then
            local a, b = cachedHungerBar.Text:match("(%d+%.?%d*)%s*/%s*(%d+%.?%d*)")
            if a and b and tonumber(b) and tonumber(b) > 0 then
                return normalizeHunger(tonumber(a), tonumber(b))
            end
            local pct = cachedHungerBar.Text:match("(%d+%.?%d*)%s*%%")
            if pct then return math.clamp(tonumber(pct), 0, 100) end
        elseif cachedHungerBar:IsA("GuiObject") then
            local sx = cachedHungerBar.Size.X.Scale
            if sx >= 0 and sx <= 1.05 then
                return math.clamp(sx * 100, 0, 100)
            end
        end
    end

    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if pg then
        for _, guiObj in ipairs(pg:GetDescendants()) do
            local nl = guiObj.Name:lower()
            local pnl = guiObj.Parent and guiObj.Parent.Name:lower() or ""
            if nl:find("hunger", 1, true) or pnl:find("hunger", 1, true) or nl:find("stomach", 1, true) then
                if guiObj:IsA("TextLabel") then
                    local a, b = guiObj.Text:match("(%d+%.?%d*)%s*/%s*(%d+%.?%d*)")
                    if a and b and tonumber(b) and tonumber(b) > 0 then
                        cachedHungerBar = guiObj
                        return normalizeHunger(tonumber(a), tonumber(b))
                    end
                    local pct = guiObj.Text:match("(%d+%.?%d*)%s*%%")
                    if pct then
                        cachedHungerBar = guiObj
                        return math.clamp(tonumber(pct), 0, 100)
                    end
                elseif (guiObj:IsA("Frame") or guiObj:IsA("ImageLabel")) and (nl:find("fill", 1, true) or nl:find("bar", 1, true) or nl:find("progress", 1, true) or pnl:find("hunger", 1, true)) then
                    local sx = guiObj.Size.X.Scale
                    if sx >= 0 and sx <= 1.05 and guiObj.AbsoluteSize.X > 4 then
                        cachedHungerBar = guiObj
                        return math.clamp(sx * 100, 0, 100)
                    end
                end
            end
        end
    end

    return nil
end

local EAT_ORDER = {
    "Cooked Steak", "Cooked Ribs", "Stew", "Cake", "Cooked Morsel",
    "Cooked Mackerel", "Cooked Salmon", "Pumpkin", "Carrot", "Corn",
    "Apple", "Berry", "Chili", "Steak", "Ribs", "Morsel", "Mackerel", "Salmon"
}

local lastAutoEatTime = 0
function G.eatTick()
    local h = getHunger()
    if h then
        if h <= S.eatPct and os.clock() - lastAutoEatTime >= 1.0 then
            if consumeBest(S.foodChoice and { S.foodChoice } or EAT_ORDER) then
                lastAutoEatTime = os.clock()
            end
        end
        return
    end
    if os.clock() - lastAutoEatTime >= 6 then
        if consumeBest(S.foodChoice and { S.foodChoice } or EAT_ORDER) then
            lastAutoEatTime = os.clock()
        end
    end
end

local lastNoHungerEat = 0
function G.noHungerTick()
    if not S.noHunger then return end
    pcall(function()
        local c = G.getChar()
        for _, targetObj in ipairs({ LocalPlayer, c }) do
            if targetObj then
                for _, attrName in ipairs({ "Hunger", "Food", "Saturation", "Stomach" }) do
                    local v = targetObj:GetAttribute(attrName)
                    if type(v) == "number" then
                        local maxV = targetObj:GetAttribute("Max" .. attrName)
                        targetObj:SetAttribute(attrName, type(maxV) == "number" and maxV or (v <= 1 and 1 or 100))
                    end
                end
                for _, d in ipairs(targetObj:GetDescendants()) do
                    if (d:IsA("NumberValue") or d:IsA("IntValue")) and d.Name:lower():find("hunger", 1, true) then
                        d.Value = 100
                    end
                end
            end
        end
    end)

    local h = getHunger()
    if h then
        if h < 90 and os.clock() - lastNoHungerEat >= 1.0 then
            if consumeBest(S.foodChoice and { S.foodChoice } or EAT_ORDER) then
                lastNoHungerEat = os.clock()
            end
        end
    elseif os.clock() - lastNoHungerEat >= 4 then
        if consumeBest(S.foodChoice and { S.foodChoice } or EAT_ORDER) then
            lastNoHungerEat = os.clock()
        end
    end
end

end

local function isInfectedTree(m)
    return m.Name:lower():find("webbed", 1, true) ~= nil or m:GetAttribute("Infected") == true
end
local Farm = {}

do
    G.WEAPONS = {
        "Admin Axe", "Woodsman's Axe", "Strong Axe", "Good Axe", "Old Axe", "Corrupted Axe", "Ice Axe", "Chainsaw",
        "Trident", "Poison Spear", "Infernal Sword", "Cultist King Mace", "Spear", "Katana", "Laser Sword", "Ice Sword", "Morningstar", "Scythe",
    }
    local MAX_PARALLEL = 10

    local trees, blacklist, busy, active = {}, {}, {}, 0
    G.weaponWarned = false

    local function getWeapons()
        local list, seen = {}, {}
        local tools = G.allTools()
        for _, name in ipairs(G.WEAPONS) do
            for _, t in ipairs(tools) do
                if not seen[t] and t.Name:lower() == name:lower() then
                    seen[t] = true; list[#list + 1] = t
                end
            end
        end
        if #list == 0 then
            for _, t in ipairs(tools) do
                local nl = t.Name:lower()
                if not seen[t] and (nl:find("axe", 1, true) or nl:find("chainsaw", 1, true) or nl:find("sword", 1, true) or nl:find("spear", 1, true)) then
                    seen[t] = true; list[#list + 1] = t
                end
            end
        end
        return list
    end

    local function ownerOf(tool)
        local o = tool and tool:FindFirstChild("Owner")
        return (o and o.Value) or LocalPlayer.UserId
    end

    local function equipWeapon(tool)
        if not tool then return false end
        G.callRemote("EquipItemHandle", "FireAllClients", tool)
        G.equip(tool)
        return true
    end

    local function hitTree(tree, tool, n, owner)
        if not (tree and tree.Parent and tool) then return false end
        local r = G.getRemote("ToolDamageObject")
        if not r then return false end
        local hrp = G.getHRP()
        local pv = tree:GetPivot()
        local cf = (hrp and G.dist(hrp.Position, pv.Position) <= 35)
            and hrp.CFrame
            or CFrame.new(pv.Position + Vector3.new(math.random(-4, 4), 2, math.random(-4, 4)), pv.Position)
        local ok = pcall(function()
            if r:IsA("RemoteFunction") then
                return r:InvokeServer(tree, tool, tostring(n) .. "_" .. tostring(owner), cf)
            else
                r:FireServer(tree, tool, tostring(n) .. "_" .. tostring(owner), cf)
                return true
            end
        end)
        return ok
    end

    local function healthOf(m)
        local h, mh = m:GetAttribute("Health"), m:GetAttribute("MaxHealth")
        if h == nil then
            local hum = m:FindFirstChildOfClass("Humanoid")
            if hum then h, mh = hum.Health, hum.MaxHealth end
        end
        return h, mh
    end

    local function isTreeModel(m)
        if not (m and m.Parent and m:IsA("Model")) then return false end
        local nl = m.Name:lower()
        if nl:find("spider", 1, true) or nl:find("sapling", 1, true) or nl:find("acorn", 1, true)
            or nl:find("house", 1, true) or nl:find("stump", 1, true) or nl:find("log", 1, true) then
            return false
        end
        if not (nl:find("tree", 1, true) or nl:find("pine", 1, true) or nl:find("oak", 1, true) or nl:find("birch", 1, true) or nl:find("spruce", 1, true)) then
            return false
        end
        -- ต้องมี BasePart จริง (กันโฟลเดอร์ชื่อ Tree)
        if not m:FindFirstChildWhichIsA("BasePart", true) then
            return false
        end
        return true
    end

    local function canTarget(m, ignoreFlags)
        if not isTreeModel(m) then return false end
        if not ignoreFlags then
            if isInfectedTree(m) then
                if not S.chopInfected then return false end
            elseif not S.autoChop then
                return false
            end
        end
        return true
    end

    local function scan(ignoreFlags)
        local out, seen = {}, {}
        local function collectFrom(rootContainer)
            if not rootContainer then return end
            for _, m in ipairs(rootContainer:GetDescendants()) do
                if not seen[m] and m.Parent and canTarget(m, ignoreFlags) then
                    seen[m] = true
                    local h = healthOf(m)
                    -- ต้นไม้ที่ยังไม่เคยถูกตีจะมี Attribute Health == nil -> ถือว่ายังมีชีวิตอยู่!
                    if h == nil or (type(h) == "number" and h > 0) then
                        out[#out + 1] = m
                    end
                end
            end
        end
        collectFrom(G.mapFolder())
        collectFrom(Workspace:FindFirstChild("Structures"))
        return out
    end

    local esp = {}
    local function makeESP(tree)
        if esp[tree] then return esp[tree] end
        local adornee = tree:IsA("BasePart") and tree or tree:FindFirstChildWhichIsA("BasePart", true)
        if not adornee then return nil end
        local hl = Instance.new("Highlight")
        hl.FillColor = Color3.fromRGB(72, 232, 134); hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.FillTransparency = 0.35; hl.OutlineTransparency = 0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = tree
        local bb = Instance.new("BillboardGui")
        bb.Adornee = adornee; bb.Size = UDim2.new(0, 180, 0, 56); bb.StudsOffset = Vector3.new(0, 10, 0)
        bb.AlwaysOnTop = true; bb.LightInfluence = 0; bb.Parent = tree
        local name = Instance.new("TextLabel")
        name.Size = UDim2.new(1, 0, 0.35, 0); name.BackgroundTransparency = 1
        name.TextColor3 = Color3.new(1, 1, 1); name.TextStrokeTransparency = 0
        name.Font = Enum.Font.GothamBold; name.TextSize = 14
        name.Text = tree.Name; name.Parent = bb
        local back = Instance.new("Frame")
        back.Size = UDim2.new(0.9, 0, 0.24, 0); back.Position = UDim2.new(0.05, 0, 0.38, 0)
        back.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15); back.BorderSizePixel = 1
        back.BorderColor3 = Color3.new(1, 1, 1); back.Parent = bb
        local bar = Instance.new("Frame")
        bar.Size = UDim2.new(1, 0, 1, 0); bar.BackgroundColor3 = Color3.fromRGB(72, 232, 134)
        bar.BorderSizePixel = 0; bar.Parent = back
        local txt = Instance.new("TextLabel")
        txt.Size = UDim2.new(1, 0, 0.32, 0); txt.Position = UDim2.new(0, 0, 0.68, 0)
        txt.BackgroundTransparency = 1; txt.TextColor3 = Color3.new(1, 1, 1)
        txt.TextStrokeTransparency = 0; txt.Font = Enum.Font.Gotham; txt.TextSize = 12; txt.Parent = bb
        esp[tree] = { hl = hl, bb = bb, bar = bar, txt = txt }
        return esp[tree]
    end
    local function updateESP(e, h, mh)
        if not (e and e.bar and e.bar.Parent) then return end
        mh = (mh and mh > 0) and mh or 50
        local ratio = math.clamp(h / mh, 0, 1)
        local col = Color3.fromHSV(math.clamp(ratio * 0.33, 0, 0.33), 1, 1)
        e.bar.Size = UDim2.new(ratio, 0, 1, 0); e.bar.BackgroundColor3 = col; e.hl.FillColor = col
        e.txt.Text = string.format("%d / %d (%d%%)", math.floor(h), math.floor(mh), math.floor(ratio * 100))
    end
    local function removeESP(tree)
        local e = esp[tree]
        if not e then return end
        esp[tree] = nil
        pcall(function() e.hl:Destroy() end)
        pcall(function() e.bb:Destroy() end)
    end
    local function clearESP()
        for tree in pairs(esp) do removeESP(tree) end
    end

    local function inRange(tree)
        local p, hrp = G.posOf(tree), G.getHRP()
        return p ~= nil and hrp ~= nil and G.dist(p, hrp.Position) <= math.max(S.chopDist, 45)
    end

    -- วาร์ปเข้าใกล้ต้นไม้ในระยะตีจริง (7 หน่วย) แทนการลอยสูง 40 หน่วย
    local function tpNearTree(tree)
        local hrp, p = G.getHRP(), G.posOf(tree)
        if hrp and p then
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.CFrame = CFrame.new(p + Vector3.new(0, 6, 5), p)
        end
    end

    local function chopActive() return S.autoChop or S.chopInfected end

    local function worker(tree, weapons, startIdx)
        busy[tree] = true; active += 1
        local idx = startIdx
        local weapon = weapons[idx]
        local ok, err = pcall(function()
            local owner = ownerOf(weapon)
            local e = makeESP(tree)
            local h0, mh0 = healthOf(tree)
            local lastH = h0
            local noDmgHits = 0
            if not equipWeapon(weapon) then return end
            local n = 1
            while alive and chopActive() and tree.Parent and n <= S.chopMaxHits do
                local h, mh = healthOf(tree)
                if type(h) == "number" then
                    if h <= 0 then break end
                    updateESP(e, h, mh or mh0 or 50)
                    if lastH ~= nil and h >= lastH then
                        noDmgHits += 1
                    else
                        noDmgHits = 0
                    end
                    lastH = h
                else
                    -- Health เป็น nil ก่อนตีครั้งแรก -> แสดงเต็มหลอดและตีต่อได้เลย
                    updateESP(e, mh0 or 50, mh0 or 50)
                    noDmgHits += 1
                end

                -- ถ้าตี 6 ครั้งติดแล้วเลือดไม่ลดเลย (เช่น ต้นใหญ่เกินระดับขวาน) ให้พักต้นนี้ 15 วินาที
                if noDmgHits >= 6 then
                    blacklist[tree] = os.clock() + 15
                    break
                end

                if S.chopTP then
                    if not inRange(tree) then tpNearTree(tree); task.wait(0.18) end
                elseif not inRange(tree) then
                    break
                end

                if not hitTree(tree, weapon, n, owner) then
                    idx = (idx % #weapons) + 1
                    weapon = weapons[idx]
                    if weapon then owner = ownerOf(weapon); equipWeapon(weapon) end
                end
                n += 1
                task.wait(0.03)
            end
        end)
        if not ok then warn("[เรื่องโปร Hub | ProScript] " .. tostring(err)) end
        removeESP(tree)
        busy[tree] = nil; active -= 1
    end

    local function farmTick()
        local hrp = G.getHRP()
        if not hrp then return end
        local weapons = getWeapons()
        if #weapons == 0 then
            if not G.weaponWarned then G.weaponWarned = true; UI.notify("ไม่พบขวาน/อาวุธในช่องเก็บของ") end
            return
        end
        local found, now = scan(false), os.clock()
        local cand = {}
        for _, t in ipairs(found) do
            if t.Parent and not busy[t] and (blacklist[t] or 0) < now then
                local p = G.posOf(t)
                if p then
                    local d = G.dist(p, hrp.Position)
                    if S.chopTP or d <= S.chopDist then cand[#cand + 1] = { t = t, d = d } end
                end
            end
        end
        table.sort(cand, function(a, b) return a.d < b.d end)
        local widx = 1
        for _, c in ipairs(cand) do
            if not (alive and chopActive()) or active >= MAX_PARALLEL then break end
            local startIdx = widx
            widx = (widx % #weapons) + 1
            task.spawn(worker, c.t, weapons, startIdx)
            task.wait(0.06)
        end
    end

    local chopRunning = false
    function Farm.ensureLoop()
        if chopRunning then return end
        chopRunning = true
        G.weaponWarned = false
        task.spawn(function()
            while alive and chopActive() do
                local ok, err = pcall(farmTick)
                if not ok then warn("[เรื่องโปร Hub | ProScript] " .. tostring(err)) end
                task.wait(0.35)
            end
            chopRunning = false
        end)
    end

    function Farm.refresh() trees = scan(true) end
    function Farm.count() return #trees end
    function Farm.reset() blacklist = {} end
    function Farm.nearest()
        local hrp = G.getHRP()
        if not hrp then return nil end
        local best, bd
        for _, t in ipairs(trees) do
            if t.Parent then
                local p = G.posOf(t)
                if p then
                    local d = G.dist(p, hrp.Position)
                    if not bd or d < bd then best, bd = t, d end
                end
            end
        end
        return best
    end

    local clipBV, clipOn = nil, false
    local function clipOff()
        if clipBV then pcall(function() clipBV:Destroy() end); clipBV = nil end
        local hum = G.getHum()
        if hum then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
                hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
            end)
        end
    end
    track(RunService.Stepped:Connect(function()
        local need = S.explore or S.autoLoadMap or (S.chopTP and chopActive())
        if not need then
            if clipOn then clipOn = false; clipOff() end
            return
        end
        clipOn = true
        local c, hrp, hum = G.getChar(), G.getHRP(), G.getHum()
        if not (c and hrp and hum) then return end
        if not (clipBV and clipBV.Parent) then
            clipBV = Instance.new("BodyVelocity")
            clipBV.Name = "BodyClip"
            clipBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            clipBV.Velocity = Vector3.zero
            clipBV.Parent = hrp
        end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
        local st = hum:GetState()
        if st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Freefall then
            hum:ChangeState(Enum.HumanoidStateType.Running)
        end
    end))

    local EXPLORE = { radius = 10, radiusStep = 30, angleStep = 30, linearSpeed = 400, height = 150, offset = 30 }
    local exploreTween, exploreRunning = nil, false

    local function centerPos()
        local map = G.mapFolder()
        local cg = map and map:FindFirstChild("Campground")
        local mf = cg and cg:FindFirstChild("MainFire")
        local c = mf and mf:FindFirstChild("Center")
        if c and c:IsA("BasePart") then return c.Position end
        return G.firePos() or Vector3.zero
    end

    function Farm.isExploring() return exploreRunning end

    function Farm.startExplore(flagKey, once, doneMsg)
        flagKey = flagKey or "explore"
        if exploreRunning then return false end
        exploreRunning = true
        local center = centerPos()
        task.spawn(function()
            local radius, finished = EXPLORE.radius, false
            while alive and S[flagKey] do
                for angle = 0, 360 - EXPLORE.angleStep, EXPLORE.angleStep do
                    if not (alive and S[flagKey]) then break end
                    local hrp = G.getHRP()
                    if not hrp then task.wait(0.5); continue end
                    local a = math.rad(angle)
                    local target = Vector3.new(center.X + math.cos(a) * radius, EXPLORE.height, center.Z + math.sin(a) * radius)
                    local t = math.max((radius * math.rad(EXPLORE.angleStep)) / EXPLORE.linearSpeed, 0.02)
                    exploreTween = TweenService:Create(hrp, TweenInfo.new(t, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), { CFrame = CFrame.new(target) })
                    exploreTween:Play()
                    exploreTween.Completed:Wait()
                    exploreTween = nil
                end
                radius += EXPLORE.radiusStep
                if radius > S.exploreMax then
                    if once then finished = true; break end
                    radius = EXPLORE.radius
                end
            end
            exploreRunning = false
            if finished and alive then
                Farm.stopExplore(flagKey)
                UI.notify(doneMsg or "โหลดแมพครบแล้ว")
            end
        end)
        return true
    end

    function Farm.stopExplore(flagKey)
        S[flagKey or "explore"] = false
        if exploreTween then pcall(function() exploreTween:Cancel() end); exploreTween = nil end
        local hrp = G.getHRP()
        if hrp then hrp.CFrame = CFrame.new(centerPos() + Vector3.new(0, EXPLORE.offset, 0)) end
    end

    function Farm.cleanup()
        if exploreTween then pcall(function() exploreTween:Cancel() end); exploreTween = nil end
        clearESP()
        clipOff()
    end
end

local RAW = { "Morsel", "Steak", "Ribs", "Mackerel", "Salmon" }
function G.cookTick()
    local fire, fp = G.getFire(), G.firePos()
    if not fp then return end
    local touchZone = G.fireTouchPart()
    local n = 0
    for _, it in ipairs(G.findItems(RAW)) do
        local p = G.posOf(it)
        if p and G.dist(p, fp) > 4.5 then
            local cookCF = CFrame.new(fp + Vector3.new(G.rnd(0.6), 0.5, G.rnd(0.6)))
            G.moveItem(it, cookCF, touchZone)
            if fire then G.callRemote("RequestCookItem", fire, it) end
            G.callRemote("RequestCookItem", it)
            n += 1
            if n >= 5 then break end
            task.wait(0.08)
        end
    end
end

local function collectNearest(list, remoteName)
    local hrp = G.getHRP()
    if not hrp then return end
    table.sort(list, function(a, b)
        return G.dist(G.posOf(a) or Vector3.zero, hrp.Position) < G.dist(G.posOf(b) or Vector3.zero, hrp.Position)
    end)
    local n = 0
    for _, it in ipairs(list) do
        local p = G.posOf(it)
        if p then
            if G.dist(p, hrp.Position) > 35 then
                hrp.CFrame = CFrame.new(p + Vector3.new(0, 4, 0))
                task.wait(0.12)
            end
            G.callRemote(remoteName, it)
            n += 1
            if n >= 6 then break end
            task.wait(0.08)
        end
    end
end
function G.coinTick() collectNearest(G.findItems("~Coin"), "RequestCollectCoints") end
function G.flowerTick()
    local out, map = {}, G.mapFolder()
    local fol = map and map:FindFirstChild("Foliage")
    if fol then
        for _, m in ipairs(fol:GetChildren()) do
            if m.Name:find("Flower") then out[#out + 1] = m end
        end
    end
    collectNearest(out, "RequestPickFlower")
end

-- Instant Interact (ProximityPrompt)
track(ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
    if S.instantInteract and prompt then
        pcall(function()
            prompt.HoldDuration = 0
            if type(fireproximityprompt) == "function" then
                fireproximityprompt(prompt)
            end
        end)
    end
end))

local MELEE = {
    "Brutal BattleAxe", "Laser Sword", "Infernal Sword", "Katana", "Ice Sword", "Morningstar",
    "Bee Stinger Spear", "Poison Spear", "Spear", "Shadow Dagger", "Kunai",
    "Admin Axe", "Woodsman's Axe", "Strong Axe", "Good Axe", "Old Axe", "Corrupted Axe", "Ice Axe", "Chainsaw", "Scythe",
}
local function mobAlive(m)
    if not m.Parent then return false end
    local h = m:GetAttribute("Health")
    if type(h) == "number" and h <= 0 then return false end
    local hum = m:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health <= 0 then return false end
    return true
end
local function pickWeapon()
    local exact = G.findTool(MELEE, true)
    if exact then return exact end
    for _, t in ipairs(G.allTools()) do
        local nl = t.Name:lower()
        if nl:find("axe", 1, true) or nl:find("sword", 1, true) or nl:find("spear", 1, true)
            or nl:find("katana", 1, true) or nl:find("mace", 1, true) or nl:find("scythe", 1, true)
            or nl:find("dagger", 1, true) or nl:find("chainsaw", 1, true) then
            return t
        end
    end
    return nil
end
G.weaponWarned = false
function G.killTick()
    local folder, hrp = G.charactersFolder(), G.getHRP()
    if not (folder and hrp) then return end
    local weapon = pickWeapon()
    if not weapon then
        if not G.weaponWarned then G.weaponWarned = true; UI.notify("ไม่พบอาวุธ/ขวานในช่องเก็บของ") end
        return
    end
    G.equip(weapon)
    local list = {}
    for _, m in ipairs(folder:GetChildren()) do
        if m:IsA("Model") and m ~= G.getChar() and mobAlive(m)
            and not m:GetAttribute("Owner") and not m:GetAttribute("OwnerId") and m:GetAttribute("Tamed") ~= true then
            local p = G.posOf(m)
            if p then
                local d = G.dist(p, hrp.Position)
                if d <= S.killRange then list[#list + 1] = { m = m, d = d, p = p } end
            end
        end
    end
    table.sort(list, function(a, b) return a.d < b.d end)
    if S.killTP and list[1] and list[1].d > 14 then
        hrp.CFrame = CFrame.new(list[1].p + Vector3.new(0, 3, 6), list[1].p)
        task.wait(0.08)
    end
    for i = 1, math.min(#list, 8) do
        G.damage(list[i].m, weapon, false)
    end
end

function G.fuelTick()
    local fp = G.firePos()
    if not fp then return end
    local logs = G.findItems("Log")
    table.sort(logs, function(a, b)
        return G.dist(G.posOf(a) or Vector3.zero, fp) < G.dist(G.posOf(b) or Vector3.zero, fp)
    end)
    local n = 0
    for _, it in ipairs(logs) do
        if it.Parent and G.burnItem(it) then
            n += 1
            task.wait(0.06)
            if n >= 5 then break end
        end
    end
end

local F = {}
F.scanCache = {}
function F.depthOf(inst)
    local n = 0
    while inst.Parent do n += 1; inst = inst.Parent end
    return n
end
function F.scanMap(patterns, ttl)
    local key = type(patterns) == "table" and table.concat(patterns, "|") or patterns
    local c = F.scanCache[key]
    if c and os.clock() - c.t < (ttl or 8) then
        local alive2 = {}
        for _, x in ipairs(c.list) do if x.Parent then alive2[#alive2 + 1] = x end end
        c.list = alive2
        return alive2
    end
    local out = {}
    local function consider(d)
        if (d:IsA("Model") or d:IsA("BasePart")) and G.nameMatches(d.Name, patterns) and G.posOf(d) then
            out[#out + 1] = d
        end
    end
    local map = G.mapFolder()
    if map then
        for _, ch in ipairs(map:GetChildren()) do
            if ch.Name ~= "Foliage" and ch.Name ~= "Ground" then
                consider(ch)
                for _, d in ipairs(ch:GetDescendants()) do consider(d) end
            end
        end
    end
    local cf = G.charactersFolder()
    if cf then for _, ch in ipairs(cf:GetChildren()) do consider(ch) end end
    for _, ch in ipairs(Workspace:GetChildren()) do
        if ch.Name ~= "Map" and ch.Name ~= "Characters" and ch.Name ~= "Items" and ch.Name ~= "Camera"
            and not Players:GetPlayerFromCharacter(ch) then
            consider(ch)
        end
    end
    F.scanCache[key] = { t = os.clock(), list = out }
    return out
end
function F.findPlace(patterns)
    local best, bd
    for _, x in ipairs(F.scanMap(patterns, 30)) do
        local d = F.depthOf(x)
        if not bd or d < bd then best, bd = x, d end
    end
    return best
end

F.PLACE_TH = {
    ["Jungle Temple"] = "วิหารป่า", ["Jungle Fight Pit"] = "ลานประลองป่า", ["Jungle Mammoth Ruins"] = "ซากแมมมอธป่า",
    ["Jungle MiniTemple1"] = "วิหารเล็ก 1", ["Jungle MiniTemple2"] = "วิหารเล็ก 2",
    ["Jungle MiniTemple3"] = "วิหารเล็ก 3", ["Jungle MiniTemple4"] = "วิหารเล็ก 4",
    ["Cave Entrance1"] = "ปากถ้ำ 1", ["Cave Entrance2"] = "ปากถ้ำ 2", ["Cave Entrance3"] = "ปากถ้ำ 3",
    ["Cave Entrance4"] = "ปากถ้ำ 4", ["Cave Entrance5"] = "ปากถ้ำ 5", ["Pond"] = "บ่อน้ำ",
}
F.PLACE_DUMP = {
    { "Jungle Temple", 120, 1160 }, { "Jungle Fight Pit", 160, 600 }, { "Jungle Mammoth Ruins", 40, 920 },
    { "Jungle MiniTemple1", -200, 1160 }, { "Jungle MiniTemple2", 320, 840 },
    { "Jungle MiniTemple3", 440, 1160 }, { "Jungle MiniTemple4", -120, 840 }, { "Cave Entrance1", -200, -480 },
    { "Cave Entrance2", -640, -480 }, { "Cave Entrance3", -840, -680 }, { "Cave Entrance4", -840, -840 },
    { "Cave Entrance5", -1120, -720 }, { "Pond", 80, -40 }, { "Pond", 200, 1000 }, { "Pond", -240, 80 },
    { "Pond", -160, -40 }, { "Pond", 160, 240 }, { "Pond", 240, 280 }, { "Pond", -120, -280 },
    { "Pond", -120, -240 }, { "Pond", -280, 120 }, { "Pond", 240, -120 }, { "Pond", 0, -200 },
    { "Pond", -80, 440 }, { "Pond", -360, -280 }, { "Pond", -440, 120 },
}
F.CAVE_EXIT = {
    CFrame.new(-198.600, 0.686, -463.400), CFrame.new(-623.400, -0.303, -481.400), CFrame.new(-823.400, 2.516, -681.400), CFrame.new(-838.600, 2.840, -823.400), CFrame.new(-1103.400, 0.301, -721.400),
}
F.CAVE_ENTRANCE1 = CFrame.new(10237.692, -617.05, -187)

function F.mapPlaces()
    local out = {}
    local m = RS:FindFirstChild("Map")
    if m then
        for _, c in ipairs(m:GetChildren()) do
            local pos = c:GetAttribute("Position")
            local base = c.Name:gsub("%.%d+$", "")
            if typeof(pos) == "Vector3" and not c:GetAttribute("Cave") and not base:find("Halloween") then
                out[#out + 1] = { base = base, th = F.PLACE_TH[base] or base, pos = pos }
            end
        end
    end
    if #out == 0 then
        for _, e in ipairs(F.PLACE_DUMP) do
            out[#out + 1] = { base = e[1], th = F.PLACE_TH[e[1]] or e[1], pos = Vector3.new(e[2], 0, e[3]) }
        end
    end
    return out
end

function F.tpGround(pos, labelText)
    local hrp = G.getHRP()
    if not hrp then return end
    hrp.CFrame = CFrame.new(pos.X, 150, pos.Z)
    task.wait(0.8)
    hrp = G.getHRP()
    if not hrp then return end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = { G.getChar() }
    local hit = Workspace:Raycast(Vector3.new(pos.X, 400, pos.Z), Vector3.new(0, -800, 0), rp)
    hrp.CFrame = CFrame.new(pos.X, (hit and hit.Position.Y or 10) + 5, pos.Z)
    if labelText then UI.notify("วาร์ปไป " .. labelText) end
end

function F.tpPlaceBase(base)
    local hrp, best, bd = G.getHRP(), nil, nil
    for _, e in ipairs(F.mapPlaces()) do
        if e.base == base then
            local d = hrp and G.dist(e.pos, hrp.Position) or 0
            if not bd or d < bd then best, bd = e, d end
        end
    end
    if best then F.tpGround(best.pos, best.th) else UI.notify("ไม่พบ " .. (F.PLACE_TH[base] or base)) end
end

F.hlList = {}
function F.addHL(inst, color, tag)
    if not (inst and inst.Parent) or #F.hlList > 60 then return end
    local nm = "PROSCRIPT_HL_" .. tag
    if inst:FindFirstChild(nm) then return end
    local h = Instance.new("Highlight")
    h.Name = nm
    h.FillColor, h.OutlineColor = color, Color3.new(1, 1, 1)
    h.FillTransparency = 0.55
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.Adornee = inst
    h.Parent = inst
    F.hlList[#F.hlList + 1] = h
end
function F.clearHL(tag)
    for i = #F.hlList, 1, -1 do
        local h = F.hlList[i]
        if not h.Parent then
            table.remove(F.hlList, i)
        elseif tag == nil or h.Name == "PROSCRIPT_HL_" .. tag then
            h:Destroy(); table.remove(F.hlList, i)
        end
    end
end

function F.groundAt(pos)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ex = { G.getChar() }
    local it = G.itemsFolder()
    if it then ex[#ex + 1] = it end
    params.FilterDescendantsInstances = ex
    local r = Workspace:Raycast(pos + Vector3.new(0, 60, 0), Vector3.new(0, -200, 0), params)
    return r and r.Position or pos
end

function F.warpFire()
    local p = G.firePos()
    if not p then
        local pl = F.findPlace({ "~campground" })
        p = pl and G.posOf(pl)
    end
    if p then G.tpTo(CFrame.new(p + Vector3.new(0, 3, 6))); return true end
    return false
end

F.lowWarpT = 0
function F.lowHpTick()
    local hum, hrp = G.getHum(), G.getHRP()
    if not (hum and hrp) or hum.Health <= 0 or hum.MaxHealth <= 0 then return end
    if hum.Health / hum.MaxHealth * 100 > S.warpHP or os.clock() - F.lowWarpT < 8 then return end
    local p = G.firePos()
    if p and G.dist(p, hrp.Position) < 25 then return end
    F.lowWarpT = os.clock()
    F.warpFire()
end
F.nightWarped = false
function F.nightTick()
    local night = Workspace:GetAttribute("State") == "Night"
    if night and not F.nightWarped then
        F.nightWarped = true
        local hrp = G.getHRP()
        local p = G.firePos()
        if not (hrp and p and G.dist(p, hrp.Position) < 25) then F.warpFire() end
    elseif not night then
        F.nightWarped = false
    end
end

function F.perimeter(verts, n)
    local pts, total, edges = {}, 0, {}
    for i = 1, #verts do
        local a, b = verts[i], verts[i % #verts + 1]
        edges[i] = { a = a, b = b, len = (b - a).Magnitude }
        total += edges[i].len
    end
    for k = 0, n - 1 do
        local d = k / n * total
        for _, e in ipairs(edges) do
            if d <= e.len then pts[#pts + 1] = e.a:Lerp(e.b, d / e.len); break end
            d -= e.len
        end
    end
    return pts
end
function F.buildShape(kind)
    local center = G.firePos()
    local hrp = G.getHRP()
    if not center and hrp then center = hrp.Position end
    if not center then UI.notify("ไม่พบจุดศูนย์กลาง"); return end
    local R, n = S.buildRadius, S.buildCount
    local verts = {}
    if kind == "circle" then
        for i = 0, 23 do
            local a = i / 24 * math.pi * 2
            verts[#verts + 1] = center + Vector3.new(math.cos(a) * R, 0, math.sin(a) * R)
        end
    elseif kind == "triangle" then
        for i = 0, 2 do
            local a = math.rad(-90 + i * 120)
            verts[#verts + 1] = center + Vector3.new(math.cos(a) * R, 0, math.sin(a) * R)
        end
    else
        verts = {
            center + Vector3.new(R, 0, R), center + Vector3.new(R, 0, -R),
            center + Vector3.new(-R, 0, -R), center + Vector3.new(-R, 0, R),
        }
    end
    local logs = G.findItems("Log")
    if #logs == 0 then UI.notify("ไม่พบท่อนไม้ (Log) บนพื้น"); return end
    local pts = F.perimeter(verts, math.min(n, #logs))
    for i, pt in ipairs(pts) do
        local g = F.groundAt(pt)
        G.moveItem(logs[i], CFrame.new(g + Vector3.new(0, 1.2, 0)))
        task.wait(0.06)
    end
    UI.notify("วางท่อนไม้ " .. #pts .. " ท่อน")
end

function F.plantOne(item, pos)
    local hrp = G.getHRP()
    if not (item and item.Parent and hrp) then return false end
    local ip = G.posOf(item)
    if ip and G.dist(ip, hrp.Position) > 20 then
        hrp.CFrame = CFrame.new(ip + Vector3.new(0, 4, 0)); task.wait(0.15)
    end
    G.callRemote("RequestStartDraggingItem", item)
    local temp = RS:FindFirstChild("TempStorage")
    local t0 = os.clock()
    while alive and item.Parent and temp and item.Parent ~= temp and os.clock() - t0 < 1 do task.wait(0.05) end
    hrp = G.getHRP()
    if hrp and G.dist(pos, hrp.Position) > 15 then
        hrp.CFrame = CFrame.new(pos + Vector3.new(0, 4, 0)); task.wait(0.15)
    end
    G.callRemote("StopDraggingItem", item)
    local remoteName = item.Name:lower():find("acorn", 1, true) and "RequestPlantAcorn" or "RequestPlantItem"
    local ok = G.callRemote(remoteName, item, pos)
    return ok
end

function F.plantAll()
    if F.planting then UI.notify("กำลังปลูกอยู่ รอให้เสร็จก่อน"); return end
    local hrp = G.getHRP()
    if not hrp then return end
    local list = G.findItems({ "~sapling", "~acorn" })
    if #list == 0 then UI.notify("ไม่พบต้นกล้า (Sapling/Acorn) บนพื้น"); return end
    local origin, back = hrp.Position, hrp.CFrame
    F.planting = true
    local n = 0
    local ok, err = pcall(function()
        for _, it in ipairs(list) do
            if not alive then break end
            local pos = F.groundAt(origin + Vector3.new(G.rnd(10), 0, G.rnd(10)))
            if F.plantOne(it, pos) then n += 1 end
            task.wait(0.35)
        end
    end)
    local h = G.getHRP()
    if h then h.CFrame = back end
    F.planting = false
    if not ok then warn("[เรื่องโปร Hub | ProScript] " .. tostring(err)) end
    UI.notify("สั่งปลูก " .. n .. " ต้น")
end

local GOD_REMOTES = {
    ClientTriggerNPCAttack = true,
    NPCProjectileDamagePlayer = true,
    RamChargePlayer = true,
    CheckLightningDamage = true,
    DamagePlayer = true,
    JungleSpikeTrapDamage = true,
    HitByBatScream = true,
    TriggerArrowTrap = true,
    EatRottenEgg = true,
    OwlChasePlayer = true,
}

F.godWarned = false
local lastGodHeal = 0
function F.godTick()
    if not S.god then return end
    local hum = G.getHum()
    if hum and hum.Health > 0 and hum.Health < hum.MaxHealth then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            hum.Health = hum.MaxHealth
        end)
        if os.clock() - lastGodHeal >= 0.6 then
            lastGodHeal = os.clock()
            consumeBest({ "MedKit", "Medkit", "Bandage" })
        end
    end
    local h = getHunger()
    if h and h <= 30 then
        if consumeBest(EAT_ORDER) then
            F.godWarned = false
        elseif not F.godWarned then
            F.godWarned = true
            UI.notify("อมตะ: หลอดหิวต่ำ กรุณาพกอาหารหรือวางอาหารใกล้ตัว")
        end
    elseif h and h > 30 then
        F.godWarned = false
    end
end

-- ป้องกันเลือดลดและกันตายบน Client ตลอดเวลา (ทำงานร่วมกับ Remote Hook และทำงานได้แม้ไม่มี hookmetamethod)
local function bindGodCharacter(char)
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
    if not hum then return end
    track(hum.HealthChanged:Connect(function(newHp)
        if alive and S.god and newHp < hum.MaxHealth then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                hum.Health = hum.MaxHealth
            end)
            if os.clock() - lastGodHeal >= 0.5 then
                lastGodHeal = os.clock()
                task.spawn(consumeBest, { "MedKit", "Medkit", "Bandage" })
            end
        end
    end))
end
if LocalPlayer.Character then bindGodCharacter(LocalPlayer.Character) end
track(LocalPlayer.CharacterAdded:Connect(bindGodCharacter))

track(RunService.Heartbeat:Connect(function()
    if not (alive and S.god) then return end
    local hum = G.getHum()
    if hum and hum.Health < hum.MaxHealth then
        pcall(function()
            hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            hum.Health = hum.MaxHealth
        end)
    end
end))

function F.installGod()
    local env = (getgenv and getgenv()) or _G
    env.__PROSCRIPT_GodOn = function() return alive and S.god end
    if env.__PROSCRIPT_GodHook then return true end

    local wrap = (type(newcclosure) == "function" and newcclosure) or function(fn) return fn end
    local hasCheckCaller = type(checkcaller) == "function"

    -- วิธีที่ 1: hookmetamethod + newcclosure
    if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
        local old
        local ok = pcall(function()
            old = hookmetamethod(game, "__namecall", wrap(function(self, ...)
                if not (hasCheckCaller and checkcaller()) then
                    local method = getnamecallmethod()
                    if method == "FireServer" or method == "InvokeServer" then
                        local name = self.Name
                        if GOD_REMOTES[name] then
                            local on = env.__PROSCRIPT_GodOn
                            if on and on() then return end
                        end
                    end
                end
                return old(self, ...)
            end))
        end)
        if ok and old then
            env.__PROSCRIPT_GodHook = true
            return true
        end
    end

    -- วิธีที่ 2: hookfunction สำหรับ Executor ที่ไม่มี hookmetamethod (เช่น Xeno / Solara)
    if type(hookfunction) == "function" then
        local hookedAny = false
        pcall(function()
            local dummyRE = Instance.new("RemoteEvent")
            local oldFire
            oldFire = hookfunction(dummyRE.FireServer, wrap(function(self, ...)
                if typeof(self) == "Instance" and GOD_REMOTES[self.Name] then
                    local on = env.__PROSCRIPT_GodOn
                    if on and on() then return end
                end
                return oldFire(self, ...)
            end))
            dummyRE:Destroy()
            hookedAny = true
        end)
        pcall(function()
            local dummyRF = Instance.new("RemoteFunction")
            local oldInvoke
            oldInvoke = hookfunction(dummyRF.InvokeServer, wrap(function(self, ...)
                if typeof(self) == "Instance" and GOD_REMOTES[self.Name] then
                    local on = env.__PROSCRIPT_GodOn
                    if on and on() then return end
                end
                return oldInvoke(self, ...)
            end))
            dummyRF:Destroy()
            hookedAny = true
        end)
        if hookedAny then
            env.__PROSCRIPT_GodHook = true
            return true
        end
    end

    -- วิธีที่ 3: getrawmetatable fallback
    if type(getrawmetatable) == "function" and type(getnamecallmethod) == "function" then
        local ok = pcall(function()
            local mt = getrawmetatable(game)
            if type(setreadonly) == "function" then setreadonly(mt, false) end
            local old = mt.__namecall
            mt.__namecall = wrap(function(self, ...)
                if not (hasCheckCaller and checkcaller()) then
                    local method = getnamecallmethod()
                    if method == "FireServer" or method == "InvokeServer" then
                        local name = self.Name
                        if GOD_REMOTES[name] then
                            local on = env.__PROSCRIPT_GodOn
                            if on and on() then return end
                        end
                    end
                end
                return old(self, ...)
            end)
            if type(setreadonly) == "function" then setreadonly(mt, true) end
        end)
        if ok then
            env.__PROSCRIPT_GodHook = true
            return true
        end
    end

    return false
end

function F.plantAround(kind)
    if F.planting then UI.notify("กำลังปลูกอยู่ รอให้เสร็จก่อน"); return end
    local center = G.firePos()
    if not center then UI.notify("ไม่พบกองไฟหลัก"); return end
    local hrp = G.getHRP()
    if not hrp then return end

    local list = G.findItems({ "~sapling", "~acorn" })
    if #list == 0 then UI.notify("ไม่พบต้นกล้า (Sapling) บนพื้น"); return end

    local R = S.plantRadius
    local verts = {}
    if kind == "circle" then
        for i = 0, 35 do
            local a = i / 36 * math.pi * 2
            verts[#verts + 1] = center + Vector3.new(math.cos(a) * R, 0, math.sin(a) * R)
        end
    elseif kind == "triangle" then
        local Rt = R * 1.6
        for i = 0, 2 do
            local a = math.rad(-90 + i * 120)
            verts[#verts + 1] = center + Vector3.new(math.cos(a) * Rt, 0, math.sin(a) * Rt)
        end
    else
        verts = {
            center + Vector3.new(R, 0, R), center + Vector3.new(R, 0, -R),
            center + Vector3.new(-R, 0, -R), center + Vector3.new(-R, 0, R),
        }
    end

    local pts = F.perimeter(verts, math.min(S.plantCount, #list))
    F.planting = true
    local back = hrp.CFrame
    local ok, err = pcall(function()
        local n = 0
        for i, pt in ipairs(pts) do
            if not alive then break end
            local g = F.groundAt(pt)
            if F.plantOne(list[i], g) then n += 1 end
            task.wait(0.35)
        end
        UI.notify("สั่งปลูกรอบกองไฟ " .. n .. " ต้น")
    end)
    local h = G.getHRP()
    if h then h.CFrame = back end
    F.planting = false
    if not ok then warn("[เรื่องโปร Hub | ProScript] " .. tostring(err)) end
end

local KID_NAMES = { ["Lost Child"] = true, ["Lost Child2"] = true, ["Lost Child3"] = true, ["Lost Child4"] = true }
local function campPos()
    local map = G.mapFolder()
    local cg = map and map:FindFirstChild("Campground")
    local sign = cg and cg:FindFirstChild("CraftingBench") and cg.CraftingBench:FindFirstChild("WoodSign")
    local p = sign and G.posOf(sign)
    if p then return p end
    return G.firePos()
end
local SACKS = { "Old Sack", "Good Sack", "Infernal Sack", "Giant Sack", "Santa Sack" }
local sackWarnT = 0
local function grabKid(kid, rootPart)
    local sack = G.findTool(SACKS, false)
    if not sack then
        if os.clock() - sackWarnT > 10 then sackWarnT = os.clock(); UI.notify("ไม่มีถุง (Sack) ในกระเป๋า ไม่สามารถขโมยเด็กได้") end
        return false
    end
    G.equip(sack)
    local head = G.getChar() and G.getChar():FindFirstChild("Head")
    for _ = 1, 2 do
        if not (kid and kid.Parent) then break end
        G.callRemote("RequestReplicateSound", "FireAllClients", "BagGet", { Instance = head, Volume = 0.25 })
        G.callRemote("RequestBagStoreItem", sack, kid)
        G.callRemote("RequestReplicateSound", "FireAllClients", "KidInBag", { Position = rootPart.Position })
        task.wait(0.15)
    end
    return not (kid and kid.Parent == G.charactersFolder())
end
function F.resetKids() end
function F.kidTick()
    local hrp = G.getHRP()
    local cf = G.charactersFolder()
    if not (hrp and cf) then return end
    local camp = campPos()
    for _, m in ipairs(cf:GetChildren()) do
        if KID_NAMES[m.Name] then
            local rootPart = m:FindFirstChild("HumanoidRootPart")
            if rootPart and (not camp or G.dist(rootPart.Position, camp) > 100) then
                hrp.CFrame = rootPart.CFrame * CFrame.new(0, 5, 0)
                grabKid(m, rootPart)
            end
        end
    end
end
function F.loadMapTick()
    if Farm.isExploring() then
        S.autoLoadMap = false
        UI.notify("ปิดออโต้สำรวจแมพก่อน แล้วค่อยเปิดโหลดแมพ")
        return
    end
    Farm.startExplore("autoLoadMap", true)
end

function F.tameTick()
    local f, hrp = G.charactersFolder(), G.getHRP()
    if not (f and hrp) then return end
    local best, bd
    for _, m in ipairs(f:GetChildren()) do
        if m:IsA("Model") and m:GetAttribute("CanBeTamed") and mobAlive(m) then
            local p = G.posOf(m)
            local d = p and G.dist(p, hrp.Position)
            if d and d < 40 and (not bd or d < bd) then best, bd = m, d end
        end
    end
    if not best then return end
    local ft = best:GetAttribute("Food1Type")
    local food = ft and G.findTool({ ft }, false)
    if food then G.callRemote("RequestTame_Feed", best, food) end
end
function F.stunDeerTick()
    local f, hrp = G.charactersFolder(), G.getHRP()
    if not (f and hrp) then return end
    for _, m in ipairs(f:GetChildren()) do
        if m.Name == "Deer" and mobAlive(m) then
            local p = G.posOf(m)
            if p and G.dist(p, hrp.Position) < 80 then
                local fl = G.findTool({ "Strong Flashlight", "Good Flashlight", "Old Flashlight", "Flashlight" }, false)
                if fl then G.equip(fl) end
                G.callRemote("HurtDeerTorch", m)
                G.callRemote("MonsterHitByTorch", m)
            end
        end
    end
end
function F.templeTick()
    local temple = F.findPlace({ "~jungletemple", "~jungle temple" })
    local p = temple and G.posOf(temple)
    if not p then return end
    local hrp = G.getHRP()
    if hrp and G.dist(p, hrp.Position) > 60 then G.tpTo(CFrame.new(p + Vector3.new(0, 3, 8))); task.wait(1) end
    if type(fireproximityprompt) == "function" then
        for _, d in ipairs(temple:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Enabled then pcall(fireproximityprompt, d) end
        end
    end
end
function F.crystalTick()
    local hrp = G.getHRP()
    for _, t in ipairs(F.scanMap({ "~crystaltorch", "~crystal torch" }, 8)) do
        local p = G.posOf(t)
        if p and hrp and G.dist(p, hrp.Position) < 60 then G.callRemote("CrystalTorchHit", t) end
    end
end

function F.infectedHLTick()
    local f = G.charactersFolder()
    if f then
        for _, m in ipairs(f:GetChildren()) do
            if m:IsA("Model") and (m:GetAttribute("Infected") or m.Name:lower():find("infect", 1, true)) then
                F.addHL(m, Color3.fromRGB(255, 60, 60), "inf")
            end
        end
    end
    local map = G.mapFolder()
    local fol = map and map:FindFirstChild("Foliage")
    if fol then
        for _, m in ipairs(fol:GetChildren()) do
            if m:IsA("Model") and isInfectedTree(m) then F.addHL(m, Color3.fromRGB(255, 160, 40), "inf") end
        end
    end
end
function F.openHardMode()
    local spot = F.findPlace({ "~hardmode", "~hard mode" })
    local p = spot and G.posOf(spot)
    if not p then UI.notify("ไม่พบจุดเปิดโหมดยากในแมพ"); return end
    G.tpTo(CFrame.new(p + Vector3.new(0, 3, 5)))
    task.wait(0.5)
    if type(fireproximityprompt) == "function" then
        for _, d in ipairs(spot:GetDescendants()) do
            if d:IsA("ProximityPrompt") then pcall(fireproximityprompt, d) end
        end
    end
end

F.openedAt = {}
function F.chestList()
    local out = {}
    for _, c in ipairs(G.findItems("~chest")) do out[#out + 1] = c end
    for _, c in ipairs(F.scanMap({ "~chest" }, 10)) do out[#out + 1] = c end
    return out
end
function F.fastOpenTick()
    local hrp = G.getHRP()
    if not hrp then return end
    for _, c in ipairs(F.chestList()) do
        local p = G.posOf(c)
        if p and G.dist(p, hrp.Position) < 30 then
            G.callRemote("RequestOpenItemChest", c)
            F.openedAt[#F.openedAt + 1] = p
        end
    end
end
function F.openAllChests()
    local hrp = G.getHRP()
    if not hrp then return end
    local back = hrp.CFrame
    local n = 0
    for _, c in ipairs(F.chestList()) do
        local p = G.posOf(c)
        if p then
            hrp.CFrame = CFrame.new(p + Vector3.new(0, 4, 4))
            task.wait(0.25)
            G.callRemote("RequestOpenItemChest", c)
            F.openedAt[#F.openedAt + 1] = p
            n += 1
            task.wait(0.15)
        end
    end
    hrp.CFrame = back
    UI.notify("เปิดกล่อง " .. n .. " ใบ")
end
function F.pullChestLoot()
    local hrp = G.getHRP()
    if not hrp then return end
    local spots = {}
    for _, p in ipairs(F.openedAt) do spots[#spots + 1] = p end
    if #spots == 0 then
        for _, c in ipairs(F.chestList()) do local p = G.posOf(c); if p then spots[#spots + 1] = p end end
    end
    local n = 0
    local f = G.itemsFolder()
    if not f then return end
    for _, it in ipairs(f:GetChildren()) do
        if not it.Name:lower():find("chest", 1, true) then
            local p = G.posOf(it)
            if p then
                for _, s in ipairs(spots) do
                    if G.dist(p, s) < 20 then
                        G.moveItem(it, hrp.CFrame * CFrame.new(G.rnd(3), 1, -5 + G.rnd(2)))
                        n += 1
                        task.wait(0.05)
                        break
                    end
                end
            end
        end
        if n >= 60 then break end
    end
    UI.notify("ดึงของจากกล่อง " .. n .. " ชิ้น")
end
function F.chestHLTick()
    for _, c in ipairs(F.chestList()) do F.addHL(c, Color3.fromRGB(255, 220, 60), "chest") end
end

function F.noColdDays()
    G.callRemote("RequestClearWeather")
    for _, d in ipairs(Workspace:GetDescendants()) do
        if d:IsA("ParticleEmitter") and d.Name:lower():find("snow", 1, true) then d.Enabled = false end
    end
    for _, d in ipairs(Lighting:GetDescendants()) do
        if d:IsA("Atmosphere") then d.Density = 0.2 end
    end
    UI.notify("สั่งล้างสภาพอากาศแล้ว")
end

function F.setEasyFish(on)
    if F.fishConn then
        pcall(function() F.fishConn:Disconnect() end)
        F.fishConn = nil
    end
    local r = G.getRemote("StartCatchTimer")
    if not on then
        if r and r:IsA("RemoteFunction") and F.oldCatchInvoke ~= nil then
            pcall(function() r.OnClientInvoke = F.oldCatchInvoke end)
            F.oldCatchInvoke = nil
        end
        return
    end
    if not r then UI.notify("ไม่พบระบบตกปลา"); return end
    if r:IsA("RemoteFunction") then
        pcall(function() F.oldCatchInvoke = r.OnClientInvoke end)
        r.OnClientInvoke = function(...)
            local args = table.pack(...)
            task.delay(0.25, function()
                if S.easyFish then
                    G.callRemote("ConfirmCatchItem", table.unpack(args, 1, args.n))
                    G.callRemote("EndCatching", true)
                end
            end)
            return true
        end
    elseif r:IsA("RemoteEvent") then
        F.fishConn = r.OnClientEvent:Connect(function(...)
            local args = table.pack(...)
            task.delay(0.25, function()
                if S.easyFish then
                    G.callRemote("ConfirmCatchItem", table.unpack(args, 1, args.n))
                    G.callRemote("EndCatching", true)
                end
            end)
        end)
        track(F.fishConn)
    end
end

F.lagCleaned = false
F.LAG_NAMES = { Fern = true, ThickGrass = true, Grass = true, Bush = true, ["Fairy Bush"] = true }
function F.lagTick()
    local map = G.mapFolder()
    local fol = map and map:FindFirstChild("Foliage")
    if fol then
        for _, m in ipairs(fol:GetChildren()) do
            if F.LAG_NAMES[m.Name] then pcall(function() m:Destroy() end) end
        end
    end
    pcall(function() Lighting.GlobalShadows = false end)
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    F.lagCleaned = true
end

function F.resetNight() F.nightWarped = false end

-- กันหลุดเกม (Anti-AFK)
track(LocalPlayer.Idled:Connect(function()
    if S.antiAFK then
        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end))

----------------------------------------------------------------
-- ระบบ Player ESP (2D Box + Tracer + Name/Dist + Health + Chams)
----------------------------------------------------------------
do
local ESPContainer = Instance.new("Frame")
ESPContainer.Name = "ProScriptESPContainer"
ESPContainer.Parent = UI.ScreenGui
ESPContainer.BackgroundTransparency = 1
ESPContainer.Size = UDim2.new(1, 0, 1, 0)
ESPContainer.ZIndex = 1

local PlayerESPCache = {}
local function CreatePlayerESPUI(plr)
    local holder = Instance.new("Frame")
    holder.Name = plr.Name .. "_ESP"
    holder.Parent = ESPContainer
    holder.BackgroundTransparency = 1
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.Visible = false

    local box = Instance.new("Frame")
    box.Parent = holder
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 0
    box.Visible = false

    local boxStroke = Instance.new("UIStroke")
    boxStroke.Color = S.espColor
    boxStroke.Thickness = 1.6
    boxStroke.Parent = box

    local hbBg = Instance.new("Frame")
    hbBg.Parent = box
    hbBg.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    hbBg.BorderSizePixel = 0
    hbBg.Position = UDim2.new(0, -6, 0, 0)
    hbBg.Size = UDim2.new(0, 3, 1, 0)
    hbBg.Visible = false

    local hbFill = Instance.new("Frame")
    hbFill.Parent = hbBg
    hbFill.BackgroundColor3 = Theme.AccentLight
    hbFill.BorderSizePixel = 0
    hbFill.AnchorPoint = Vector2.new(0, 1)
    hbFill.Position = UDim2.new(0, 0, 1, 0)
    hbFill.Size = UDim2.new(1, 0, 1, 0)

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Parent = box
    nameLbl.BackgroundTransparency = 1
    nameLbl.Position = UDim2.new(0.5, -100, 0, -18)
    nameLbl.Size = UDim2.new(0, 200, 0, 15)
    nameLbl.Font = Typography.FontBold
    nameLbl.TextColor3 = S.espColor
    nameLbl.TextStrokeTransparency = 0.2
    nameLbl.TextSize = 11
    nameLbl.Visible = false

    local tracer = Instance.new("Frame")
    tracer.Parent = holder
    tracer.AnchorPoint = Vector2.new(0.5, 0.5)
    tracer.BackgroundColor3 = S.espColor
    tracer.BorderSizePixel = 0
    tracer.Visible = false

    PlayerESPCache[plr] = {
        Holder = holder, Box = box, BoxStroke = boxStroke,
        HealthBG = hbBg, HealthFill = hbFill, NameLbl = nameLbl, Tracer = tracer
    }
end

track(Players.PlayerRemoving:Connect(function(plr)
    if PlayerESPCache[plr] then
        if PlayerESPCache[plr].Holder then PlayerESPCache[plr].Holder:Destroy() end
        PlayerESPCache[plr] = nil
    end
end))

track(RunService.RenderStepped:Connect(function()
    Camera = Workspace.CurrentCamera
    if not Camera then return end
    local myHrp = G.getHRP()
    local vpSize = Camera.ViewportSize

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            if not PlayerESPCache[plr] then CreatePlayerESPUI(plr) end
            local ui = PlayerESPCache[plr]
            local char = plr.Character
            local rootPart = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local isAlive = (not hum) or (hum.Health > 0)

            if S.playerESP and rootPart and isAlive then
                local screenPos, onScreen = Camera:WorldToViewportPoint(rootPart.Position)
                if onScreen then
                    local worldDist = myHrp and (rootPart.Position - myHrp.Position).Magnitude or (rootPart.Position - Camera.CFrame.Position).Magnitude
                    local meters = math.floor(worldDist * 0.28)
                    local scaleFactor = 1 / (screenPos.Z * math.tan(math.rad(Camera.FieldOfView * 0.5)) * 2) * 1000
                    local boxH = math.clamp(scaleFactor * 4.8, 18, 340)
                    local boxW = math.clamp(boxH * 0.62, 12, 220)

                    ui.Holder.Visible = true
                    ui.Box.Position = UDim2.new(0, screenPos.X - boxW / 2, 0, screenPos.Y - boxH / 2)
                    ui.Box.Size = UDim2.new(0, boxW, 0, boxH)
                    ui.Box.Visible = S.espBox or S.espHealth or S.espName

                    ui.BoxStroke.Enabled = S.espBox
                    ui.BoxStroke.Color = S.espColor

                    if S.espHealth and hum then
                        ui.HealthBG.Visible = true
                        local hpRatio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                        ui.HealthFill.Size = UDim2.new(1, 0, hpRatio, 0)
                        ui.HealthFill.BackgroundColor3 = Color3.fromRGB(255 * (1 - hpRatio), 255 * hpRatio, 65)
                    else
                        ui.HealthBG.Visible = false
                    end

                    if S.espName then
                        ui.NameLbl.Visible = true
                        ui.NameLbl.TextColor3 = S.espColor
                        ui.NameLbl.Text = string.format("%s [%d ม.]", plr.DisplayName or plr.Name, meters)
                    else
                        ui.NameLbl.Visible = false
                    end

                    if S.espTracer then
                        local startPt = Vector2.new(vpSize.X / 2, vpSize.Y - 12)
                        local endPt = Vector2.new(screenPos.X, screenPos.Y + boxH / 2)
                        local diff = endPt - startPt
                        local mid = (startPt + endPt) / 2
                        ui.Tracer.Visible = true
                        ui.Tracer.BackgroundColor3 = S.espColor
                        ui.Tracer.Position = UDim2.new(0, mid.X, 0, mid.Y)
                        ui.Tracer.Size = UDim2.new(0, diff.Magnitude, 0, 1.6)
                        ui.Tracer.Rotation = math.deg(math.atan2(diff.Y, diff.X))
                    else
                        ui.Tracer.Visible = false
                    end
                else
                    ui.Holder.Visible = false
                end
            else
                ui.Holder.Visible = false
            end
        end
    end
end))

-- Live FPS & Ping Telemetry Updater
task.spawn(function()
    local frameCount = 0
    local lastTime = os.clock()
    local conn
    conn = track(RunService.RenderStepped:Connect(function()
        if not UI.ScreenGui.Parent then conn:Disconnect(); return end
        frameCount += 1
        local now = os.clock()
        if now - lastTime >= 0.5 then
            local fps = math.floor(frameCount / (now - lastTime) + 0.5)
            frameCount = 0
            lastTime = now
            local ping = 0
            pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
            UI.TeleLabel.Text = string.format("%d FPS • %d ms", fps, ping)
            if fps >= 50 then
                UI.TeleLabel.TextColor3 = Theme.AccentLight
            elseif fps >= 30 then
                UI.TeleLabel.TextColor3 = Color3.fromRGB(255, 215, 65)
            else
                UI.TeleLabel.TextColor3 = Theme.DangerIcon
            end
        end
    end))
end)

function G.shutdown()
    alive = false
    for k, v in pairs(S) do if type(v) == "boolean" then S[k] = false end end
    pcall(function() F.setEasyFish(false) end)
    pcall(G.stopFly); pcall(G.restoreFog); pcall(G.restoreBright)
    pcall(function() F.clearHL() end)
    pcall(function() Farm.cleanup() end)
    pcall(function() RunService:Set3dRenderingEnabled(true) end)
    local myHum = G.getHum()
    if myHum then Camera.CameraSubject = myHum end
    for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
    pcall(function() if UI.BlurEffect then UI.BlurEffect:Destroy() end end)
    pcall(function() if UI.ScreenGui then UI.ScreenGui:Destroy() end end)
    pcall(function()
        local env = (getgenv and getgenv()) or _G
        env.PROSCRIPT_99N_UI = nil
    end)
end

----------------------------------------------------------------
-- สร้างหน้าเมนูทั้ง 7 แท็บ (99 คืนในป่า)
----------------------------------------------------------------
end

local pgPlayer = UI.CreateCategoryTab("ผู้เล่น", "⌂", 1, "การเคลื่อนไหว & แสง", "สถานะ & วาร์ปหาผู้เล่น")
local pgFarm   = UI.CreateCategoryTab("ฟาร์ม", "✿", 2, "ฟาร์มต้นไม้ & เก็บของ", "ต่อสู้ (Kill Aura)")
local pgPull   = UI.CreateCategoryTab("ดึงของ / ย้าย", "⇄", 3, "เป้าหมาย & เชื้อเพลิง / อาวุธ", "อาหาร / เศษเหล็ก / ยา / เควสต์")
local pgTele   = UI.CreateCategoryTab("เทเลพอร์ท", "➤", 4, "วาร์ปอัตโนมัติ & สำรวจแมพ", "สถานที่ด่วน / ถ้ำ / ศัตรู")
local pgAuto   = UI.CreateCategoryTab("อัตโนมัติ", "⚙", 5, "สถานะ / สร้างฐาน / ปลูกต้นไม้", "หาเด็ก / สัตว์เลี้ยง / วิหารป่า")
local pgExtra  = UI.CreateCategoryTab("เพิ่มเติม & ESP", "◉", 6, "ตกปลา / กล่อง / ลดแล็ก", "มองทะลุผู้เล่น (Player ESP)")
local pgSet    = UI.CreateCategoryTab("ตั้งค่าเมนู", "◈", 7, "ปรับแต่งธีมและฟอนต์", "จัดการหน้าต่าง & บันทึกค่า")

do
-- ==========================================
-- TAB 1: ผู้เล่น (PLAYER)
-- ==========================================
UI.CreateToggle(pgPlayer.Left, "อมตะ (กันดาเมจ + กันหิว)", "ป้องกันดาเมจจากมอนสเตอร์/กับดัก ล็อกเลือดเต็ม และกันตายจากความหิว", S.god, function(on)
    S.god = on
    F.godWarned = false
    if on then
        F.installGod()
        loopWhile("god", 0.35, F.godTick)
    end
end)
UI.CreateSlider(pgPlayer.Left, "ความเร็วการเดิน", 16, 150, 16, function(v) S.walk = v end)
UI.CreateSlider(pgPlayer.Left, "พลังการกระโดด", 50, 300, 50, function(v) S.jump = v end)
UI.CreateToggle(pgPlayer.Left, "กระโดดไม่จำกัด", "กระโดดกลางอากาศได้ไม่จำกัดครั้ง", false, function(on) S.infJump = on end)
UI.CreateToggle(pgPlayer.Left, "บินอิสระ (Fly)", "บินตามมุมกล้อง รองรับทั้งปุ่มเดิน PC และจอยมือถือ", false, function(on)
    S.fly = on
    if not on then G.stopFly() end
end)
UI.CreateSlider(pgPlayer.Left, "ความเร็วการบิน", 1, 10, 1, function(v) S.flySpeed = v end)
UI.CreateToggle(pgPlayer.Left, "เดินทะลุ (Noclip)", "เดินทะลุสิ่งกีดขวางและกำแพงได้ทั้งหมด", false, function(on) S.noclip = on end)
UI.CreateToggle(pgPlayer.Left, "กันล้ม / กันกระเด็น", "ป้องกันตัวละครล้มหรือปลิวกระเด็น", false, function(on) S.antiRagdoll = on end)
UI.CreateToggle(pgPlayer.Left, "แตะ/คลิกเพื่อวาร์ป", "คอม: กด Ctrl + คลิก | มือถือ: แตะจุดบนพื้น (ตอนปิดเมนู)", false, function(on)
    S.clickTP = on
    if on then UI.notify("เปิดโหมดแตะ/คลิกเพื่อวาร์ปแล้ว") end
end)

UI.CreateSectionLabel(pgPlayer.Left, "แสงและมุมมอง")
UI.CreateToggle(pgPlayer.Left, "ปิดหมอก (No Fog)", "ลบหมอกในป่าให้มองเห็นได้ชัดเจน", false, function(on)
    S.noFog = on
    if not on then G.restoreFog() end
end)
UI.CreateToggle(pgPlayer.Left, "เพิ่มแสงสว่าง (Fullbright)", "เพิ่มความสว่างตอนกลางคืนและในถ้ำ", false, function(on)
    S.bright = on
    if not on then G.restoreBright() end
end)
UI.CreateToggle(pgPlayer.Left, "ล็อกเป็นกลางวัน (14:00)", "ปรับเวลาในแมพให้สว่างตลอดเวลา", false, function(on)
    S.dayLock = on
    if not on then Lighting.ClockTime = G.lightOrig.ClockTime end
end)
UI.CreateToggle(pgPlayer.Left, "ซูมกล้องไกลไม่จำกัด", "ปลดล็อกระยะซูมกล้องออกได้สูงสุด 2,000 หน่วย", false, function(on)
    S.unlockZoom = on
    LocalPlayer.CameraMaxZoomDistance = on and 2000 or 128
end)

-- Right Column: Healing & Player Target
UI.CreateToggle(pgPlayer.Right, "เพิ่มเลือดออโต้ (Auto-Heal)", "ใช้ผ้าพันแผลหรือชุดปฐมพยาบาลในกระเป๋า/ถุง/พื้นอัตโนมัติเมื่อเลือดต่ำ", false, function(on)
    S.autoHeal = on
    G.healWarned = false
    if on then loopWhile("autoHeal", 0.4, G.healTick) end
end)
UI.CreateToggle(pgPlayer.Right, "ไม่หิว (No Hunger / อิ่มตลอด)", "ล็อกหลอดความหิวและกินอาหารให้อัตโนมัติไม่ให้หิว", false, function(on)
    S.noHunger = on
    if on then loopWhile("noHunger", 0.3, G.noHungerTick) end
end)
UI.CreateSlider(pgPlayer.Right, "ระดับเลือดที่จะป๊มยา (%)", 5, 95, 60, function(v) S.healPct = v end)

UI.CreateSectionLabel(pgPlayer.Right, "จัดการผู้เล่นอื่น")
local ddPlayer = UI.CreateDropdown(pgPlayer.Right, "เลือกผู้เล่น", function()
    local o = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            o[#o + 1] = { text = (p.DisplayName or p.Name) .. " (@" .. p.Name .. ")", value = p }
        end
    end
    return o
end, function(p) G.SelectedTargetPlayer = p end, "แตะเพื่อเลือกผู้เล่น...")

UI.CreateButton(pgPlayer.Right, "วาร์ปไปหาผู้เล่นที่เลือก", "วาร์ปไปหา", function()
    local p = ddPlayer.Get()
    local hrp = G.getHRP()
    local th = p and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
    if hrp and th then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = th.CFrame * CFrame.new(0, 1, 3)
        UI.notify("วาร์ปไปหา " .. p.Name)
    else
        UI.notify("กรุณาเลือกผู้เล่นก่อน")
    end
end)

UI.CreateToggle(pgPlayer.Right, "แอบส่องมุมมองผู้เล่น (Spectate)", "ย้ายกล้องไปดูมุมมองของผู้เล่นที่เลือก", false, function(on)
    S.spectatePlayer = on
    if not on then
        local hum = G.getHum()
        if hum then Camera.CameraSubject = hum end
    elseif not ddPlayer.Get() then
        UI.notify("กรุณาเลือกผู้เล่นก่อน")
    end
end)

UI.CreateToggle(pgPlayer.Right, "วาร์ปเกาะติดหลังผู้เล่น", "วาร์ปติดตามหลังผู้เล่นที่เลือกต่อเนื่อง", false, function(on)
    S.followPlayer = on
    if on and not ddPlayer.Get() then UI.notify("กรุณาเลือกผู้เล่นก่อน") end
end)

track(Players.PlayerAdded:Connect(function() ddPlayer.Refresh() end))
track(Players.PlayerRemoving:Connect(function(p)
    if G.SelectedTargetPlayer == p then
        G.SelectedTargetPlayer = nil
        S.spectatePlayer = false
        S.followPlayer = false
        local hum = G.getHum()
        if hum then Camera.CameraSubject = hum end
    end
    task.defer(ddPlayer.Refresh)
end))

end

do
-- ==========================================
-- TAB 2: ฟาร์ม (FARM & COMBAT)
-- ==========================================
UI.CreateToggle(pgFarm.Left, "ออโต้ตัดไม้ (ฟาร์มต้นไม้)", "ตัดต้นไม้อัตโนมัติพร้อมแสดงแถบเลือดต้นไม้", false, function(on)
    S.autoChop = on
    if on then Farm.ensureLoop() end
end)
UI.CreateToggle(pgFarm.Left, "วาร์ปไปหาต้นไม้ที่ตัด", "วาร์ปเหนือต้นไม้เพื่อตัดให้ครบทั้งแมพ", false, function(on) S.chopTP = on end)
UI.CreateSlider(pgFarm.Left, "ระยะการฟาร์มต้นไม้", 1, 150, 150, function(v) S.chopDist = v end)
UI.CreateSlider(pgFarm.Left, "จำนวนครั้งที่ตีต่อต้น", 1, 80, 30, function(v) S.chopMaxHits = v end)
UI.CreateToggle(pgFarm.Left, "ออโต้ทำอาหาร", "ดึงเนื้อดิบไปย่างเหนือกองไฟอัตโนมัติ", false, function(on)
    S.autoCook = on
    if on then loopWhile("autoCook", 3, G.cookTick) end
end)

UI.CreateSectionLabel(pgFarm.Left, "เก็บของ & โต้ตอบอัตโนมัติ")
UI.CreateToggle(pgFarm.Left, "ออโต้เก็บเหรียญทอง", "วาร์ปและเก็บเหรียญทองรอบแมพอัตโนมัติ", false, function(on)
    S.autoCoin = on
    if on then loopWhile("autoCoin", 1.5, G.coinTick) end
end)
UI.CreateToggle(pgFarm.Left, "ออโต้เก็บดอกไม้", "เก็บดอกไม้ในป่าอัตโนมัติ", false, function(on)
    S.autoFlower = on
    if on then loopWhile("autoFlower", 1.5, G.flowerTick) end
end)
UI.CreateToggle(pgFarm.Left, "กดโต้ตอบทันที (Instant E)", "ไม่ต้องกดปุ่มค้างเวลาเปิดกล่องหรือเก็บของ", false, function(on)
    S.instantInteract = on
    if on then
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("ProximityPrompt") then pcall(function() obj.HoldDuration = 0 end) end
        end
    end
end)

UI.CreateToggle(pgFarm.Right, "คิลออร่า (Kill Aura)", "โจมตีมอนสเตอร์และศัตรูรอบตัวอัตโนมัติ", false, function(on)
    S.kill = on
    G.weaponWarned = false
    if on then loopWhile("kill", 0.2, G.killTick) end
end)
UI.CreateSlider(pgFarm.Right, "ระยะการคิลออร่า", 10, 300, 100, function(v) S.killRange = v end)
UI.CreateToggle(pgFarm.Right, "วาร์ปประชิดเป้าหมาย", "วาร์ปเข้าหาศัตรูที่อยู่ไกลโดยอัตโนมัติ", false, function(on) S.killTP = on end)
UI.CreateInfoNote(pgFarm.Right, "ต้องมีอาวุธ (ดาบ / หอก / ขวาน / เลื่อย) อยู่ในกระเป๋าหรือในมือ สคริปต์จะสลับถือให้อัตโนมัติ")

end

do
-- ==========================================
-- TAB 3: ดึงของ / ย้าย (PULL & MOVE ITEMS)
-- ==========================================
UI.CreateDropdown(pgPull.Left, "เลือกเป้าหมายการดึง", { "ตัวละคร", "กองไฟ", "โต๊ะคราฟ" }, function(v)
    G.pullTargetName = v
end, "ตัวละคร", false)
UI.CreateSlider(pgPull.Left, "จำนวนที่ต้องการดึงต่อรอบ", 1, 50, 10, function(v) G.pullCount = v end)
UI.CreateButton(pgPull.Left, "ตั้งตำแหน่งกองไฟ = จุดที่ยืนอยู่", "ตั้งจุดกองไฟ", function()
    local hrp = G.getHRP()
    if hrp then
        G.fireOverride = hrp.Position
        UI.notify("ตั้งตำแหน่งกองไฟเป็นจุดที่ยืนอยู่แล้ว")
    end
end)
UI.CreateButton(pgPull.Left, "รีเซ็ตตำแหน่งกองไฟอัตโนมัติ", "รีเซ็ต", function()
    G.fireOverride = nil
    G.fireCache = nil
    UI.notify("รีเซ็ตตำแหน่งกองไฟกลับเป็นค่าเริ่มต้นแล้ว")
end)

local function addPullGroup(col, labelTitle, ddLabel, options, toggleLabel, key)
    UI.CreateSectionLabel(col, labelTitle)
    local dd = UI.CreateDropdown(col, ddLabel .. " (เลือกได้หลายอัน)", options, function() end, "แตะเพื่อเลือก...", true)
    local tg
    tg = UI.CreateToggle(col, toggleLabel, "", false, function(on)
        local flag = "pull_" .. key
        S[flag] = on
        if on then
            if #dd.GetAll() == 0 then
                UI.notify("กรุณาเลือกรายการก่อน")
                S[flag] = false
                tg.Set(false, true)
                return
            end
            loopWhile(flag, 1.5, function()
                for _, v in ipairs(dd.GetAll()) do
                    if not (alive and S[flag]) then break end
                    G.pullItems(v, G.pullCount)
                end
            end)
        end
    end)
end

addPullGroup(pgPull.Left, "เชื้อเพลิง", "เลือกเชื้อเพลิง", G.FUEL, "ดึง / เติมเชื้อเพลิงต่อเนื่อง", "fuel")
addPullGroup(pgPull.Left, "อาวุธ", "เลือกอาวุธ", G.WEAPONS, "ดึงอาวุธต่อเนื่อง", "weapon")

UI.CreateSectionLabel(pgPull.Left, "ไอเทมทั้งหมดบนพื้น (รีเฟรชออโต้)")
local ddGround = UI.CreateDropdown(pgPull.Left, "เลือกไอเทมบนพื้น (เลือกได้หลายอัน)", function()
    local counts, names = {}, {}
    local f = G.itemsFolder()
    if f then
        for _, it in ipairs(f:GetChildren()) do
            if not counts[it.Name] then counts[it.Name] = 0; names[#names + 1] = it.Name end
            counts[it.Name] += 1
        end
    end
    table.sort(names)
    local o = {}
    for _, n in ipairs(names) do o[#o + 1] = { text = n .. " (" .. counts[n] .. ")", value = n } end
    return o
end, function() end, "แตะเพื่อเลือกไอเทม...", true)

UI.CreateButton(pgPull.Left, "ดึงไอเทมบนพื้นที่เลือกทั้งหมด", "ดึงทันที", function()
    local vs = ddGround.GetAll()
    if #vs == 0 then UI.notify("กรุณาเลือกไอเทมก่อน"); return end
    local total = 0
    for _, v in ipairs(vs) do total += G.pullItems(v, G.pullCount) end
    UI.notify("ดึงแล้ว " .. total .. " ชิ้น (" .. #vs .. " ชนิด)")
end)

addPullGroup(pgPull.Right, "อาหาร", "เลือกอาหาร", G.FOODS, "ดึงอาหารที่เลือกต่อเนื่อง", "food")
addPullGroup(pgPull.Right, "เศษเหล็ก & ชิ้นส่วน", "เลือกเศษเหล็ก", G.SCRAP, "ดึงเศษเหล็กต่อเนื่อง", "scrap")
addPullGroup(pgPull.Right, "ยา & ชุดปฐมพยาบาล", "เลือกยา", G.MEDS, "ดึงยาต่อเนื่อง", "med")
addPullGroup(pgPull.Right, "เควสต์ & กุญแจ", "เลือกเควสต์ไอเทม", G.QUEST, "ดึงเควสต์ไอเทมต่อเนื่อง", "quest")

task.spawn(function()
    while alive do
        task.wait(3)
        if ddGround then pcall(ddGround.Refresh) end
    end
end)

end

do
-- ==========================================
-- TAB 4: เทเลพอร์ท (TELEPORT & EXPLORE)
-- ==========================================
UI.CreateToggle(pgTele.Left, "วาร์ปไปกองไฟเมื่อเลือดน้อย", "หนีกลับกองไฟอัตโนมัติเมื่อเลือดลดต่ำกว่าที่กำหนด", false, function(on)
    S.warpLow = on
    if on then loopWhile("warpLow", 0.5, F.lowHpTick) end
end)
UI.CreateSlider(pgTele.Left, "เลือดต่ำกว่า (%)", 5, 90, 30, function(v) S.warpHP = v end)
UI.CreateToggle(pgTele.Left, "วาร์ปไปกองไฟตอนกลางคืน", "วาร์ปกลับกองไฟอัตโนมัติเมื่อเข้าสู่ช่วงกลางคืน", false, function(on)
    S.warpNight = on
    F.resetNight()
    if on then loopWhile("warpNight", 1, F.nightTick) end
end)

UI.CreateSectionLabel(pgTele.Left, "จุดสำคัญ & พิกัดส่วนตัว")
UI.CreateButton(pgTele.Left, "วาร์ปไปกองไฟหลัก (Campground)", "วาร์ปไปกองไฟ", function()
    if not F.warpFire() then UI.notify("ไม่พบกองไฟหลัก") end
end)
UI.CreateButton(pgTele.Left, "วาร์ปไปต้นไม้ใกล้สุด", "วาร์ปไปต้นไม้", function()
    Farm.refresh()
    local t = Farm.nearest()
    local p = t and G.posOf(t)
    if p then G.tpTo(CFrame.new(p + Vector3.new(6, 2, 0))) else UI.notify("ไม่พบต้นไม้") end
end)
UI.CreateButton(pgTele.Left, "บันทึกพิกัดจุดยืนปัจจุบัน", "เซฟพิกัด", function()
    local hrp = G.getHRP()
    if hrp then
        G.SavedWaypointCFrame = hrp.CFrame
        UI.notify(string.format("บันทึกพิกัดแล้ว (%.0f, %.0f, %.0f)", hrp.Position.X, hrp.Position.Y, hrp.Position.Z))
    end
end)
UI.CreateButton(pgTele.Left, "วาร์ปกลับไปยังจุดที่บันทึกไว้", "วาร์ปกลับ", function()
    local hrp = G.getHRP()
    if hrp and G.SavedWaypointCFrame then
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.CFrame = G.SavedWaypointCFrame
        UI.notify("วาร์ปกลับจุดที่บันทึกไว้แล้ว")
    else
        UI.notify("กรุณากด 'เซฟพิกัด' ก่อน")
    end
end)

UI.CreateSectionLabel(pgTele.Left, "สถานที่ในแมพ & สำรวจ")
local ddPlace = UI.CreateDropdown(pgTele.Left, "เลือกสถานที่", function()
    local o = {}
    for _, e in ipairs(F.mapPlaces()) do
        o[#o + 1] = { text = e.th .. " (" .. math.floor(e.pos.X) .. ", " .. math.floor(e.pos.Z) .. ")", value = e }
    end
    return o
end, function() end, "แตะเพื่อเลือกสถานที่...", false)

UI.CreateButton(pgTele.Left, "วาร์ปไปสถานที่ที่เลือก", "วาร์ปทันที", function()
    local e = ddPlace.Get()
    if e then F.tpGround(e.pos, e.th) else UI.notify("กรุณาเลือกสถานที่ก่อน") end
end)

UI.CreateToggle(pgTele.Left, "ออโต้สำรวจแมพ", "บินวนเป็นวงกว้างรอบกองไฟที่ความสูง 150 เมื่อปิดจะกลับกองไฟ", false, function(on)
    S.explore = on
    if on then Farm.startExplore() else Farm.stopExplore() end
end)
UI.CreateSlider(pgTele.Left, "รัศมีสำรวจสูงสุด", 200, 2000, 1000, function(v) S.exploreMax = v end)

-- Right Column: Quick Places, Caves, Enemies
local PLACE_LIST = {
    "Jungle Temple", "Jungle Fight Pit", "Jungle Mammoth Ruins",
    "Jungle MiniTemple1", "Jungle MiniTemple2", "Jungle MiniTemple3", "Jungle MiniTemple4",
}
for _, base in ipairs(PLACE_LIST) do
    UI.CreateButton(pgTele.Right, F.PLACE_TH[base], "วาร์ป", function() F.tpPlaceBase(base) end)
end
UI.CreateButton(pgTele.Right, "บ่อน้ำที่ใกล้สุด", "วาร์ป", function() F.tpPlaceBase("Pond") end)

UI.CreateSectionLabel(pgTele.Right, "จุดวาร์ปถ้ำ")
for i = 1, 5 do
    UI.CreateButton(pgTele.Right, "ปากถ้ำ " .. i .. " (ทางออกพื้นผิว)", "วาร์ป", function()
        local cf = Workspace:GetAttribute("CaveTeleport_Exit" .. i)
        if typeof(cf) ~= "CFrame" then cf = F.CAVE_EXIT[i] end
        if cf then G.tpTo(cf) else UI.notify("ยังไม่มีข้อมูลถ้ำ " .. i) end
    end)
end
UI.CreateButton(pgTele.Right, "เข้าถ้ำ 1 (ด้านใน)", "วาร์ป", function()
    local cf = Workspace:GetAttribute("CaveTeleport_Entrance1")
    if typeof(cf) ~= "CFrame" then cf = F.CAVE_ENTRANCE1 end
    G.tpTo(cf)
end)

UI.CreateSectionLabel(pgTele.Right, "วาร์ปหาศัตรู / มอนสเตอร์")
local ddMob = UI.CreateDropdown(pgTele.Right, "เลือกชนิดศัตรู", function()
    local seen, o, f = {}, {}, G.charactersFolder()
    if f then
        for _, m in ipairs(f:GetChildren()) do
            if m:IsA("Model") and not seen[m.Name] then seen[m.Name] = true; o[#o + 1] = m.Name end
        end
    end
    table.sort(o)
    return o
end, function() end, "แตะเพื่อเลือกศัตรู...", false)

UI.CreateButton(pgTele.Right, "วาร์ปไปหาศัตรูที่ใกล้สุด", "วาร์ป", function()
    local name, f, hrp = ddMob.Get(), G.charactersFolder(), G.getHRP()
    if not (name and f and hrp) then UI.notify("กรุณาเลือกชนิดศัตรูก่อน"); return end
    local best, bd
    for _, m in ipairs(f:GetChildren()) do
        if m.Name == name then
            local p = G.posOf(m)
            if p then
                local d = G.dist(p, hrp.Position)
                if not bd or d < bd then best, bd = p, d end
            end
        end
    end
    if best then G.tpTo(CFrame.new(best + Vector3.new(0, 3, 8))) else UI.notify("ไม่พบศัตรูชนิดนี้") end
end)

end

do
-- ==========================================
-- TAB 5: อัตโนมัติ (AUTOMATION)
-- ==========================================
UI.CreateToggle(pgAuto.Left, "ไม่หิว (No Hunger / อิ่มตลอด)", "ล็อกค่าความหิวและกินอาหารเติมหลอดอัตโนมัติ", false, function(on)
    S.noHunger = on
    if on then loopWhile("noHunger", 0.3, G.noHungerTick) end
end)
UI.CreateDropdown(pgAuto.Left, "เลือกอาหารอัตโนมัติ", G.FOODS, function(v) S.foodChoice = v end, "เลือกอาหารอัตโนมัติ...", false)
UI.CreateToggle(pgAuto.Left, "กินข้าวออโต้ (Auto-Eat)", "กินอาหารอัตโนมัติเมื่อหลอดความหิวต่ำกว่าที่ตั้งไว้", false, function(on)
    S.autoEat = on
    G.hungerWarned = false
    if on then loopWhile("autoEat", 1, G.eatTick) end
end)
UI.CreateSlider(pgAuto.Left, "กินเมื่อความหิวต่ำกว่า (%)", 5, 95, 50, function(v) S.eatPct = v end)
UI.CreateToggle(pgAuto.Left, "เติมไฟอัตโนมัติ", "นำท่อนไม้เติมเข้ากองไฟหลักตามรอบเวลา", false, function(on)
    S.autoFuel = on
    if on then
        task.spawn(function()
            while alive and S.autoFuel do
                pcall(G.fuelTick)
                sleepWhile("autoFuel", S.fuelEvery)
            end
        end)
    end
end)
UI.CreateSlider(pgAuto.Left, "เติมทุก ๆ (วินาที)", 5, 60, 20, function(v) S.fuelEvery = v end)

UI.CreateSectionLabel(pgAuto.Left, "ออโต้สร้าง & ปลูกต้นไม้")
UI.CreateButton(pgAuto.Left, "วางท่อนไม้เป็นวงกลม", "สร้างวงกลม", function() F.buildShape("circle") end)
UI.CreateButton(pgAuto.Left, "วางท่อนไม้เป็นสามเหลี่ยม", "สร้างสามเหลี่ยม", function() F.buildShape("triangle") end)
UI.CreateButton(pgAuto.Left, "วางท่อนไม้เป็นสี่เหลี่ยม", "สร้างสี่เหลี่ยม", function() F.buildShape("square") end)
UI.CreateButton(pgAuto.Left, "เริ่มปลูกต้นไม้ออโต้ (รอบตัว)", "ปลูกทั้งหมด", function() task.spawn(F.plantAll) end)
UI.CreateSlider(pgAuto.Left, "ระยะห่างปลูกจากกองไฟ", 12, 45, 22, function(v) S.plantRadius = v end)
UI.CreateSlider(pgAuto.Left, "จำนวนต้นที่ปลูกรอบกองไฟ", 3, 40, 12, function(v) S.plantCount = v end)
UI.CreateButton(pgAuto.Left, "ปลูกรอบกองไฟเป็นวงกลม", "ปลูกวงกลม", function() task.spawn(F.plantAround, "circle") end)
UI.CreateButton(pgAuto.Left, "ปลูกรอบกองไฟเป็นสี่เหลี่ยม", "ปลูกสี่เหลี่ยม", function() task.spawn(F.plantAround, "square") end)
UI.CreateButton(pgAuto.Left, "ปลูกรอบกองไฟเป็นสามเหลี่ยม", "ปลูกสามเหลี่ยม", function() task.spawn(F.plantAround, "triangle") end)

UI.CreateSectionLabel(pgAuto.Left, "ถ้ำค้างคาว & Hard Mode")
UI.CreateToggle(pgAuto.Left, "เติมไฟคริสตัล", "ตีคบเพลิงคริสตัลอัตโนมัติเมื่ออยู่ใกล้", false, function(on)
    S.crystal = on
    if on then loopWhile("crystal", 2, F.crystalTick) end
end)
UI.CreateButton(pgAuto.Left, "เปิดโหมดยาก (Hard Mode)", "วาร์ปและเปิดใช้งาน", F.openHardMode)
UI.CreateToggle(pgAuto.Left, "ไฮไลท์สิ่งมีชีวิตติดเชื้อ", "แสดงไฮไลท์มอนสเตอร์และต้นไม้ติดเชื้อ", false, function(on)
    S.infectedHL = on
    if on then loopWhile("infectedHL", 3, F.infectedHLTick) else F.clearHL("inf") end
end)
UI.CreateToggle(pgAuto.Left, "ตัดต้นไม้ติดเชื้อ", "ฟาร์มต้นไม้ติดเชื้อ (Webbed Tree) อัตโนมัติ", false, function(on)
    S.chopInfected = on
    if on then Farm.ensureLoop() end
end)

-- Right Column: Kid Grab, Map Load, Tame, Deer Stun, Temple, Anti-AFK
UI.CreateToggle(pgAuto.Right, "ออโต้ขโมยเด็ก (Auto Kid)", "วาร์ปไปหาเด็กที่หายและเก็บใส่ถุงอัตโนมัติ", false, function(on)
    S.autoKid = on
    F.resetKids()
    if on then loopWhile("autoKid", 0.25, F.kidTick) end
end)
UI.CreateToggle(pgAuto.Right, "ออโต้โหลดแมพ", "บินวนโหลดพื้นที่แมพ 1 รอบแล้วกลับกองไฟอัตโนมัติ", false, function(on)
    S.autoLoadMap = on
    if on then task.spawn(F.loadMapTick) elseif Farm.isExploring() then Farm.stopExplore("autoLoadMap") end
end)

UI.CreateSectionLabel(pgAuto.Right, "สัตว์เลี้ยง / ป้องกันตัว / วิหารป่า")
UI.CreateToggle(pgAuto.Right, "ออโต้เทมสัตว์", "ให้อาหารสัตว์ที่สามารถเชื่องได้อัตโนมัติ", false, function(on)
    S.autoTame = on
    if on then loopWhile("autoTame", 2, F.tameTick) end
end)
UI.CreateToggle(pgAuto.Right, "สตั้นกวางอัตโนมัติ", "ใช้ไฟฉายส่องสตั้นกวางเมื่อเข้าใกล้", false, function(on)
    S.stunDeer = on
    if on then loopWhile("stunDeer", 0.6, F.stunDeerTick) end
end)
UI.CreateToggle(pgAuto.Right, "แก้วัดป่าอัตโนมัติ (Auto Solve)", "วาร์ปและกดกลไกวิหารป่าอัตโนมัติ", false, function(on)
    S.temple = on
    if on then loopWhile("temple", 3, F.templeTick) end
end)
UI.CreateToggle(pgAuto.Right, "กันหลุดเกม (Anti-AFK)", "ป้องกันโดนเตะออกจากเซิร์ฟเวอร์เมื่อยืนนิ่ง", true, function(on)
    S.antiAFK = on
end)

end

do
-- ==========================================
-- TAB 6: เพิ่มเติม & มองทะลุ (EXTRA & PLAYER ESP)
-- ==========================================
UI.CreateToggle(pgExtra.Left, "ตกปลาง่ายขึ้น (Easy Fish)", "จับปลาอัตโนมัติทันทีที่เบ็ดติด", false, function(on)
    S.easyFish = on
    F.setEasyFish(on)
end)
UI.CreateButton(pgExtra.Left, "ไม่มีวันหนาว (ล้างสภาพอากาศ)", "ล้างหิมะ/อากาศ", F.noColdDays)

UI.CreateSectionLabel(pgExtra.Left, "จัดการหีบ & กล่องสมบัติ")
UI.CreateToggle(pgExtra.Left, "มองทะลุหีบ (Chest ESP)", "ไฮไลท์กล่องสมบัติทั้งหมดให้เห็นทะลุกำแพง", false, function(on)
    S.chestHL = on
    if on then loopWhile("chestHL", 3, F.chestHLTick) else F.clearHL("chest") end
end)
UI.CreateToggle(pgExtra.Left, "เปิดกล่องไวอัตโนมัติ", "เปิดกล่องที่อยู่ใกล้ตัวโดยอัตโนมัติ", false, function(on)
    S.fastOpen = on
    if on then loopWhile("fastOpen", 0.5, F.fastOpenTick) end
end)
UI.CreateButton(pgExtra.Left, "เปิดกล่องทั้งแมพ", "เปิดทุกกล่อง", function() task.spawn(F.openAllChests) end)
UI.CreateButton(pgExtra.Left, "ดึงของที่ได้จากกล่อง", "ดึงของทั้งหมด", function() task.spawn(F.pullChestLoot) end)

UI.CreateSectionLabel(pgExtra.Left, "ลดแล็ก & ประหยัดแบต")
UI.CreateToggle(pgExtra.Left, "ลบสิ่งไม่จำเป็น (ลดแล็ก)", "ลบหญ้าและพุ่มไม้ลดภาระเครื่อง", false, function(on)
    S.lag = on
    if on then loopWhile("lag", 10, F.lagTick) else pcall(function() Lighting.GlobalShadows = G.lightOrig.GlobalShadows end) end
end)
UI.CreateToggle(pgExtra.Left, "ปิดเรนเดอร์ 3D (ประหยัดแบต)", "ปิดภาพ 3D ชั่วคราวตอนเปิดฟาร์มทิ้งไว้", false, function(on)
    S.disable3D = on
    pcall(function() RunService:Set3dRenderingEnabled(not on) end)
end)

-- Right Column: Player ESP
UI.CreateToggle(pgExtra.Right, "เปิด/ปิด มองทะลุผู้เล่น (ESP)", "แสดงกรอบ ชื่อ ระยะ และหลอดเลือดของผู้เล่นอื่น", false, function(on)
    S.playerESP = on
end)
UI.CreateColorPalette(pgExtra.Right, "เลือกสี ESP ผู้เล่น", ESPColorPresets, function(col)
    S.espColor = col
end)
UI.CreateToggle(pgExtra.Right, "แสดงกรอบผู้เล่น (Box ESP)", "แสดงกรอบสี่เหลี่ยมรอบตัวผู้เล่น", true, function(on) S.espBox = on end)
UI.CreateToggle(pgExtra.Right, "แสดงชื่อและระยะห่าง", "แสดงชื่อและระยะห่างเป็นเมตรเหนือศีรษะ", true, function(on) S.espName = on end)
UI.CreateToggle(pgExtra.Right, "แสดงหลอดเลือด", "แสดงแถบพลังชีวิตด้านข้างกรอบ", true, function(on) S.espHealth = on end)
UI.CreateToggle(pgExtra.Right, "แสดงเส้นชี้ตำแหน่ง (Tracer)", "ลากเส้นจากด้านล่างจอไปหาผู้เล่น", false, function(on) S.espTracer = on end)

end

do
-- ==========================================
-- TAB 7: ตั้งค่าเมนู (SETTINGS)
-- ==========================================
local function ApplyUIThemePreset(presetName)
    local preset = ThemePresets[presetName]
    if not preset then return end
    S.uiTheme = presetName
    for k, v in pairs(preset) do Theme[k] = v end
    for _, listener in ipairs(UI.ThemeListeners) do pcall(listener) end
end

local ThemeDropdown = UI.CreateDropdown(pgSet.Left, "เลือกธีมสีเมนู", {
    "เขียวมรกต-ดำ", "เขียวนีออน-ไซเบอร์", "ดำมินิมอล", "น้ำเงินมิดไนท์", "ม่วงอเมทิสต์"
}, function(themeName)
    ApplyUIThemePreset(themeName)
    UI.ShowToast("เปลี่ยนธีมเมนูแล้ว", themeName)
end, "เขียวมรกต-ดำ", false)

local slFontSize = UI.CreateSlider(pgSet.Left, "ขนาดตัวอักษร (%)", 90, 125, S.uiFontScale, function(val)
    UI.ApplyFontScale(val)
end)
local slBgTrans = UI.CreateSlider(pgSet.Left, "ความโปร่งใสพื้นหลัง (%)", 0, 80, 4, function(val)
    UI.ApplyTransparency(val / 100)
end)
local tgBlur = UI.CreateToggle(pgSet.Left, "เบลอฉากหลังขณะเปิดเมนู", "เปิดเอฟเฟกต์เบลอฉากหลังเพื่อความสบายตา", false, function(state)
    S.uiBlur = state
    UI.BlurEffect.Enabled = state and UI.isWindowOpen and not UI.isMinimized
    if UI.BlurEffect.Enabled then Tween(UI.BlurEffect, SmoothInfo, {Size = 12}) end
end)

-- บันทึก / โหลดการตั้งค่า UI
local CONFIG_FILE = "ProScript_99Nights_UIConfig.json"
local function SaveUIConfig()
    if type(writefile) ~= "function" then
        UI.notify("ตัวรันนี้ไม่รองรับการบันทึกไฟล์")
        return
    end
    local data = {
        uiTheme = S.uiTheme,
        uiFontScale = S.uiFontScale,
        uiTransparency = S.uiTransparency,
        uiBlur = S.uiBlur,
    }
    local ok = pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(data)) end)
    UI.notify(ok and "บันทึกการตั้งค่าเมนูแล้ว" or "บันทึกไม่สำเร็จ")
end

local function LoadUIConfig(silent)
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
    if not isfile(CONFIG_FILE) then
        if not silent then UI.notify("ยังไม่มีไฟล์ตั้งค่าที่บันทึกไว้") end
        return
    end
    local ok, t = pcall(function() return HttpService:JSONDecode(readfile(CONFIG_FILE)) end)
    if ok and type(t) == "table" then
        if t.uiTheme and ThemePresets[t.uiTheme] then
            ApplyUIThemePreset(t.uiTheme)
            ThemeDropdown.SetText(t.uiTheme)
        end
        if type(t.uiFontScale) == "number" then
            UI.ApplyFontScale(t.uiFontScale)
            slFontSize.Set(t.uiFontScale, true)
        end
        if type(t.uiTransparency) == "number" then
            UI.ApplyTransparency(t.uiTransparency)
            slBgTrans.Set(math.floor(t.uiTransparency * 100 + 0.5), true)
        end
        if type(t.uiBlur) == "boolean" then
            S.uiBlur = t.uiBlur
            tgBlur.Set(t.uiBlur, true)
            UI.BlurEffect.Enabled = t.uiBlur and UI.isWindowOpen and not UI.isMinimized
        end
        if not silent then UI.notify("โหลดการตั้งค่าเมนูสำเร็จ") end
    end
end

UI.CreateButton(pgSet.Left, "บันทึกการตั้งค่าหน้าตาเมนู", "บันทึกตั้งค่า", SaveUIConfig)
UI.CreateButton(pgSet.Left, "โหลดการตั้งค่าหน้าตาเมนู", "โหลดตั้งค่า", function() LoadUIConfig(false) end)

-- Right Column: Window Management & Script Controls
UI.CreateButton(pgSet.Right, "รีเซ็ตตำแหน่งปุ่มเปิด/ปิด", "ซ้ายบนกลางๆ", function()
    Tween(UI.OpenButton, SmoothInfo, {Position = UI.DefaultOpenBtnPos})
    UI.notify("รีเซ็ตตำแหน่งปุ่มเปิด/ปิดแล้ว")
end)
UI.CreateButton(pgSet.Right, "คืนค่าขนาดหน้าต่าง", "ขนาดมาตรฐาน", function()
    if UI.isMinimized then
        UI.isMinimized = false
        UI.MinBarV.Visible = false
        UI.TopDivider.Visible = true
        UI.TopFix.Visible = true
        UI.BodyFrame.Visible = true
        UI.ResizeHandle.Visible = true
    end
    Tween(UI.MainFrame, SmoothInfo, {
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, UI.DefaultW, 0, UI.DefaultH)
    })
    UI.savedSize = UDim2.new(0, UI.DefaultW, 0, UI.DefaultH)
    UI.notify("คืนค่าตำแหน่งและขนาดหน้าต่างแล้ว")
end)
UI.CreateButton(pgSet.Right, "รีเฟรชรายการต้นไม้ / กองไฟ", "รีเฟรช", function()
    G.fireCache = nil; Farm.reset(); Farm.refresh()
    UI.notify("รีเฟรชแล้ว (พบต้นไม้ " .. Farm.count() .. " ต้น)")
end)
UI.CreateButton(pgSet.Right, "ปิดทุกฟังก์ชันที่เปิดอยู่", "ปิดทั้งหมด", function()
    for k, v in pairs(S) do if type(v) == "boolean" and k ~= "antiAFK" then S[k] = false end end
    G.stopFly(); G.restoreFog(); G.restoreBright()
    F.clearHL()
    UI.notify("ปิดทุกฟังก์ชันเรียบร้อยแล้ว")
end)
UI.CreateButton(pgSet.Right, "ช่องยูทูป: ช่องนี้เรื่องโปร", "เรื่องโปร Hub", function()
    UI.ShowToast("ช่องนี้เรื่องโปร", "ขอบคุณที่ติดตามและใช้งาน ProScript Hub!")
end)
UI.CreateButton(pgSet.Right, "ดิสคอร์ดกลุ่มพูดคุย", "คัดลอกลิงก์", function(btn)
    pcall(function()
        local clip = (type(setclipboard) == "function" and setclipboard) or (type(toclipboard) == "function" and toclipboard)
        if clip then
            clip(DISCORD_URL)
            btn.Text = "คัดลอกแล้ว!"
            UI.ShowToast("คัดลอกลิงก์ดิสคอร์ดแล้ว!", DISCORD_URL)
            task.wait(1.5)
            if btn.Parent then btn.Text = "คัดลอกลิงก์" end
        else
            UI.ShowToast("ดิสคอร์ด", DISCORD_URL)
        end
    end)
end)
UI.CreateButton(pgSet.Right, "ปิดสคริปต์ถาวร (Unload)", "ปิดสคริปต์", G.shutdown)

end

-- เปิดแท็บแรกและโหลดการตั้งค่า UI อัตโนมัติ
UI.ActivateTab(UI.AllTabs[1])
task.defer(function() LoadUIConfig(true) end)

pcall(function()
    local env = (getgenv and getgenv()) or _G
    env.PROSCRIPT_99N_UI = { Gui = UI.ScreenGui, Shutdown = G.shutdown, Notify = UI.notify }
end)
