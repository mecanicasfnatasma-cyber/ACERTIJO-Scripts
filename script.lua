--[[  ACERTIJO.NET  |  DUELS [v3.5]  |  By acertijo  ]]

local Players      = game:GetService("Players")
local UIS          = game:GetService("UserInputService")
local RunService   = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting     = game:GetService("Lighting")
local HttpService  = game:GetService("HttpService")
local VirtualUser  = game:GetService("VirtualUser")
local Stats        = game:GetService("Stats")

local LP = Players.LocalPlayer

local RED    = Color3.fromRGB(230, 45, 55)
local GREEN  = Color3.fromRGB(35, 225, 115)
local WHITE  = Color3.fromRGB(240, 240, 245)
local DIM    = Color3.fromRGB(160, 160, 172)
local BG     = Color3.fromRGB(16, 16, 19)
local ROW    = Color3.fromRGB(38, 38, 44)
local SIDE   = Color3.fromRGB(22, 22, 26)

local F_T = Enum.Font.GothamBlack
local F_B = Enum.Font.GothamBold
local F_N = Enum.Font.Gotham

local API = "https://raw.githubusercontent.com/nexvyrr/SheriffsvsAsesinos-/refs/heads/main/7dui"

for _, p in ipairs({game:GetService("CoreGui"), LP:WaitForChild("PlayerGui")}) do
    local o = p:FindFirstChild("ACERTIJO_NET") if o then o:Destroy() end
end

local CONNS = {}
local function conn(c) table.insert(CONNS, c) return c end

local GUI = Instance.new("ScreenGui")
GUI.Name = "ACERTIJO_NET"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
if not pcall(function() GUI.Parent = game:GetService("CoreGui") end) then
    GUI.Parent = LP:WaitForChild("PlayerGui")
end

local function cr(o, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r or 8) c.Parent = o return c end
local function st(o, c, t, tr) local s = Instance.new("UIStroke") s.Color = c s.Thickness = t or 1 s.Transparency = tr or 0 s.Parent = o return s end

local function notify(txt, col)
    local n = Instance.new("Frame")
    n.Parent = GUI
    n.Size = UDim2.fromOffset(220, 36)
    n.Position = UDim2.new(0, 16, 1, -70)
    n.BackgroundColor3 = SIDE
    n.ZIndex = 90
    cr(n, 8) st(n, col or GREEN, 1.5)
    local l = Instance.new("TextLabel")
    l.Parent = n l.Size = UDim2.new(1, -16, 1, 0) l.Position = UDim2.fromOffset(10, 0)
    l.BackgroundTransparency = 1 l.Font = F_B l.TextSize = 11 l.TextColor3 = WHITE
    l.TextXAlignment = Enum.TextXAlignment.Left l.Text = txt l.ZIndex = 91
    task.delay(2.6, function()
        TweenService:Create(n, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        TweenService:Create(l, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
        task.wait(0.35) n:Destroy()
    end)
end

--================= BOTÓN FLOTANTE =================
local BTN = Instance.new("TextButton")
BTN.Parent = GUI
BTN.Size = UDim2.fromOffset(38, 38)
BTN.Position = UDim2.new(0, 16, 0.5, -19)
BTN.BackgroundColor3 = BG
BTN.Text = "A"
BTN.TextColor3 = GREEN
BTN.Font = F_T
BTN.TextSize = 19
BTN.AutoButtonColor = false
BTN.ZIndex = 80
cr(BTN, 19)
local bst = st(BTN, RED, 2)

local dragging, dS, sP, moved = false, nil, nil, false
BTN.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        dragging, moved = true, false
        dS, sP = i.Position, BTN.Position
        i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
conn(UIS.InputChanged:Connect(function(i)
    if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
        local d = i.Position - dS
        if math.abs(d.X) > 6 or math.abs(d.Y) > 6 then moved = true end
        BTN.Position = UDim2.new(sP.X.Scale, sP.X.Offset + d.X, sP.Y.Scale, sP.Y.Offset + d.Y)
    end
end))

--================= CÍRCULO FOV =================
local FOVC = Instance.new("Frame")
FOVC.Parent = GUI
FOVC.AnchorPoint = Vector2.new(0.5, 0.5)
FOVC.Position = UDim2.new(0.5, 0, 0.5, 0)
FOVC.Size = UDim2.fromOffset(252, 252)
FOVC.BackgroundTransparency = 1
FOVC.Visible = false
FOVC.ZIndex = 5
cr(FOVC, 999)
st(FOVC, WHITE, 1, 0.45)

--================= VENTANA =================
local MAIN = Instance.new("Frame")
MAIN.Parent = GUI
MAIN.Size = UDim2.fromOffset(640, 345)
MAIN.Position = UDim2.new(0.5, -320, 0.5, -172)
MAIN.BackgroundColor3 = BG
MAIN.BackgroundTransparency = 0.08
MAIN.BorderSizePixel = 0
MAIN.Visible = false
MAIN.ZIndex = 40
cr(MAIN, 12)
st(MAIN, Color3.fromRGB(60, 60, 70), 1)

-- barra superior
local TOP = Instance.new("Frame")
TOP.Parent = MAIN
TOP.Size = UDim2.new(1, 0, 0, 46)
TOP.BackgroundTransparency = 1
TOP.ZIndex = 41

local T1 = Instance.new("TextLabel")
T1.Parent = TOP
T1.BackgroundTransparency = 1
T1.Position = UDim2.fromOffset(14, 8)
T1.Size = UDim2.new(1, -220, 0, 16)
T1.Font = F_T
T1.Text = "ACERTIJO<span style='color:rgb(35,225,115)'>.NET</span> | DUELS [v3.5]"
T1.TextColor3 = WHITE
T1.TextSize = 14
T1.RichText = true
T1.TextXAlignment = Enum.TextXAlignment.Left
T1.ZIndex = 42

local T2 = Instance.new("TextLabel")
T2.Parent = TOP
T2.BackgroundTransparency = 1
T2.Position = UDim2.fromOffset(15, 25)
T2.Size = UDim2.new(1, -220, 0, 12)
T2.Font = F_N
T2.Text = "By acertijo"
T2.TextColor3 = DIM
T2.TextSize = 10
T2.TextXAlignment = Enum.TextXAlignment.Left
T2.ZIndex = 42

local PROF = Instance.new("TextButton")
PROF.Parent = TOP
PROF.Size = UDim2.fromOffset(28, 18)
PROF.Position = UDim2.new(1, -212, 0, 13)
PROF.BackgroundColor3 = GREEN
PROF.Text = "A"
PROF.TextColor3 = BG
PROF.Font = F_T
PROF.TextSize = 11
PROF.AutoButtonColor = false
PROF.ZIndex = 42
cr(PROF, 9)

local PING = Instance.new("TextButton")
PING.Parent = TOP
PING.Size = UDim2.fromOffset(66, 18)
PING.Position = UDim2.new(1, -178, 0, 13)
PING.BackgroundColor3 = Color3.fromRGB(240, 170, 40)
PING.Text = " 0 ms"
PING.TextColor3 = BG
PING.Font = F_B
PING.TextSize = 10
PING.AutoButtonColor = false
PING.ZIndex = 42
cr(PING, 9)
local dot = Instance.new("Frame")
dot.Parent = PING
dot.Size = UDim2.fromOffset(7, 7)
dot.Position = UDim2.fromOffset(7, 6)
dot.BackgroundColor3 = BG
dot.ZIndex = 43
cr(dot, 4)

local function chrome(txt, x)
    local b = Instance.new("TextButton")
    b.Parent = TOP
    b.Size = UDim2.fromOffset(22, 22)
    b.Position = UDim2.new(1, x, 0, 11)
    b.BackgroundTransparency = 1
    b.Text = txt
    b.TextColor3 = DIM
    b.Font = F_B
    b.TextSize = 13
    b.AutoButtonColor = false
    b.ZIndex = 42
    return b
end
local BTN_MIN  = chrome("–", -108)
local BTN_EXP  = chrome("⤢", -80)
local BTN_CLS  = chrome("✕", -50)

-- drag ventana
TOP.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        local st0, sp0 = i.Position, MAIN.Position
        local c
        c = UIS.InputChanged:Connect(function(m)
            if m.UserInputType == Enum.UserInputType.MouseMovement or m.UserInputType == Enum.UserInputType.Touch then
                local d = m.Position - st0
                MAIN.Position = UDim2.new(sp0.X.Scale, sp0.X.Offset + d.X, sp0.Y.Scale, sp0.Y.Offset + d.Y)
            end
        end)
        conn(c)
        UIS.InputEnded:Connect(function(m)
            if m.UserInputType == Enum.UserInputType.MouseButton1 or m.UserInputType == Enum.UserInputType.Touch then
                c:Disconnect()
            end
        end)
    end
end)

-- buscador
local SEARCH = Instance.new("Frame")
SEARCH.Parent = MAIN
SEARCH.Position = UDim2.fromOffset(10, 52)
SEARCH.Size = UDim2.new(0, 168, 0, 28)
SEARCH.BackgroundColor3 = ROW
SEARCH.BackgroundTransparency = 0.35
SEARCH.ZIndex = 42
cr(SEARCH, 8)
local SI = Instance.new("TextBox")
SI.Parent = SEARCH
SI.Size = UDim2.new(1, -16, 1, 0)
SI.Position = UDim2.fromOffset(8, 0)
SI.BackgroundTransparency = 1
SI.Font = F_N
SI.TextSize = 11
SI.TextColor3 = WHITE
SI.PlaceholderText = "Search"
SI.PlaceholderColor3 = DIM
SI.TextXAlignment = Enum.TextXAlignment.Left
SI.ClearTextOnFocus = false
SI.ZIndex = 43

-- sidebar
local SIDEBAR = Instance.new("Frame")
SIDEBAR.Parent = MAIN
SIDEBAR.Position = UDim2.fromOffset(10, 88)
SIDEBAR.Size = UDim2.new(0, 168, 1, -98)
SIDEBAR.BackgroundTransparency = 1
SIDEBAR.ZIndex = 42
local slay = Instance.new("UIListLayout")
slay.Parent = SIDEBAR
slay.SortOrder = Enum.SortOrder.LayoutOrder
slay.Padding = UDim.new(0, 2)

local CONTENT = Instance.new("Frame")
CONTENT.Parent = MAIN
CONTENT.Position = UDim2.fromOffset(188, 52)
CONTENT.Size = UDim2.new(1, -198, 1, -62)
CONTENT.BackgroundTransparency = 1
CONTENT.ZIndex = 42

--================= ESTADO =================
local State = {
    fovShow = false, fovSize = 252, aimTarget = "Cabeza",
    esp = false, espColor = Color3.fromRGB(255, 110, 170), espBox = false, espName = false, espGlow = true,
    hitbox = false, hitboxInv = false, hitboxSize = 28, hitboxColor = RED,
    killAll = false, invisible = false,
    speed = 16, jump = 50, fly = false, noclip = false, infJump = false,
    fullbright = false,
}
local ROWS = {}

local function hum() local c = LP.Character return c and c:FindFirstChildOfClass("Humanoid") end

--================= WIDGETS =================
local function head(parent, icon, text)
    local h = Instance.new("Frame")
    h.Parent = parent
    h.Size = UDim2.new(1, 0, 0, 20)
    h.BackgroundTransparency = 1
    h.ZIndex = 43
    local i = Instance.new("TextLabel")
    i.Parent = h
    i.Size = UDim2.fromOffset(16, 20)
    i.BackgroundTransparency = 1
    i.Font = F_B
    i.TextSize = 12
    i.TextColor3 = RED
    i.Text = icon
    i.ZIndex = 44
    local t = Instance.new("TextLabel")
    t.Parent = h
    t.Position = UDim2.fromOffset(18, 0)
    t.Size = UDim2.new(1, -18, 1, 0)
    t.BackgroundTransparency = 1
    t.Font = F_B
    t.TextSize = 11
    t.TextColor3 = WHITE
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Text = text
    t.ZIndex = 44
    return h
end

local function row(parent, text)
    local r = Instance.new("Frame")
    r.Parent = parent
    r.Size = UDim2.new(1, 0, 0, 33)
    r.BackgroundColor3 = ROW
    r.BackgroundTransparency = 0.4
    r.BorderSizePixel = 0
    r.ZIndex = 43
    cr(r, 8)
    local l = Instance.new("TextLabel")
    l.Parent = r
    l.Size = UDim2.new(1, -60, 1, 0)
    l.Position = UDim2.fromOffset(12, 0)
    l.BackgroundTransparency = 1
    l.Font = F_N
    l.TextSize = 11
    l.TextColor3 = WHITE
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Text = text
    l.ZIndex = 44
    table.insert(ROWS, {f = r, t = string.lower(text)})
    return r
end

local function pill(r, def, cb)
    local b = Instance.new("TextButton")
    b.Parent = r
    b.Size = UDim2.fromOffset(34, 17)
    b.Position = UDim2.new(1, -46, 0.5, -8)
    b.BackgroundColor3 = Color3.fromRGB(120, 40, 45)
    b.Text = ""
    b.AutoButtonColor = false
    b.ZIndex = 44
    cr(b, 9)
    local k = Instance.new("Frame")
    k.Parent = b
    k.Size = UDim2.fromOffset(13, 13)
    k.Position = UDim2.fromOffset(2, 2)
    k.BackgroundColor3 = WHITE
    k.ZIndex = 45
    cr(k, 7)
    local on = def and true or false
    local function draw()
        if on then
            b.BackgroundColor3 = GREEN
            TweenService:Create(k, TweenInfo.new(0.12), {Position = UDim2.fromOffset(19, 2)}):Play()
        else
            b.BackgroundColor3 = Color3.fromRGB(120, 40, 45)
            TweenService:Create(k, TweenInfo.new(0.12), {Position = UDim2.fromOffset(2, 2)}):Play()
        end
    end
    b.MouseButton1Click:Connect(function() on = not on draw() pcall(cb, on) end)
    draw()
    return b
end

local function slider(r, min, max, def, cb)
    local v = Instance.new("TextLabel")
    v.Parent = r
    v.Size = UDim2.fromOffset(46, 33)
    v.Position = UDim2.new(1, -140, 0, 0)
    v.BackgroundTransparency = 1
    v.Font = F_B
    v.TextSize = 10
    v.TextColor3 = DIM
    v.TextXAlignment = Enum.TextXAlignment.Right
    v.Text = tostring(def)
    v.ZIndex = 44
    local tr = Instance.new("Frame")
    tr.Parent = r
    tr.Size = UDim2.fromOffset(78, 4)
    tr.Position = UDim2.new(1, -88, 0.5, -2)
    tr.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
    tr.BorderSizePixel = 0
    tr.ZIndex = 44
    cr(tr, 2)
    local fl = Instance.new("Frame")
    fl.Parent = tr
    fl.Size = UDim2.new((def - min) / (max - min), 0, 1, 0)
    fl.BackgroundColor3 = RED
    fl.BorderSizePixel = 0
    fl.ZIndex = 45
    cr(fl, 2)
    local hold = false
    local function set(a)
        a = math.clamp(a, 0, 1)
        local n = math.floor(min + (max - min) * a + 0.5)
        fl.Size = UDim2.new(a, 0, 1, 0)
        v.Text = tostring(n)
        pcall(cb, n)
    end
    tr.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            hold = true
            set((i.Position.X - tr.AbsolutePosition.X) / tr.AbsoluteSize.X)
        end
    end)
    conn(UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then hold = false end
    end))
    conn(UIS.InputChanged:Connect(function(i)
        if hold and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            set((i.Position.X - tr.AbsolutePosition.X) / tr.AbsoluteSize.X)
        end
    end))
    set((def - min) / (max - min))
end

local function dropdown(r, opts, def, cb)
    local b = Instance.new("TextButton")
    b.Parent = r
    b.Size = UDim2.fromOffset(92, 20)
    b.Position = UDim2.new(1, -104, 0.5, -10)
    b.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    b.Text = def .. "  ◇"
    b.TextColor3 = WHITE
    b.Font = F_N
    b.TextSize = 10
    b.AutoButtonColor = false
    b.ZIndex = 45
    cr(b, 6)
    local idx = 1
    for n, o in ipairs(opts) do if o == def then idx = n end end
    b.MouseButton1Click:Connect(function()
        idx = idx % #opts + 1
        b.Text = opts[idx] .. "  ◇"
        pcall(cb, opts[idx])
    end)
end

local function colorRow(r, def, cb)
    local b = Instance.new("TextButton")
    b.Parent = r
    b.Size = UDim2.fromOffset(20, 20)
    b.Position = UDim2.new(1, -34, 0.5, -10)
    b.BackgroundColor3 = def
    b.Text = ""
    b.AutoButtonColor = false
    b.ZIndex = 45
    cr(b, 5)
    local PAL = {Color3.fromRGB(230,45,55), Color3.fromRGB(35,225,115), Color3.fromRGB(255,110,170),
                 Color3.fromRGB(70,160,255), Color3.fromRGB(255,215,60), Color3.fromRGB(255,255,255)}
    local open = false
    local p = Instance.new("Frame")
    p.Parent = r
    p.Size = UDim2.fromOffset(150, 24)
    p.Position = UDim2.new(1, -186, 1, 4)
    p.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    p.Visible = false
    p.ZIndex = 60
    cr(p, 6) st(p, RED, 1)
    local pl = Instance.new("UIListLayout")
    pl.Parent = p
    pl.FillDirection = Enum.FillDirection.Horizontal
    pl.Padding = UDim.new(0, 3)
    pl.VerticalAlignment = Enum.VerticalAlignment.Center
    pl.HorizontalAlignment = Enum.HorizontalAlignment.Center
    for _, c in ipairs(PAL) do
        local s = Instance.new("TextButton")
        s.Parent = p
        s.Size = UDim2.fromOffset(20, 20)
        s.BackgroundColor3 = c
        s.Text = ""
        s.ZIndex = 61
        cr(s, 4)
        s.MouseButton1Click:Connect(function()
            b.BackgroundColor3 = c
            p.Visible = false
            pcall(cb, c)
        end)
    end
    b.MouseButton1Click:Connect(function() p.Visible = not p.Visible end)
end

local function actBtn(parent, text, col, cb)
    local b = Instance.new("TextButton")
    b.Parent = parent
    b.Size = UDim2.new(1, 0, 0, 30)
    b.BackgroundColor3 = col or Color3.fromRGB(60, 60, 70)
    b.Text = text
    b.TextColor3 = WHITE
    b.Font = F_B
    b.TextSize = 11
    b.AutoButtonColor = false
    b.ZIndex = 44
    cr(b, 8)
    b.MouseButton1Click:Connect(function() pcall(cb) end)
end

local function gap(parent, h) local f = Instance.new("Frame") f.Parent = parent f.Size = UDim2.new(1,0,0,h or 6) f.BackgroundTransparency = 1 f.ZIndex = 43 end

--================= PÁGINAS =================
local PAGES, TABS = {}, {}
local curPage = nil

local function page(name, icon, label_, isSection)
    if isSection then
        local s = Instance.new("TextLabel")
        s.Parent = SIDEBAR
        s.Size = UDim2.new(1, 0, 0, 16)
        s.BackgroundTransparency = 1
        s.Font = F_N
        s.TextSize = 10
        s.TextColor3 = DIM
        s.TextXAlignment = Enum.TextXAlignment.Left
        s.Text = "  " .. name
        s.ZIndex = 43
        return
    end
    local b = Instance.new("TextButton")
    b.Parent = SIDEBAR
    b.Size = UDim2.new(1, 0, 0, 27)
    b.BackgroundColor3 = ROW
    b.BackgroundTransparency = 1
    b.Text = ""
    b.AutoButtonColor = false
    b.ZIndex = 43
    cr(b, 7)
    local i = Instance.new("TextLabel")
    i.Parent = b
    i.Size = UDim2.fromOffset(20, 27)
    i.Position = UDim2.fromOffset(8, 0)
    i.BackgroundTransparency = 1
    i.Font = F_B
    i.TextSize = 12
    i.TextColor3 = RED
    i.Text = icon
    i.ZIndex = 44
    local t = Instance.new("TextLabel")
    t.Parent = b
    t.Position = UDim2.fromOffset(30, 0)
    t.Size = UDim2.new(1, -30, 1, 0)
    t.BackgroundTransparency = 1
    t.Font = F_N
    t.TextSize = 11
    t.TextColor3 = DIM
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Text = label_
    t.ZIndex = 44

    local p = Instance.new("ScrollingFrame")
    p.Parent = CONTENT
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.BorderSizePixel = 0
    p.ScrollBarThickness = 3
    p.ScrollBarImageColor3 = RED
    p.CanvasSize = UDim2.new()
    p.AutomaticCanvasSize = Enum.AutomaticSize.Y
    p.Visible = false
    p.ZIndex = 43
    local l = Instance.new("UIListLayout")
    l.Parent = p
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Padding = UDim.new(0, 5)
    local pd = Instance.new("UIPadding")
    pd.Parent = p
    pd.PaddingRight = UDim.new(0, 6)
    PAGES[label_] = p

    b.MouseButton1Click:Connect(function()
        curPage = label_
        for n, pg in pairs(PAGES) do pg.Visible = (n == label_) end
        for _, tb in ipairs(TABS) do
            tb.bg.BackgroundTransparency = 1
            tb.t.TextColor3 = DIM
            tb.i.TextColor3 = RED
        end
        b.BackgroundTransparency = 0.55
        b.BackgroundColor3 = Color3.fromRGB(70, 30, 34)
        t.TextColor3 = WHITE
        i.TextColor3 = GREEN
    end)
    table.insert(TABS, {b = b, t = t, i = i})
    return p
end

local pgGraf = page("", "▤", "Gráficos")
local pgBtn  = page("", "◉", "Botones")
page("Combate principal", "", "", true)
local pgHome = page("", "⌂", "Inició")
local pgAim  = page("", "✛", "Aimbot")
local pgVis  = page("", "◉", "Visual")
local pgKill = page("", "⚠", "Kill All")
local pgInv  = page("", "◌", "Invisible")
local pgTrap = page("", "⚡", "Tramposo")

--================= CONTENIDO =================
-- Gráficos
head(pgGraf, "▤", "Gráficos")
local r = row(pgGraf, "FOV de cámara") slider(r, 40, 120, 70, function(v)
    local c = workspace.CurrentCamera if c then c.FieldOfView = v end
end)
r = row(pgGraf, "Fullbright") pill(r, false, function(s)
    State.fullbright = s
    Lighting.Brightness = s and 3 or 1
    Lighting.ClockTime = s and 14 or 14
    Lighting.GlobalShadows = not s
    Lighting.FogEnd = 100000
end)
r = row(pgGraf, "Sin niebla") pill(r, false, function(s) Lighting.FogEnd = s and 100000 or 1000 end)

-- Botones
head(pgBtn, "◉", "Botones rápidos")
actBtn(pgBtn, "Equipar pistola", nil, function()
    local b = LP:FindFirstChildOfClass("Backpack")
    for _, t in ipairs(b and b:GetChildren() or {}) do
        if t:IsA("Tool") and t.Name:lower():find("pistol") or t:IsA("Tool") and t.Name:lower():find("gun") then
            hum():EquipTool(t) break
        end
    end
end)
actBtn(pgBtn, "Recargar (R)", nil, function()
    local vim = game:GetService("VirtualInputManager")
    vim:SendKeyEvent(true, Enum.KeyCode.R, false, game)
    task.wait(0.05)
    vim:SendKeyEvent(false, Enum.KeyCo
