local a = cloneref or clonereference or function(a)
    return a
end
local b = a(game:GetService('Workspace'))
local c = a(game:GetService('Players'))
local d = a(game:GetService('ReplicatedStorage'))
local e = a(game:GetService('CoreGui'))
local f = a(game:GetService('RunService'))
local g = a(game:GetService('HttpService'))
local h = a(game:GetService('PathfindingService'))
local i = a(game:GetService('VirtualInputManager'))
local j = a(game:GetService('TextChatService'))
local k = a(game:GetService('UserInputService'))
local l = a(game:GetService('Lighting'))
local m = a(game:GetService('Stats'))
local n = request or http_request or (http and http.request) or (syn and syn.request)
local o

do
    local p

    pcall(function()
        p = typeof(getgenv) == 'function' and getgenv() or nil
    end)

    o = (p and p.ForsakenFK) or {}

    if p and not p.ForsakenFK then
        p.ForsakenFK = o
    end
end

function o.tryRequire(p)
    local q, r = pcall(require, p)

    return q and r or nil
end

if not o.core then
    o.core = true

    local p = c.LocalPlayer

    function o.make(q, r, s)
        local t = Instance.new(q)
        local u = r and r.Children

        if r then
            for v, w in pairs(r)do
                if v ~= 'Children' then
                    pcall(function()
                        t[v] = w
                    end)
                end
            end
        end
        if u then
            for v, w in ipairs(u)do
                w.Parent = t
            end
        end
        if s then
            t.Parent = s
        end

        return t
    end

    local q = {
        [0] = Enum.Font.Gotham,
        [1] = Enum.Font.GothamMedium,
        [2] = Enum.Font.Code,
        [3] = Enum.Font.RobotoMono,
    }
    local r

    local function s()
        if r and r.Parent then
            return r
        end

        local t

        pcall(function()
            if gethui then
                t = gethui()
            end
        end)

        if not t then
            pcall(function()
                t = game:GetService('CoreGui')
            end)
        end
        if not t then
            pcall(function()
                local u = c.LocalPlayer or p

                t = u and u:WaitForChild('PlayerGui', 5) or nil
            end)
        end
        if not t then
            return nil
        end

        local u = Instance.new('ScreenGui')

        u.Name = 'FK_TextTags'
        u.ResetOnSpawn = false
        u.IgnoreGuiInset = true
        u.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

        pcall(function()
            u.DisplayOrder = 100
        end)

        u.Parent = t
        r = u

        return u
    end

    function o.textTag()
        local t = s()
        local u = Instance.new('TextLabel')

        u.BackgroundTransparency = 1
        u.AutomaticSize = Enum.AutomaticSize.XY
        u.Size = UDim2.new(0, 0, 0, 0)
        u.Font = Enum.Font.Code
        u.TextSize = 14
        u.TextColor3 = Color3.new(1, 1, 1)
        u.TextStrokeTransparency = 0
        u.TextStrokeColor3 = Color3.new(0, 0, 0)
        u.TextWrapped = false
        u.Text = ''
        u.Visible = false

        if t then
            u.Parent = t
        end

        local v, w = true, true
        local x = Vector2.new(0, 0)

        local function y()
            u.AnchorPoint = Vector2.new(v and 0.5 or 0, v and 0.5 or 0)
            u.Position = UDim2.new(0, x.X, 0, x.Y)
        end

        y()

        local z = {
            Center = true,
            Outline = true,
            Font = 2,
        }

        return setmetatable({
            Remove = function()
                pcall(function()
                    u:Destroy()
                end)
            end,
            Destroy = function()
                pcall(function()
                    u:Destroy()
                end)
            end,
        }, {
            __index = function(A, B)
                if B == 'Visible' then
                    return u.Visible
                elseif B == 'Text' then
                    return u.Text
                elseif B == 'Size' then
                    return u.TextSize
                elseif B == 'Color' then
                    return u.TextColor3
                elseif B == 'Position' then
                    return x
                elseif B == 'Center' then
                    return v
                elseif B == 'Outline' then
                    return w
                elseif B == 'Font' then
                    return z.Font
                end

                return z[B]
            end,
            __newindex = function(A, B, C)
                if B == 'Visible' then
                    if C and not u.Parent then
                        local D = s()

                        if D then
                            u.Parent = D
                        end
                    end

                    u.Visible = C and true or false
                elseif B == 'Text' then
                    u.Text = C
                elseif B == 'Size' then
                    u.TextSize = C
                elseif B == 'Color' then
                    u.TextColor3 = C
                elseif B == 'Position' then
                    x = C
                    u.Position = UDim2.new(0, x.X, 0, x.Y)
                elseif B == 'Center' then
                    v = C and true or false
                    z.Center = v

                    y()
                elseif B == 'Outline' then
                    w = C and true or false
                    z.Outline = w
                    u.TextStrokeTransparency = w and 0 or 1
                elseif B == 'Font' then
                    z.Font = C
                    u.Font = q[C] or Enum.Font.Code
                else
                    z[B] = C
                end
            end,
        })
    end

    local t, u = {}, {}
    local v, w = {}, {}

    local function x(y, z, A)
        task.spawn(function()
            while true do
                local B = b:FindFirstChild('Players')
                local C = B and B:FindFirstChild(y)

                if C then
                    local function D(E)
                        if E:IsA('Model') and not A[E] then
                            A[E] = true

                            table.insert(z, E)
                        end
                    end
                    local function E(F)
                        A[F] = nil

                        for G = #z, 1, -1 do
                            if z[G] == F then
                                table.remove(z, G)
                            end
                        end
                    end

                    local F = C.ChildAdded:Connect(D)
                    local G = C.ChildRemoved:Connect(E)
                    local H = false
                    local I = B.ChildRemoved:Connect(function(I)
                        if I == C then
                            H = true
                        end
                    end)

                    for J, K in ipairs(C:GetChildren())do
                        D(K)
                    end

                    while C.Parent and not H do
                        task.wait(1)
                    end

                    F:Disconnect()
                    G:Disconnect()
                    I:Disconnect()

                    for J = #z, 1, -1 do
                        A[z[J] ] = nil

                        table.remove(z, J)
                    end
                end

                task.wait(1)
            end
        end)
    end

    x('Killers', t, v)
    x('Survivors', u, w)

    o.Roster = {
        killers = function()
            return t
        end,
        survivors = function()
            return u
        end,
    }

    local y = setmetatable({}, {
        __mode = 'k',
    })

    function o.rayParams(z)
        local A = (z and z[1]) or b
        local B = y[A]

        if not B then
            B = RaycastParams.new()
            B.FilterType = Enum.RaycastFilterType.Exclude
            B.IgnoreWater = true
            y[A] = B
        end

        B.FilterDescendantsInstances = z or {}

        return B
    end

    o.sounds = {}

    do
        local z = {}

        function o.sounds.on(A)
            z[#z + 1] = A

            local B = #z

            return function()
                z[B] = nil
            end
        end

        local function A(B)
            if not B:IsA('Sound') or B:GetAttribute('__FK_SOUND') then
                return
            end

            B:SetAttribute('__FK_SOUND', true)

            local function C()
                for D = 1, #z do
                    local E = z[D]

                    if E then
                        pcall(E, B)
                    end
                end
            end

            B.Played:Connect(C)
            B:GetPropertyChangedSignal('IsPlaying'):Connect(function()
                if B.IsPlaying then
                    C()
                end
            end)

            if B.IsPlaying then
                C()
            end
        end

        task.delay(0.5, function()
            for B, C in ipairs(b:GetDescendants())do
                pcall(A, C)
            end

            b.DescendantAdded:Connect(function(B)
                task.defer(function()
                    pcall(A, B)
                end)
            end)
        end)
    end

    o.namecall = {}

    do
        local z = {}
        local A = false

        function o.namecall.add(B)
            o.namecall.install()

            z[#z + 1] = B

            local C = #z

            return function()
                z[C] = nil
            end
        end
        function o.namecall.install()
            if A then
                return
            end

            A = true

            local B

            local function C(D, ...)
                local E = getnamecallmethod and getnamecallmethod()

                if E == 'FireServer' or E == 'InvokeServer' then
                    local F = {...}

                    for G = 1, #z do
                        local H = z[G]

                        if H then
                            local I, J = pcall(H, D, E, F)

                            if I then
                                if J == false then
                                    return
                                end
                                if type(J) == 'table' then
                                    F = J
                                end
                            end
                        end
                    end

                    return B(D, table.unpack(F))
                end

                return B(D, ...)
            end

            local D = newcclosure and newcclosure(C) or C

            if hookmetamethod then
                B = hookmetamethod(game, '__namecall', D)
            else
                local E = getrawmetatable(game)

                B = E.__namecall

                setreadonly(E, false)

                E.__namecall = D

                setreadonly(E, true)
            end
        end
    end
end

function o.liveTargetRoot(p, q, r, s, t, u)
    if typeof(p) ~= 'Instance' or not q or p.Parent ~= q then
        return nil
    end

    local v = p:FindFirstChild('HumanoidRootPart')

    if not v and t then
        v = p.PrimaryPart
    end

    local w = p:FindFirstChildOfClass('Humanoid')

    if not v or not v:IsA('BasePart') or not w or w.Health <= 0 then
        return nil
    end
    if u and p:GetAttribute('Undetectable') then
        return nil
    end
    if (v.Position - r).Magnitude > s then
        return nil
    end

    return v
end
function o.disconnectAll(p)
    for q, r in ipairs(p)do
        if r and r.Connected then
            r:Disconnect()
        end
    end

    table.clear(p)
end
function o.killerRayParams(p)
    local q = RaycastParams.new()

    q.FilterType = Enum.RaycastFilterType.Exclude
    q.RespectCanCollide = true

    local r = b:FindFirstChild('Players')

    q.FilterDescendantsInstances = r and {r} or {p}

    pcall(function()
        q.CollisionGroup = 'Killers'
    end)

    return q
end
function o.interceptTime(p, q, r)
    if r <= 0 then
        return 0
    end

    local s = q:Dot(q) - r * r
    local t = 2 * p:Dot(q)
    local u = p:Dot(p)

    if u < 0.0001 then
        return 0
    end
    if math.abs(s) < 0.0001 then
        if math.abs(t) > 0.0001 and -u / t >= 0 then
            return -u / t
        end
    else
        local v = t * t - 4 * s * u

        if v >= 0 then
            local w = math.sqrt(v)
            local x, y = (-t - w) / (2 * s), (-t + w) / (2 * s)
            local z = math.huge

            if x >= 0 then
                z = x
            end
            if y >= 0 then
                z = math.min(z, y)
            end
            if z < math.huge then
                return z
            end
        end
    end

    return p.Magnitude / r
end

local p
local q
local r = c.LocalPlayer
local s = r.PlayerGui
local t = b.CurrentCamera
local u = d:FindFirstChild('Assets') or d:WaitForChild('Assets', 10)
local v = d:FindFirstChild('Modules') or d:WaitForChild('Modules', 10)

local function w()
    if not v then
        return nil
    end

    local x = v:FindFirstChild('Network') or v:WaitForChild('Network', 10)

    if not x then
        local y = v:FindFirstChild('Network', true)

        return (y and y:IsA('ModuleScript')) and y or nil
    end
    if x:IsA('ModuleScript') then
        return x
    end

    local y = x:FindFirstChild('Network') or x:WaitForChild('Network', 10)

    if y and y:IsA('ModuleScript') then
        return y
    end

    for z, A in ipairs(v:GetDescendants())do
        if A.Name == 'Network' and A:IsA('ModuleScript') then
            return A
        end
    end

    return nil
end

local x = w()

function getNetworkLibrary()
    local y = (getgenv and getgenv()) or _G

    if type(y.__CURSEDSAKEN_NETWORK_LIBRARY) == 'table' then
        return y.__CURSEDSAKEN_NETWORK_LIBRARY
    end
    if not x or not x:IsA('ModuleScript') then
        return nil
    end

    local z, A = pcall(require, x)

    if z and type(A) == 'table' then
        y.__CURSEDSAKEN_NETWORK_LIBRARY = A

        return A
    end

    return nil
end

local y = x and (x:FindFirstChild('RemoteEvent') or v:FindFirstChild('RemoteEvent', true))
local z = b.Players
local A = z and z.Killers
local B = z and z.Survivors
local C = b.Map.Ingame
local D = {
    StaffState = false,
    Staff = {},
    StaffLeave = false,
    StaffLeaveDelay = 0,
    Invisibility = false,
    FlyBind = false,
    Noclip = false,
    BaseSpeed = 12,
    JumpPower = 50,
    AutoGhostRiddles = true,
    DisableOutline = 0,
    HFillTransparency = 0.8,
    KillerEsp = false,
    PlayersTagsEsp = false,
    ObjectsTagsEsp = false,
    SurvivorsEsp = false,
    EspKillerColor = Color3.fromRGB(255, 0, 0),
    EspKillerSupportColor = Color3.fromRGB(180, 0, 0),
    EspSurvivorsColor = Color3.fromRGB(0, 255, 0),
    GeneratorEsp = false,
    GeneratorEsp2 = false,
    GeneratorColor = Color3.fromRGB(255, 255, 0),
    FakeGeneratorColor = Color3.fromRGB(255, 165, 0),
    DoneGeneratorColor = Color3.fromRGB(0, 255, 0),
    ForsakenweenColor = Color3.fromRGB(255, 140, 30),
    ForsakenweenEsp = false,
    ForsakenweenTags = false,
    AntiTrickCandyEffects = false,
    AntiInvisiblePlayers = false,
    ItemEsp2 = false,
    BloxyColaEsp = false,
    MedkitEsp = false,
    BloxyColaColor = Color3.fromRGB(85, 0, 255),
    MedkitColor = Color3.fromRGB(85, 0, 255),
    TaphTrapsEsp = false,
    TaphTrapsEspColor = Color3.fromRGB(255, 165, 0),
    VeeronicaGraffitiEsp = false,
    VeeronicaGraffitiEspColor = Color3.fromRGB(255, 192, 203),
    RespawnLocationEsp = false,
    RespawnLocationEspColor = Color3.fromRGB(0, 255, 255),
    BuildermanEsp = false,
    BuildermanEspColor = Color3.fromRGB(0, 255, 255),
    AzureEsp = false,
    AzureEspColor = Color3.fromRGB(128, 0, 128),
    AutoGeneratorsTime = 1.05,
    GeneratorsUI = false,
    RandomGenTime = false,
    NormalFaceCheck = false,
    AimBot = false,
    AimBotMethod = 'Camera Lock',
    AimBotDistance = 20,
    AimBotPrediction = 0.1,
    AimBotSmoothness = 35,
    AimBotPart = 'Head',
    AimBotPingComp = false,
    SingleTargetMode = false,
    CurrentTarget = nil,
    AimTargetType = 'Auto',
    VisualizeRadius = false,
    AutoBlocStuds = 5,
    AutoBlockChance = 100,
    AutoBlockm1c = false,
    WallCheck = false,
    VisWallCheck = false,
    FacingCheck = false,
    VisFacing = false,
    AntiSpin = false,
    VisAntiSpin = false,
    SpeedPredict = false,
    OverrideHitboxSizes = false,
    Delays = {},
    MobileFakeBlockEnabled = false,
    AutoPunch = false,
    AutoPunchStuds = 15,
    AutoPunch_method = 'HumanoidRoot Lock',
    PunchDelay = 0,
    AnimCheck = false,
    GhostPunch = false,
    GhostBlock = false,
    PizzaAimbot = false,
    PizzaTargetLowestHP = false,
    PizzaLockMode = 'HumanoidRoot Lock',
    PizzaSpeed = 80,
    PizzaPrediction = 0,
    PizzaSmoothness = 0.5,
    InfRushHour = false,
    RushHourCD = 3,
    AutoCoinFlip = false,
    Shoot_Aim_helper = false,
    Shoot_Aim_helper_method = 'HumanoidRoot Lock',
    Shoot_Aim_helper_look_loock = 1.6,
    GhostShoot = false,
    AutoTrick = false,
    AutoEatChicken = false,
    Auto_Eat_Chicken_HP = 65,
    Auto_Eat_Chicken_Distance = 30,
    Auto_Slash_Shad = false,
    ShedSlashAimbot = false,
    Auto_Slash_Shad_Dis = 10,
    ANosferatuHook = false,
    ANosferatuHookCoolDown = 0.3,
    SpectateDetector = false,
    ThreatWarning = false,
    AntiDetectSpectate = false,
    SixerInfinitePursuit = false,
    NosferatuInfiniteDive = false,
    TrollC00lGui = false,
    CancellableC00lGui = false,
    NoliRushControl = false,
    AutoRagingPace = false,
    RagingPaceDistance = 30,
    CustomRagingPaceSpeed = false,
    RagingPaceSpeedValue = 2.1,
    AntiFallSlowness = false,
    AntiStun = false,
    Animid = nil,
    SelectedKiller = nil,
    UseKillerAnimations = false,
    UseKillerSounds = false,
    MobileAttackButtonEnabled = false,
    KillerAutoFarm = false,
    SurvivorAutoFarm2 = false,
    Invisibility2 = false,
    KillerDist = 30,
    CollectGinger = true,
    ChargeGenerators = true,
    DrawPaths = false,
    AutoCollectGingerbread = false,
    ResetIfKiller = true,
    AutoCloseEndGameScreen = false,
    NicknameReplacerEnabled = false,
    InfiniteCola = false,
    HitboxExpander = false,
    HitboxTargetMode = 'Distance',
    HitboxExpanderDistance = 10,
}
local E = loadstring(game:HttpGet([[https://raw.githubusercontent.com/zxcursedsocute/UI-Library/refs/heads/main/Mini5]]))()
local F = E.CreateWindow({
    Name = 'Cursedsaken \u{2014} Forsaken',
    Size = 620,
    Version = 'version 1.7',
    Theme = 'Cursed',
})
local G = 'zxcursedsocute'
local H = G .. '/last_config.txt'
local I = 'forsaken.json'

if isfile(H) then
    I = readfile(H)
end

F:SetSavePath(G, I)

local J = {
    KillerAnimations = {},
    SurvivorAnimations = {},
    ChaseSounds = {},
    SurvivorStunSounds = {},
    TriggerSounds = {},
    ChanceSounds = {},
    GuestPunchAnim = {},
    GuestBlockAnim = {},
    AutoBlockTriggerSounds = {},
}

spawn(function()
    local K = game:HttpGet(
[[https://gist.githubusercontent.com/zxcursedsocute/e19bb9a754745c8f494fc416324febd2/raw/gistfile1.json]])
    local L = g:JSONDecode(K)

    for M, N in pairs(L.a or {})do
        J.KillerAnimations[M] = N
    end
    for M, N in pairs(L.b or {})do
        J.SurvivorAnimations[M] = N
    end
    for M, N in pairs(L.c or {})do
        J.ChaseSounds[M] = N
    end

    local M = {
        a = 'Shedletsky',
        b = 'Guest1337',
        c = 'JaneDoe',
        d = 'TwoTime',
        e = 'Chance',
    }

    for N, O in pairs(L.d or {})do
        local P = M[N]

        if P then
            J.SurvivorStunSounds[P] = {}

            for Q, R in pairs(O)do
                if R then
                    local S = tostring(Q):match('%d+')

                    if S then
                        table.insert(J.SurvivorStunSounds[P], S)

                        J.TriggerSounds[S] = true

                        if N == 'e' then
                            J.ChanceSounds[S] = true
                        end
                    end
                end
            end
        end
    end
    for N, O in pairs(L.e or {})do
        J.GuestPunchAnim[N] = O
    end
    for N, O in pairs(L.f or {})do
        J.GuestBlockAnim[N] = O
    end
    for N, O in pairs(L.g or {})do
        J.AutoBlockTriggerSounds[N] = O
    end
end)

local function K(L, M, N, O)
    task.spawn(function()
        local P, Q = pcall(game.HttpGet, game, L)

        if P and Q then
            local R = loadstring(Q)

            if R then
                if O then
                    local S, T = pcall(R)

                    R = (S and typeof(T) == 'function') and T or nil
                end
                if R then
                    return task.spawn(R, table.unpack(M or {}))
                end
            end
        end
        if N then
            N()
        end
    end)
end
local function L()
    local M = r.Character

    return M and M:FindFirstChild('HumanoidRootPart')
end
local function M()
    local N = r.Character

    return N and N:FindFirstChildOfClass('Humanoid')
end
local function N(O, P, Q, R)
    if R:find('HumanoidRoot') and O then
        local S = Vector3.new(P.X - O.Position.X, 0, P.Z - O.Position.Z)

        if S.Magnitude > 0.01 then
            O.CFrame = O.CFrame:Lerp(CFrame.lookAt(O.Position, O.Position + S.Unit), Q)
        end
    end
    if R:find('Camera') then
        local S = workspace.CurrentCamera

        if S then
            S.CFrame = S.CFrame:Lerp(CFrame.lookAt(S.CFrame.Position, P), Q)
        end
    end
end
local function O(P)
    if not y then
        return
    end

    y:FireServer('UseActorAbility', {
        buffer.fromstring(string.pack('<Bi4', 3, #P) .. P),
    })
end

local P = {}

local function Q(R)
    if P[R.name] then
        return nil
    end
    if R.mobileOnly and not k.TouchEnabled then
        return nil
    end

    local S
    local T = o.make('TextButton', {
        Size = R.size or UDim2.new(0, 100, 0, 40),
        Position = R.position or UDim2.new(0.5, 0, 0.6, 0),
        BackgroundColor3 = R.backgroundColor3 or Color3.fromRGB(35, 170, 85),
        BorderColor3 = R.borderColor3 or Color3.fromRGB(255, 255, 255),
        BorderSizePixel = R.borderSizePixel or 2,
        Text = R.text or 'BUTTON',
        TextColor3 = R.textColor3 or Color3.fromRGB(255, 255, 255),
        TextSize = R.textSize or 17,
        Font = R.font or Enum.Font.GothamBold,
        Active = true,
        Draggable = R.draggable ~= false,
    })

    T.BorderSizePixel = 0

    o.make('UICorner', {
        CornerRadius = R.cornerRadius or UDim.new(1, 0),
    }, T)
    o.make('UIStroke', {
        Thickness = R.strokeThickness or 1,
        Color = R.borderColor3 or Color3.fromRGB(0, 0, 0),
        Transparency = R.strokeTransparency or 0.55,
    }, T)

    local U = o.make('ScreenGui', {
        Name = R.name .. 'Gui',
        Children = {T},
    }, e)

    if R.showClose ~= false then
        S = o.make('TextButton', {
            Size = R.closeSize or UDim2.new(0, 20, 0, 20),
            Position = R.closePosition or UDim2.new(1, -26, 0.5, -10),
            BackgroundColor3 = R.closeBackgroundColor3 or Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = R.closeBackgroundTransparency or (R.closeBackgroundColor3 and 0 or 1),
            Text = R.closeText or '\u{d7}',
            TextColor3 = R.closeTextColor3 or Color3.fromRGB(255, 255, 255),
            TextTransparency = R.closeTextTransparency or 0.15,
            TextSize = R.closeTextSize or 20,
            Font = R.closeFont or Enum.Font.GothamBold,
            BorderSizePixel = 0,
        }, T)

        o.make('UICorner', {
            CornerRadius = UDim.new(1, 0),
        }, S)
    end

    local function V()
        U:Destroy()

        P[R.name] = nil

        if R.onClose then
            R.onClose()
        end
    end

    T.MouseButton1Click:Connect(function()
        if R.onClick then
            R.onClick(T)
        end
    end)

    if S then
        S.MouseButton1Click:Connect(V)
    end

    P[R.name] = {
        gui = U,
        button = T,
        closeButton = S,
        remove = V,
        updateText = function(W)
            if T then
                T.Text = W
            end
        end,
    }

    return P[R.name]
end
local function R(S)
    local T = P[S]

    if T and T.remove then
        T.remove()
    end
end
local function S(T)
    return P[T]
end
local function T()
    local U = r.Character
    local V = U and U.Parent

    if not V then
        return 'Spectating'
    end

    local W = V.Name

    if W == 'Survivors' or W == 'Killers' then
        return W
    end

    return 'Spectating'
end

local U = {}

local function V(W)
    if U[W] then
        U[W]:Disconnect()

        U[W] = nil
    end
end
local function W(X, Y, Z)
    V(X)

    local _ = (X == 'Shoot')
    local aa = _ and 120 or 50
    local ab = _ and 0.25 or 0.7
    local ac = _ and (1 / 72) or 0.35

    U[X] = f.RenderStepped:Connect(function()
        local ad = L()
        local ae = workspace.CurrentCamera

        if not ad or not ae then
            return
        end

        local af = nil
        local ag = aa
        local ah = Vector3.zero

        if Z and Z.Parent then
            local ai = Z:FindFirstChild('HumanoidRootPart')
            local aj = Z:FindFirstChildOfClass('Humanoid')

            if ai and aj and aj.Health > 0 then
                local ak = (ai.Position - ad.Position).Magnitude

                if ak <= aa then
                    af, ag = ai, ak
                    ah = ai.AssemblyLinearVelocity
                end
            end
        end
        if not af then
            for ai, aj in ipairs(o.Roster.killers())do
                local ak = aj:FindFirstChild('HumanoidRootPart')

                if ak then
                    local al = (ak.Position - ad.Position).Magnitude

                    if al < ag then
                        ag = al
                        af = ak

                        local am = aj:FindFirstChild('Humanoid')

                        ah = am and (am.MoveDirection * am.WalkSpeed) or ak.AssemblyLinearVelocity
                    end
                end
            end
        end
        if not af then
            return
        end

        local ai = af.Position

        if _ then
            ai += ah * (ag * ac)
        else
            ai += ah * ac
        end

        local aj = ai - ad.Position
        local ak = Vector3.new(aj.X, 0, aj.Z)

        if ak.Magnitude > 0.001 then
            N(ad, ai, ab, Y)
        end
    end)
end

local aa = {
    Track = nil,
    AnimObj = nil,
}

local function ab()
    local ac = r.Character

    if not ac then
        return
    end

    local ad = {
        ac:FindFirstChild('Torso'),
        ac:FindFirstChild('UpperTorso'),
        ac:FindFirstChild('LowerTorso'),
        ac:FindFirstChild('HumanoidRootPart'),
        ac:FindFirstChild('Head'),
    }

    if not D.Invisibility then
        for ae, af in ipairs(ad)do
            if af then
                af.CanCollide = true
            end
        end

        if aa.Track then
            aa.Track:Stop()

            aa.Track = nil
        end
    else
        for ae, af in ipairs(ad)do
            if af then
                af.CanCollide = false
            end
        end

        local ae = ac:FindFirstChildOfClass('Humanoid')
        local af = ae and ae:FindFirstChildOfClass('Animator')

        if af then
            if not aa.AnimObj then
                aa.AnimObj = Instance.new('Animation')
                aa.AnimObj.AnimationId = 'rbxassetid://75804462760596'
            end
            if aa.Track then
                aa.Track:Stop()
            end

            aa.Track = af:LoadAnimation(aa.AnimObj)

            aa.Track:Play()
            aa.Track:AdjustSpeed(0)
        end
    end
end
local function ac(ad)
    local ae = ad.OriginPos
    local af = ad.SearchType or 'World_3D'
    local ag = ad.TargetFolder
    local ah = ad.MaxDistance or math.huge
    local ai = ad.FOVRadius or math.huge
    local aj = ad.WallCheck or false
    local ak = ad.IgnoreList or {}

    if not ag or not ae then
        return nil, nil
    end

    local al = nil
    local am = nil
    local X = math.huge
    local Y = workspace.CurrentCamera
    local Z

    if ag == A then
        Z = o.Roster.killers()
    elseif ag == B then
        Z = o.Roster.survivors()
    else
        Z = ag:GetChildren()
    end

    for _, an in ipairs(Z)do
        local ao = an:FindFirstChild('HumanoidRootPart')
        local ap = an:FindFirstChild('Humanoid')

        if ao and ap and ap.Health > 0 then
            local aq = false

            for ar, as in ipairs(ak)do
                if an == as then
                    aq = true

                    break
                end
            end

            if aq then
                continue
            end

            local ar = (ao.Position - Y.CFrame.Position).Magnitude

            if af == 'World_3D' then
                ar = (ao.Position - ae).Magnitude
            end
            if ar <= ah then
                local as = true

                if aj then
                    local at = o.rayParams(ak)
                    local au = Y.CFrame.Position
                    local av = ao.Position - au
                    local aw = workspace:Raycast(au, av, at)

                    if aw and not aw.Instance:IsDescendantOf(an) then
                        as = false
                    end
                end
                if as then
                    if af == 'World_3D' then
                        if ar < X then
                            X = ar
                            al = an
                            am = ao
                        end
                    elseif af == 'Screen_2D' then
                        local at, au = Y:WorldToViewportPoint(ao.Position)

                        if au then
                            local av = (Vector2.new(at.X, at.Y) - ae).Magnitude

                            if av <= ai and av < X then
                                X = av
                                al = an
                                am = ao
                            end
                        end
                    end
                end
            end
        end
    end

    return al, am
end
local function ad(ae)
    local af = L()
    local ag = ae.Screen2D and Vector2.new(t.ViewportSize.X / 2, t.ViewportSize.Y / 2) or (af and af.Position)

    if not ag then
        return nil, nil
    end

    return ac({
        OriginPos = ag,
        SearchType = ae.Screen2D and 'Screen_2D' or 'World_3D',
        TargetFolder = ae.Folder,
        MaxDistance = ae.MaxDist or math.huge,
        FOVRadius = ae.FOV or math.huge,
        WallCheck = ae.WallCheck or false,
        IgnoreList = ae.IgnoreSelf and {
            r.Character,
        } or {},
    })
end

local ae = F:AddCategory('Home')
local af = ae:AddTab('Info', 'Text')

do
    K([[https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/info2.txt]], {af, F}, function()
        af:AddParagraph('Error', 'Failed to load info section')
    end)
end

local ag = F:AddCategory('Main')
local ah = ag:AddTab('Stamina', 'Run')
local ai

do
    local function aj()
        local ak = o.Systems or d:FindFirstChild('Systems')
        local al = ak and ak:FindFirstChild('Character')
        local am = al and al:FindFirstChild('Game')

        return am and o.tryRequire(am:FindFirstChild('Sprinting'))
    end

    ai = aj()

    if not ai then
        task.spawn(function()
            for ak = 1, 20 do
                task.wait(0.5)

                ai = aj()

                if ai then
                    return
                end
            end
        end)
    end
end
do
    local aj = {
        Survivor = {
            MaxStamina = {
                Enabled = false,
                Value = 100,
            },
            MinStamina = {
                Enabled = false,
                Value = 0,
            },
            StaminaGain = {
                Enabled = false,
                Value = 20,
            },
            StaminaLoss = {
                Enabled = false,
                Value = 10,
            },
            SprintSpeed = {
                Enabled = false,
                Value = 26,
            },
            BaseSpeed = {
                Enabled = false,
                Value = 12,
            },
        },
        Killer = {
            MaxStamina = {
                Enabled = false,
                Value = 110,
            },
            MinStamina = {
                Enabled = false,
                Value = 0,
            },
            StaminaGain = {
                Enabled = false,
                Value = 21,
            },
            StaminaLoss = {
                Enabled = false,
                Value = 9.5,
            },
            SprintSpeed = {
                Enabled = false,
                Value = 28,
            },
            BaseSpeed = {
                Enabled = false,
                Value = 9,
            },
        },
        Staff = {InfStamina = false},
        OriginalBaseSpeed = 12,
        Management = {
            Enabled = false,
            ThresholdPercent = 20,
            RecoverPercent = 95,
            IsRecovering = false,
        },
    }
    local ak = nil
    local al = false
    local am = {}
    local an = nil
    local ao = nil
    local ap = nil
    local aq = nil
    local ar = {}
    local as = false
    local at = false

    local function au()
        if not ai then
            return
        end

        am = {
            MaxStamina = ai.MaxStamina,
            MinStamina = ai.MinStamina,
            StaminaGain = ai.StaminaGain,
            StaminaLoss = ai.StaminaLoss,
            SprintSpeed = ai.SprintSpeed,
            StaminaLossDisabled = ai.StaminaLossDisabled,
        }

        if ai.DefaultConfig then
            am.DefaultConfig = {
                MaxStamina = ai.DefaultConfig.MaxStamina,
                MinStamina = ai.DefaultConfig.MinStamina,
                StaminaGain = ai.DefaultConfig.StaminaGain,
                StaminaLoss = ai.DefaultConfig.StaminaLoss,
                SprintSpeed = ai.DefaultConfig.SprintSpeed,
                StaminaLossDisabled = ai.DefaultConfig.StaminaLossDisabled,
            }
        end
    end
    local function av(aw)
        if not ai then
            return
        end
        if am[aw] ~= nil then
            ai[aw] = am[aw]
        end
        if ai.DefaultConfig and am.DefaultConfig and am.DefaultConfig[aw] ~= nil then
            ai.DefaultConfig[aw] = am.DefaultConfig[aw]
        end
    end
    local function aw(X, Y)
        if not ai then
            return
        end
        if ai.DefaultConfig then
            ai.DefaultConfig[X] = Y
        end

        ai[X] = Y
    end
    local function X()
        if ai then
            ai.IsSprinting = false

            if ai.__sprintedEvent then
                ai.__sprintedEvent:Fire(false)
            end
        end
    end
    local function Y()
        if not r.Character or not ai then
            return
        end
        if an ~= r.Character then
            an = r.Character

            au()
        end

        local Z = r.Character
        local _ = Z.Parent and Z.Parent.Name or ''
        local ax = nil

        if _ == 'Survivors' then
            ax = aj.Survivor
        elseif _ == 'Killers' then
            ax = aj.Killer
        else
            for ay, az in pairs({
                'MaxStamina',
                'MinStamina',
                'StaminaGain',
                'StaminaLoss',
                'SprintSpeed',
                'StaminaLossDisabled',
            })do
                av(az)
            end

            return
        end
        if ax.MaxStamina.Enabled then
            aw('MaxStamina', tonumber(ax.MaxStamina.Value))
        else
            av('MaxStamina')
        end
        if ax.MinStamina.Enabled then
            aw('MinStamina', tonumber(ax.MinStamina.Value))
        else
            av('MinStamina')
        end
        if ax.StaminaGain.Enabled then
            aw('StaminaGain', tonumber(ax.StaminaGain.Value))
        else
            av('StaminaGain')
        end
        if ax.StaminaLoss.Enabled then
            aw('StaminaLoss', tonumber(ax.StaminaLoss.Value))
        else
            av('StaminaLoss')
        end
        if ax.SprintSpeed.Enabled then
            aw('SprintSpeed', tonumber(ax.SprintSpeed.Value))
        else
            av('SprintSpeed')
        end

        local ay = Z:FindFirstChildOfClass('Humanoid')

        if ay then
            if aj.BaseSpeedChar ~= Z then
                aj.BaseSpeedChar = Z
                aj.OriginalBaseSpeed = nil
            end

            aj.OriginalBaseSpeed = aj.OriginalBaseSpeed or tonumber(ay:GetAttribute('BaseSpeed'))

            local az = aj.OriginalBaseSpeed

            if az and ax.BaseSpeed.Enabled then
                ay:SetAttribute('BaseSpeed', tonumber(ax.BaseSpeed.Value) or az)

                aj.BaseSpeedApplied = true
            elseif aj.BaseSpeedApplied then
                if az then
                    ay:SetAttribute('BaseSpeed', az)
                end

                aj.BaseSpeedApplied = false
            end
        end
        if aj.Staff.InfStamina then
            aw('StaminaLossDisabled', true)
        else
            av('StaminaLossDisabled')
        end
    end
    local function ax()
        Y()

        local ay = false

        for az, Z in pairs({
            'Survivor',
            'Killer',
        })do
            for _, aA in pairs({
                'MaxStamina',
                'StaminaGain',
                'StaminaLoss',
                'SprintSpeed',
            })do
                if aj[Z][aA].Enabled then
                    ay = true
                end
            end
        end

        if aj.Staff.InfStamina then
            ay = true
        end
        if ay and not ak then
            ak = r.CharacterAdded:Connect(function(az)
                task.wait(1)

                an = az

                au()
                Y()
            end)
        elseif not ay and ak then
            ak:Disconnect()

            ak = nil
        end

        local az = (aj.Management.Enabled or aj.Staff.InfStamina)

        if az and not al then
            al = true

            task.spawn(function()
                while al do
                    task.wait(0.1)

                    if not ai then
                        continue
                    end

                    local aA = ai.Stamina or 100
                    local Z = ai.MaxStamina or 100

                    if aj.Staff.InfStamina then
                        ai.Stamina = Z
                    end
                    if aj.Management.Enabled then
                        local _ = (aA / Z) * 100

                        if _ <= aj.Management.ThresholdPercent then
                            aw('BindsEnabled', false)
                            X()
                        else
                            aw('BindsEnabled', true)
                        end
                    end
                end

                X()
                aw('BindsEnabled', true)
            end)
        elseif not az and al then
            al = false

            X()
            aw('BindsEnabled', true)
        end
    end

    local ay = 100
    local az = 0
    local aA = false
    local Z = Color3.fromRGB(100, 255, 100)
    local _ = Color3.fromRGB(255, 255, 100)
    local aB = Color3.fromRGB(255, 100, 100)
    local aC = -1
    local aD = -1

    local function aE(aF)
        if aF then
            if not aq then
                aq = f.Heartbeat:Connect(function(aG)
                    if not ai then
                        return
                    end

                    local aH = r.Character

                    if not aH then
                        return
                    end

                    local aI = aH.PrimaryPart

                    if not aI then
                        return
                    end

                    local aJ = aI.Velocity.Magnitude > 0.4
                    local aK = aH.Parent
                    local aL = aK and aK.Name == 'Killers'
                    local aM = ai.MaxStamina or 100
                    local aN = 0
                    local aO = ai.StaminaLoss or 10
                    local aP = ai.StaminaGain or 20
                    local aQ = ai.IsSprinting

                    if aj.Staff.InfStamina then
                        local aR = true

                        if aL then
                            local aS = false
                            local aT = aI.Position
                            local aU = c:GetPlayers()

                            for aV = 1, #aU do
                                local aW = aU[aV]

                                if aW ~= r then
                                    local aX = aW.Character

                                    if aX then
                                        local aY = aX.Parent

                                        if aY and aY.Name == 'Survivors' then
                                            local aZ = aX.PrimaryPart

                                            if aZ then
                                                local a_ = (aZ.Position - aT).Magnitude

                                                if a_ <= 100 then
                                                    aS = true

                                                    break
                                                end
                                            end
                                        end
                                    end
                                end
                            end

                            aR = aS
                        end
                        if aA then
                            az = math.max(0, az - aG)

                            if az <= 0 then
                                aA = false
                                ay = math.clamp(ay + (aP * aG), aN, aM)
                            end
                        else
                            if aQ and aJ and aR then
                                ay = math.clamp(ay - (aO * aG), aN, aM)

                                if ay <= aN then
                                    az = 2
                                    aA = true
                                else
                                    az = 0.1
                                end
                            else
                                az = math.max(0, az - aG)

                                if az <= 0 then
                                    ay = math.clamp(ay + (aP * aG), aN, aM)
                                end
                            end
                        end
                    else
                        ay = ai.Stamina or aM
                        aA = false
                    end
                    if ao and ap then
                        local aR = math.floor(ay)

                        if aR ~= aC or aM ~= aD then
                            aC = aR
                            aD = aM
                            ap.Text = string.format('%d/%d', aR, aM)

                            local aS = ay / aM

                            if aS > 0.6 then
                                ap.TextColor3 = Z
                            elseif aS > 0.25 then
                                ap.TextColor3 = _
                            else
                                ap.TextColor3 = aB
                            end
                        end
                    end
                end)
            end
        else
            if aq then
                aq:Disconnect()

                aq = nil
            end
        end
    end
    local function aF(aG, aH, aI)
        local aJ = {}

        for aK, aL in ipairs(aI)do
            local aM, aN, aO, aP = aL[1], aL[2], aL[3], aL[4]

            aJ[#aJ + 1] = ah:AddToggle({
                Name = aN,
                Callback = function(aQ)
                    aG[aM].Enabled = aQ

                    ax()
                end,
            })
            aJ[#aJ + 1] = ah:AddInput({
                Name = aO,
                Default = aP,
                SaveUserText = true,
                Callback = function(aQ)
                    aG[aM].Value = tonumber(aQ) or tonumber(aP)

                    ax()
                end,
            })
        end

        ah:AddList({
            Name = aH,
            Elems = aJ,
        })

        return aJ
    end

    local aG = aF(aj.Survivor, 'Stamina system (Survivor)', {
        {
            'MaxStamina',
            'Enable Stamina Max',
            'Max Stamina Value',
            '100',
        },
        {
            'MinStamina',
            'Enable Min Stamina',
            'Min Stamina Value',
            '0',
        },
        {
            'StaminaGain',
            'Enable Stamina Gain',
            'Stamina Gain Value',
            '20',
        },
        {
            'StaminaLoss',
            'Enable Stamina Loss',
            'Stamina Loss Value',
            '10',
        },
        {
            'SprintSpeed',
            'Enable Sprint Speed',
            'Sprint Speed Value',
            '26',
        },
        {
            'BaseSpeed',
            'Enable Base Speed',
            'Base Speed Value',
            '12',
        },
    })
    local aH = aF(aj.Killer, 'Stamina system (Killer)', {
        {
            'MaxStamina',
            'Enable k-Stamina Max',
            'Max k-Stamina Value',
            '110',
        },
        {
            'MinStamina',
            'Enable k-Min Stamina',
            'Min k-Stamina Value',
            '0',
        },
        {
            'StaminaGain',
            'Enable k-Stamina Gain',
            'Stamina k-Gain Value',
            '20',
        },
        {
            'StaminaLoss',
            'Enable k-Stamina Loss',
            'Stamina k-Loss Value',
            '10',
        },
        {
            'SprintSpeed',
            'Enable k-Sprint Speed',
            'Sprint k-Speed Value',
            '28',
        },
        {
            'BaseSpeed',
            'Enable k-Base Speed',
            'k-Base Speed Value',
            '9',
        },
    })
    local aI = math.clamp(tonumber(D.SurvivorSpeedMultiplier) or 1, 1, 1.25)
    local aJ = math.clamp(tonumber(D.KillerSpeedMultiplier) or 1, 1, 1.25)
    local aK = 'CursedsakenSpeedMultiplier'

    local function aL(aM)
        local aN = aM and aM.Parent and aM.Parent.Name

        if aN == 'Survivors' then
            return aI
        end
        if aN == 'Killers' then
            return aJ
        end

        return 1
    end
    local function aM(aN)
        aN = aN or r.Character

        if not aN then
            return
        end

        local aO = aN:FindFirstChild('SpeedMultipliers')

        if not aO then
            return
        end

        local aP = aO:FindFirstChild(aK)

        if not aP then
            aP = Instance.new('NumberValue')
            aP.Name = aK
            aP.Parent = aO
        end

        aP.Value = aL(aN)
    end

    r.CharacterAdded:Connect(function(aN)
        local aO = aN:WaitForChild('SpeedMultipliers', 5)

        if aO then
            aM(aN)
        end
    end)

    if r.Character then
        task.defer(aM, r.Character)
    end

    local aN = ah:AddSlider({
        Name = 'Survivor Speed Boost (%)',
        Min = 0,
        Max = 25,
        Default = math.floor(((aI - 1) * 100) + 0.5),
        Decimals = 0,
        Callback = function(aN)
            local aO = math.clamp(math.floor((tonumber(aN) or 0) + 0.5), 0, 25)

            aI = 1 + (aO / 100)
            D.SurvivorSpeedMultiplier = aI

            if r.Character and r.Character.Parent and r.Character.Parent.Name == 'Survivors' then
                aM(r.Character)
            end
        end,
    })
    local aO = ah:AddSlider({
        Name = 'Killer Speed Boost (%)',
        Min = 0,
        Max = 25,
        Default = math.floor(((aJ - 1) * 100) + 0.5),
        Decimals = 0,
        Callback = function(aO)
            local aP = math.clamp(math.floor((tonumber(aO) or 0) + 0.5), 0, 25)

            aJ = 1 + (aP / 100)
            D.KillerSpeedMultiplier = aJ

            if r.Character and r.Character.Parent and r.Character.Parent.Name == 'Killers' then
                aM(r.Character)
            end
        end,
    })

    ah:AddList({
        Name = 'Speed Multiplier',
        Elems = {aN, aO},
    })

    local aP = aG[2]
    local aQ = aG[6]
    local aR = aG[8]
    local aS = aG[10]
    local aT = aH[2]
    local aU = aH[6]
    local aV = aH[8]
    local aW = aH[10]
    local aX = ah:AddButton({
        Name = 'Load Recommended stats',
        Callback = function()
            aj.Survivor.MaxStamina.Value = '110'

            aP.SetText('110')

            aj.Survivor.StaminaGain.Value = '25'

            aQ.SetText('25')

            aj.Killer.MaxStamina.Value = '120'

            aT.SetText('120')

            aj.Killer.StaminaGain.Value = '28'

            aU.SetText('28')
            ax()
            F:Notification({
                Name = 'Stamina',
                Description = 'Recommended stats loaded',
                Duration = 3,
            })
        end,
    })
    local aY = ah:AddButton({
        Name = 'Load Blatant Stats',
        Callback = function()
            aj.Survivor.MaxStamina.Value = '150'

            aP.SetText('150')

            aj.Survivor.StaminaGain.Value = '30'

            aQ.SetText('30')

            aj.Survivor.StaminaLoss.Value = '8'

            aR.SetText('8')

            aj.Survivor.SprintSpeed.Value = '27'

            aS.SetText('27')

            aj.Killer.MaxStamina.Value = '150'

            aT.SetText('150')

            aj.Killer.StaminaGain.Value = '30'

            aU.SetText('30')

            aj.Killer.StaminaLoss.Value = '8'

            aV.SetText('8')

            aj.Killer.SprintSpeed.Value = '29'

            aW.SetText('29')
            ax()
            F:Notification({
                Name = 'Stamina',
                Description = 'Blatant stats loaded',
                Duration = 3,
            })
        end,
    })
    local aZ = ah:AddButton({
        Name = 'Reset Settings',
        Callback = function()
            aj.Survivor.MaxStamina.Value = 100
            aj.Survivor.MinStamina.Value = 0
            aj.Survivor.StaminaGain.Value = 20
            aj.Survivor.StaminaLoss.Value = 10
            aj.Survivor.SprintSpeed.Value = 26
            aj.Survivor.BaseSpeed.Value = 12
            aj.Killer.MaxStamina.Value = 110
            aj.Killer.MinStamina.Value = 0
            aj.Killer.StaminaGain.Value = 21
            aj.Killer.StaminaLoss.Value = 9.5
            aj.Killer.SprintSpeed.Value = 28
            aj.Killer.BaseSpeed.Value = 9

            aP.SetText('100')
            aG[4].SetText('0')
            aQ.SetText('20')
            aR.SetText('10')
            aS.SetText('26')
            aT.SetText('110')
            aH[4].SetText('0')
            aU.SetText('21')
            aV.SetText('9.5')
            aW.SetText('28')
            aG[12].SetText('12')
            aH[12].SetText('9')
            ax()
            F:Notification({
                Name = 'Stamina',
                Description = 'Settings Reset',
                Duration = 3,
            })
        end,
    })

    ah:AddList({
        Name = 'Stamina Stats',
        Elems = {aX, aY, aZ},
    })

    local a_ = ah:AddToggle({
        Name = 'Infinite Stamina',
        Callback = function(a_)
            aj.Staff.InfStamina = a_

            ax()
        end,
    })

    local function a0(a1)
        at = a1 == true

        if not ai then
            return
        end
        if type(ai.IsSprintKeyHeld) == 'function' then
            if not o.SprintOriginalHeld then
                o.SprintOriginalHeld = ai.IsSprintKeyHeld
                ai.IsSprintKeyHeld = function(a2)
                    if at then
                        return true
                    end

                    return o.SprintOriginalHeld(a2)
                end
            end

            return
        end
        if type(ai.Toggle) == 'function' then
            pcall(ai.Toggle, ai, at)

            return
        end
        if type(ai.Sprint) == 'function' then
            local a2 = pcall(ai.Sprint, ai, at)

            if a2 then
                return
            end
        end

        ai.IsSprinting = at

        if ai.__sprintedEvent then
            ai.__sprintedEvent:Fire(at)
        end
    end
    local function a1()
        for a2, a3 in ipairs(ar)do
            a3:Disconnect()
        end

        table.clear(ar)
    end
    local function a2(a3)
        as = a3

        a1()

        if not a3 then
            a0(false)

            if o.SprintOriginalHeld and ai then
                ai.IsSprintKeyHeld = o.SprintOriginalHeld
                o.SprintOriginalHeld = nil
            end

            return
        end

        local function a4(a5)
            return a5.KeyCode == Enum.KeyCode.LeftShift or a5.KeyCode == Enum.KeyCode.RightShift or a5.KeyCode == Enum.KeyCode.ButtonL3
        end

        table.insert(ar, k.InputBegan:Connect(function(a5)
            if not a4(a5) then
                return
            end

            local a6 = not at

            task.defer(function()
                if as then
                    a0(a6)
                end
            end)
        end))
        table.insert(ar, k.InputEnded:Connect(function(a5)
            if not a4(a5) then
                return
            end

            local a6 = at

            task.defer(function()
                if as then
                    a0(a6)
                end
            end)
        end))

        local function a5()
            local a6 = ai and ai.MobileButton

            if a6 and a6.Parent then
                return a6
            end

            local a7 = r:FindFirstChild('PlayerGui')

            return a7 and a7:FindFirstChild('SprintingButton', true) or nil
        end

        local a6 = false

        local function a7()
            if a6 then
                return true
            end

            local a8 = a5()

            if not a8 then
                return false
            end

            table.insert(ar, a8.Activated:Connect(function()
                local a9 = not at

                a0(a9)

                if not a9 then
                    return
                end

                task.spawn(function()
                    for ba = 1, 6 do
                        task.wait(0.05)

                        if not as or not at then
                            return
                        end

                        a0(true)
                    end
                end)
            end))

            a6 = true

            return true
        end

        if not a7() then
            task.spawn(function()
                for a8 = 1, 60 do
                    if not as then
                        return
                    end
                    if a7() then
                        return
                    end

                    task.wait(0.5)
                end
            end)
        end

        table.insert(ar, r.CharacterAdded:Connect(function()
            at = false

            task.spawn(function()
                task.wait(0.4)

                if as then
                    a0(false)
                end
            end)
            task.spawn(function()
                task.wait(1)

                if not as then
                    return
                end

                a6 = false

                a7()
            end)
        end))
    end

    local a3 = ah:AddToggle({
        Name = 'Togglable Sprint',
        Callback = a2,
    })
    local a4 = ah:AddToggle({
        Name = 'Show Legit Stamina View',
        Callback = function(a4)
            if a4 then
                if not ao then
                    ao = o.make('ScreenGui', {
                        Name = 'LegitStaminaView',
                        ResetOnSpawn = false,
                    })

                    local a5

                    if type(gethui) == 'function' then
                        pcall(function()
                            a5 = gethui()
                        end)
                    end
                    if not a5 then
                        pcall(function()
                            a5 = e
                        end)
                    end

                    ao.Parent = a5 or r:WaitForChild('PlayerGui')
                    ap = o.make('TextLabel', {
                        Size = UDim2.new(0, 100, 0, 30),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        BackgroundTransparency = 0.5,
                        BackgroundColor3 = Color3.fromRGB(20, 20, 20),
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        TextSize = 18,
                        Font = Enum.Font.GothamBold,
                        Text = '100/100',
                        Children = {
                            o.make('UICorner', {
                                CornerRadius = UDim.new(0, 6),
                            }),
                        },
                    }, ao)
                end

                aE(true)
            else
                if ao then
                    ao:Destroy()

                    ao = nil
                    ap = nil
                end

                aE(false)
            end
        end,
    })
    local a5

    local function a6(a7)
        if a5 then
            a5:Disconnect()

            a5 = nil
        end
        if not a7 then
            return
        end

        a5 = f.Heartbeat:Connect(function()
            local a8 = r.Character

            if not a8 then
                return
            end
            if a8:GetAttribute('StaminaPenaltyActive') then
                a8:SetAttribute('StaminaPenaltyActive', nil)
            end

            ai.timeUntilStaminaRecovers = 0
        end)
    end

    local a7 = ah:AddToggle({
        Name = 'No Stamina Penalty',
        Callback = a6,
    })

    ah:AddList({
        Name = 'Stamina Staff',
        Elems = {
            a_,
            a7,
            a3,
            a4,
        },
    })

    local a8 = ah:AddToggle({
        Name = 'Enable Stamina Management',
        Callback = function(a8)
            aj.Management.Enabled = a8

            if not a8 then
                aw('BindsEnabled', true)
            end

            ax()
        end,
    })
    local a9 = ah:AddInput({
        Name = 'Disable Sprint at %',
        Default = '10',
        SaveUserText = true,
        Callback = function(a9)
            aj.Management.ThresholdPercent = tonumber(a9) or 20

            ax()
        end,
    })

    ah:AddList({
        Name = 'Stamina management',
        Elems = {a8, a9},
    })
end

local aj = ag:AddTab('Visual', 'Visual')

do
    (function()
        local ak = setmetatable({}, {
            __mode = 'k',
        })
        local al = {}

        local function am(an)
            if an:IsA('Model') and an.Name == 'C00lCandy' then
                return 'Candy'
            end
            if an:IsA('BasePart') and an.Name:lower():find('pumpkin') and (an:GetAttribute('Base') ~= nil or an:GetAttribute('LaunchTime') ~= nil or an:GetAttribute('LandTime') ~= nil) then
                return 'Pumpkin'
            end
        end
        local function an(ao)
            local ap = ak[ao]

            if not ap then
                return
            end

            ak[ao] = nil

            if ap.Attribute then
                ap.Attribute:Disconnect()
            end
            if ap.Highlight then
                ap.Highlight:Destroy()
            end
            if ap.Tag then
                ap.Tag:Destroy()
            end
        end
        local function ao(ap)
            local aq = am(ap)

            if not aq then
                an(ap)

                return
            end

            local ar = D.ForsakenweenEsp
            local as = D.ForsakenweenTags

            if aq == 'Candy' and ap:GetAttribute('Collected') == true then
                ar, as = false, false
            end
            if not ar and not as then
                an(ap)

                return
            end

            local at = ak[ap]

            if not at then
                at = {}
                ak[ap] = at

                if aq == 'Candy' then
                    at.Attribute = ap:GetAttributeChangedSignal('Collected'):Connect(function()
                        ao(ap)
                    end)
                end
            end

            local au = D.ForsakenweenColor

            if ar then
                if not at.Highlight then
                    local av = Instance.new('Highlight')

                    av.Name = 'Cursedsaken' .. aq .. 'ESP'
                    av.Adornee = ap
                    av.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    av.FillTransparency = 0.45
                    av.OutlineTransparency = 0
                    av.Parent = ap
                    at.Highlight = av
                end

                at.Highlight.FillColor, at.Highlight.OutlineColor = au, Color3.new(1, 1, 1)
            elseif at.Highlight then
                at.Highlight:Destroy()

                at.Highlight = nil
            end
            if as then
                local av = ap:IsA('BasePart') and ap or ap.PrimaryPart or ap:FindFirstChildWhichIsA('BasePart', true)

                if av and not at.Tag then
                    local aw = Instance.new('BillboardGui')

                    aw.Name = 'Cursedsaken' .. aq .. 'Tag'
                    aw.Adornee = av
                    aw.AlwaysOnTop = true
                    aw.LightInfluence = 0
                    aw.Size = UDim2.fromOffset(130, 28)
                    aw.StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0)
                    aw.Parent = ap

                    local ax = Instance.new('TextLabel')

                    ax.Name = 'Text'
                    ax.Size = UDim2.fromScale(1, 1)
                    ax.BackgroundTransparency = 1
                    ax.Font = Enum.Font.GothamBold
                    ax.TextSize = D.EspTextSize or 14
                    ax.TextStrokeTransparency = 0
                    ax.Text = aq
                    ax.Parent = aw
                    at.Tag = aw
                end
                if at.Tag and at.Tag:FindFirstChild('Text') then
                    at.Tag.Text.TextColor3 = au
                end
            elseif at.Tag then
                at.Tag:Destroy()

                at.Tag = nil
            end
        end
        local function ap()
            for aq in pairs(ak)do
                ao(aq)
            end

            local aq = C and C:FindFirstChild('Map')

            if aq then
                for ar, as in ipairs(aq:GetDescendants())do
                    if am(as) then
                        ao(as)
                    end
                end
            end
        end
        local function aq()
            if #al > 0 then
                return
            end

            al[#al + 1] = C.DescendantAdded:Connect(function(ar)
                if am(ar) then
                    task.defer(ao, ar)
                end
            end)
            al[#al + 1] = C.DescendantRemoving:Connect(an)
        end

        aq()
        aj:AddSection('Forsakenween')
        aj:AddToggle({
            Name = 'Forsakenween ESP',
            Default = D.ForsakenweenEsp,
            Callback = function(ar)
                D.ForsakenweenEsp = ar

                ap()
            end,
        })
        aj:AddToggle({
            Name = 'Forsakenween Tags',
            Default = D.ForsakenweenTags,
            Callback = function(ar)
                D.ForsakenweenTags = ar

                ap()
            end,
        })
        aj:AddColorPicker({
            Name = 'Forsakenween Color',
            Default = D.ForsakenweenColor,
            Callback = function(ar)
                D.ForsakenweenColor = ar

                ap()
            end,
        })
    end)()

    function createHighlight(ak, al, am)
        if not ak or not ak.Parent then
            return
        end
        if am and am.CheckWorkspace then
            local an, ao = pcall(function()
                return ak:IsDescendantOf(workspace)
            end)

            if not an or not ao then
                return
            end
        end

        local an = ak:FindFirstChild('Highlight')

        if an then
            an:Destroy()
        end

        local ao = Instance.new('Highlight')

        ao.Adornee = ak
        ao.FillColor = al
        ao.OutlineColor = al
        ao.FillTransparency = (am and am.FillTransparency) or D.HFillTransparency or 0.8
        ao.OutlineTransparency = (am and am.OutlineTransparency) or D.DisableOutline or 0
        ao.Parent = ak

        return ao
    end

    local ak = 'External_Protected_HL'
    local al = {}

    function createHighlight2(am, an)
        if not am or not am.Parent then
            return
        end
        if am:GetAttribute('Username') == r.Name then
            return
        end
        if al[am] then
            local ao = am:FindFirstChild(ak)

            if ao then
                ao.FillColor = an
                ao.OutlineColor = an

                return
            end
        end

        local function ao()
            for ap, aq in ipairs(am:GetDescendants())do
                if aq:IsA('Highlight') and aq.Name ~= ak then
                    aq:Destroy()

                    break
                end
            end

            local ap = am:FindFirstChild(ak)

            if not ap then
                ap = Instance.new('Highlight')
                ap.Name = ak
                ap.Adornee = am
                ap.Parent = am
            end

            ap.FillColor = an
            ap.OutlineColor = an
            ap.FillTransparency = D.HFillTransparency or 0.5
            ap.OutlineTransparency = D.DisableOutline or 0
            ap.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        end

        ao()

        al[am] = am.ChildAdded:Connect(function(ap)
            if ap:IsA('Highlight') and ap.Name ~= ak then
                task.wait(3)
                task.defer(function()
                    if ap.Parent then
                        ap:Destroy()
                    end

                    ao()
                end)
            end
        end)
    end

    local am = nil
    local an = nil
    local ao = nil

    local function ap(aq, ar)
        local as = aq:FindFirstChildOfClass('Humanoid')
        local at = aq.Name:lower()
        local au = as and not c:GetPlayerFromCharacter(aq) and (at:find('pizzadelivery', 1, true) or at:find('zombie', 1, true) or aq:GetAttribute('Team') == 'Killers')

        if au then
            createHighlight2(aq, D.EspKillerSupportColor)

            return
        end
        if aq:IsA('Folder') and string.sub(aq.Name, -7) == 'Shadows' then
            local function av(aw)
                if aw.Name == 'Shadow' then
                    aw.Transparency = 0

                    createHighlight2(aw, D.EspKillerSupportColor)
                end
            end

            for aw, ax in ipairs(aq:GetChildren())do
                av(ax)
            end

            if ar then
                aq.ChildAdded:Connect(av)
            end

            return
        end
        if string.sub(aq.Name, -12) == 'JohnDoeTrail' then
            local av = aq:FindFirstChild('TrailESPModel') or Instance.new('Model')

            av.Name = 'TrailESPModel'
            av.Parent = aq

            for aw, ax in ipairs(aq:GetChildren())do
                if ax:IsA('BasePart') then
                    ax.Transparency = 0
                    ax.Parent = av
                end
            end

            createHighlight2(av, D.EspKillerColor)
        end
    end

    function killerEsp()
        local aq = A

        if an then
            an:Disconnect()
        end
        if ao then
            ao:Disconnect()
        end
        if D.KillerEsp then
            for ar, as in ipairs(aq:GetChildren())do
                createHighlight2(as, D.EspKillerColor)
            end
            for ar, as in ipairs(C:GetChildren())do
                ap(as, false)
            end

            an = aq.ChildAdded:Connect(function(ar)
                task.wait(0.5)
                createHighlight2(ar, D.EspKillerColor)
            end)
            ao = C.ChildAdded:Connect(function(ar)
                task.wait(0.5)
                ap(ar, true)
            end)
        else
            for ar, as in ipairs(aq:GetChildren())do
                if al[as] then
                    al[as]:Disconnect()

                    al[as] = nil
                end

                local at = as:FindFirstChild(ak) or as:FindFirstChild('Highlight')

                if at then
                    at:Destroy()
                end
            end
            for ar, as in ipairs(C:GetDescendants())do
                if as.Name == ak then
                    as:Destroy()
                end
                if as.Name == 'Shadow' then
                    as.Transparency = 1
                end
            end
            for ar, as in ipairs(C:GetChildren())do
                if string.sub(as.Name, -12) == 'JohnDoeTrail' then
                    local at = as:FindFirstChild('TrailESPModel')

                    if at then
                        for au, av in ipairs(at:GetChildren())do
                            if av:IsA('BasePart') then
                                av.Transparency = 1
                                av.Parent = as
                            end
                        end

                        at:Destroy()
                    end

                    for au, av in ipairs(as:GetChildren())do
                        if av:IsA('BasePart') then
                            av.Transparency = 1
                        end
                    end
                end
            end
        end
    end
    function killerEspColorUpdate()
        if D.KillerEsp then
            local aq = b.Players
            local ar = aq.Killers

            for as, at in pairs(ar:GetDescendants())do
                if at.ClassName == 'Highlight' and at.Name == ak then
                    at.FillColor = D.EspKillerColor
                    at.OutlineColor = D.EspKillerColor
                end
            end
        end
    end
    function killerSupportsEspColorUpdate()
        if D.KillerEsp then
            for aq, ar in pairs(C:GetDescendants())do
                if ar.ClassName == 'Highlight' and ar.Name == ak then
                    ar.FillColor = D.EspKillerSupportColor
                    ar.OutlineColor = D.EspKillerSupportColor
                end
            end
        end
    end
    function survivorsEsp()
        local aq = workspace:WaitForChild('Players')
        local ar = aq:WaitForChild('Survivors')

        if am then
            am:Disconnect()
        end
        if D.SurvivorsEsp then
            for as, at in ipairs(ar:GetChildren())do
                createHighlight2(at, D.EspSurvivorsColor)
            end

            am = ar.ChildAdded:Connect(function(as)
                task.wait(0.5)
                createHighlight2(as, D.EspSurvivorsColor)
            end)
        else
            for as, at in ipairs(ar:GetChildren())do
                if al[at] then
                    al[at]:Disconnect()

                    al[at] = nil
                end

                local au = at:FindFirstChild(ak)

                if au then
                    au:Destroy()
                end
            end
        end
    end
    function survivorsEspColorUpdate()
        if D.SurvivorsEsp then
            local aq = b.Players
            local ar = aq.Survivors

            for as, at in pairs(ar:GetDescendants())do
                if at.ClassName == 'Highlight' and at.Name == ak then
                    at.FillColor = D.EspSurvivorsColor
                    at.OutlineColor = D.EspSurvivorsColor
                end
            end
        end
    end

    aj:AddSection('Jane Doe Quest')

    local aq = false
    local ar = Color3.fromRGB(0, 255, 255)
    local as = {}
    local at = nil
    local au = nil

    local function av(aw)
        local ax = o.textTag()

        ax.Visible = false
        ax.Center = true
        ax.Outline = true
        ax.Font = 2
        ax.Size = D.EspTextSize or 14
        ax.Color = ar
        ax.Text = aw

        return ax
    end
    local function aw()
        for ax, ay in pairs(as)do
            ay:Remove()
        end

        as = {}
    end
    local function ax(ay)
        if ay.Name == 'Model' and ay:IsA('MeshPart') then
            if not as[ay] then
                local az = false

                for aA, aB in ipairs(ay:GetChildren())do
                    if aB:IsA('Sound') and aB.SoundId == 'rbxassetid://9112795583' then
                        az = true

                        break
                    end
                end

                if az then
                    as[ay] = av('\u{1f4c1} FOLDER')
                else
                    as[ay] = av('\u{1f48d} RING')
                end
            end
        end
    end
    local function ay()
        for az, aA in pairs(as)do
            if az and az.Parent then
                local aB, aC = t:WorldToViewportPoint(az.Position)

                if aC then
                    aA.Position = Vector2.new(aB.X, aB.Y)
                    aA.Visible = true
                    aA.Color = ar
                else
                    aA.Visible = false
                end
            else
                aA:Remove()

                as[az] = nil
            end
        end
    end
    local function az(aA)
        aq = aA

        if aq then
            aw()

            for aB, aC in pairs(workspace:GetChildren())do
                ax(aC)
            end

            if not at then
                at = workspace.ChildAdded:Connect(function(aB)
                    task.wait(0.2)
                    ax(aB)
                end)
            end
            if not au then
                au = f.RenderStepped:Connect(ay)
            end
        else
            if at then
                at:Disconnect()

                at = nil
            end
            if au then
                au:Disconnect()

                au = nil
            end

            aw()
        end
    end

    aj:AddToggle({
        Name = 'Folder and ring esp',
        Callback = function(aA)
            az(aA)
        end,
    })
    aj:AddSection('Players')
    aj:AddToggle({
        Name = 'Killer esp',
        Callback = function(aA)
            D.KillerEsp = aA

            killerEsp()
        end,
    })
    aj:AddToggle({
        Name = 'Survivors esp',
        Callback = function(aA)
            D.SurvivorsEsp = aA

            survivorsEsp()
        end,
    })

    local aA = (gethui and gethui) or function()
        return e
    end

    function o.findOrCreateGui(aB, aC)
        local aD = aA()
        local aE = aD:FindFirstChild(aB)

        if aE then
            return aE
        end

        local aF = Instance.new(aC)

        aF.Name = aB
        aF.Parent = aD

        return aF
    end

    local aB = false
    local aC = {}
    local aD = {}
    local aE = nil
    local aF = nil
    local aG = {}
    local aH = nil
    local aI = nil
    local aJ = 0.5
    local aK = 100
    local aL = 0.5
    local aM = 100
    local aN = 'rbxassetid://136252471123500'
    local aO = 'rbxassetid://115946474977409'
    local aP = 'rbxassetid://130480436367274'
    local aQ = {
        MinStamina = 0,
        MaxStamina = 100,
        SprintSpeed = 26,
        StaminaLoss = 10,
        StaminaGain = 20,
        PenaltyTime = 2,
    }
    local aR = {
        ['PC'] = 'rbxassetid://135066638879377',
        ['Mobile'] = 'rbxassetid://89227325753198',
        ['Console'] = 'rbxassetid://118447973769044',
        ['Unknown'] = 'rbxassetid://89227325753198',
    }
    local aS = {
        ['c00lkidd'] = {
            {
                Name = 'Punch',
                Anim = 'Attack',
            },
            {
                Name = 'CorruptNature',
                Anim = 'CorruptNature',
            },
            {
                Name = 'WalkspeedOverride',
                Anim = 'WalkspeedOverrideStart',
            },
            {
                Name = 'PizzaDelivery',
                Anim = 'SummonPizzaDelivery',
            },
        },
        ['Sixer'] = {
            {
                Name = 'Carving Slash',
                Anim = 'Slash.Slash',
            },
            {
                Name = 'DemonicPursuit',
                Anim = 'DemonicPursuitStart',
            },
            {
                Name = 'InfernalCry',
                Anim = 'Cry',
            },
            {
                Name = 'BloodHunt',
                Anim = 'BloodHuntActivate',
            },
        },
        ['Nosferatu'] = {
            {
                Name = 'Slash',
                Anim = 'Slash',
            },
            {
                Name = 'Uppercut',
                Anim = 'Uppercut',
            },
            {
                Name = 'Spire',
                Anim = 'SpireStart',
            },
            {
                Name = 'Bats',
                Anim = 'BatsThrow',
            },
            {
                Name = 'Ascent',
                Anim = 'Ascent',
            },
        },
        ['Slasher'] = {
            {
                Name = 'Slash',
                Anim = 'Slash',
            },
            {
                Name = 'Behead',
                Anim = 'Behead',
            },
            {
                Name = 'GashingWound',
                Anim = 'GashingWoundStart',
            },
            {
                Name = 'RagingPace',
                Anim = 'EnragedStart',
            },
        },
        ['JohnDoe'] = {
            {
                Name = 'Slash',
                Anim = 'Slash',
            },
            {
                Name = 'CorruptEnergy',
                Anim = 'CorruptEnergy',
            },
            {
                Name = 'DigitalFootprint',
                Anim = 'DigitalFootprint',
            },
        },
        ['Noli'] = {
            {
                Name = 'Stab',
                Anim = 'Stab',
                CooldownKey = 'StabCooldown',
            },
            {
                Name = 'VoidRush',
                Anim = 'VoidRush.StartCharge',
                CooldownKey = 'VoidRushC00ldown',
            },
            {
                Name = 'Nova',
                Anim = 'NovaThrow',
                CooldownKey = 'NovaCooldown',
            },
            {
                Name = 'Observant',
                Anim = 'ObservantStart',
                CooldownKey = 'ObservantC00ldown',
            },
        },
        ['Noob'] = {
            {
                Name = 'BloxyCola',
                Anim = 'Drinking1',
                CooldownKey = 'BloxyColaCooldown',
            },
            {
                Name = 'SlateskinPotion',
                Anim = 'Drinking2',
                CooldownKey = 'SlateskinPotionCooldown',
            },
            {
                Name = 'Ghostburger',
                Anim = 'Eating',
                CooldownKey = 'GhostburgerCooldown',
            },
        },
        ['Builderman'] = {
            {
                Name = 'Sentry',
                Anim = 'ConstructStart',
                CooldownKey = 'SentryCooldown',
            },
            {
                Name = 'Dispenser',
                Anim = 'ConstructStart',
                CooldownKey = 'DispenserCooldown',
            },
        },
        ['007n7'] = {
            {
                Name = 'Clone',
                CustomTrigger = 'Invisibility',
                CooldownKey = 'CloneCooldown',
            },
            {
                Name = 'c00lgui',
                Anim = 'c00lguiStart',
                CooldownKey = 'c00lguiCooldown',
            },
        },
        ['TwoTime'] = {
            {
                Name = 'Dagger',
                Anim = {
                    'Stab',
                    'LungeStart',
                },
                CooldownKey = 'DaggerCooldown',
            },
            {
                Name = 'Crouch',
                CustomTrigger = 'Crouching',
            },
            {
                Name = 'Ritual',
                Anim = 'Ritual',
            },
        },
        ['JaneDoe'] = {
            {
                Name = 'Crystal',
                Anim = 'CrystalThrow',
            },
            {
                Name = 'Axe',
                Anim = 'Axe',
            },
        },
        ['Taph'] = {
            {
                Name = 'Tripwire',
                Anim = 'TripwirePlaceStart',
                CooldownKey = 'TripwireCooldown',
            },
            {
                Name = 'SubspaceTripmine',
                Anim = 'ThrowSubspace',
                CooldownKey = 'SubspaceTripmineCooldown',
            },
        },
        ['Dusekkar'] = {
            {
                Name = 'SpawnProtection',
                Anim = 'StaffStartup',
                CooldownKey = 'SpawnProtectionCooldown',
            },
            {
                Name = 'PlasmaBeam',
                Anim = 'StaffShot',
                CooldownKey = 'PlasmaBeamCooldown',
            },
        },
        ['Veeronica'] = {
            {
                Name = 'Sk8',
                Anim = 'Sk8Start',
                CooldownKey = 'Sk8CD',
            },
            {
                Name = 'Broadcast',
                Anim = 'BroadcastSwitch',
                AlwaysShow = true,
                CycleIcons = true,
            },
        },
        ['Chance'] = {
            {
                Name = 'CoinFlip',
                Anim = {
                    'FlipCoinHeads',
                    'FlipCoinTails',
                },
                CooldownKey = 'CoinFlipCooldown',
            },
            {
                Name = 'Shoot',
                Anim = 'AimGun',
                CooldownKey = 'ShootCooldown',
            },
            {
                Name = 'HatFix',
                Anim = 'HatFix',
                CooldownKey = 'HatFixCooldown',
            },
        },
        ['Azure'] = {
            {
                Name = 'Slash',
                Anim = 'Slash',
            },
            {
                Name = 'Unravel',
                Anim = 'Unravel',
            },
            {
                Name = 'Sow',
                Anim = 'Sow',
            },
            {
                Name = 'Blossom',
                Anim = 'Blossom',
            },
            {
                Name = 'Pummeling',
                Anim = 'GolemSlash',
            },
            {
                Name = 'Blooming',
                Anim = 'GolemShockwave',
            },
            {
                Name = 'Burrowing',
                Anim = 'Burrowing',
            },
            {
                Name = 'Unearthing',
                Anim = 'Unearthing',
            },
        },
    }
    local aT = {
        'rbxassetid://99218231350350',
        'rbxassetid://115049033276951',
        'rbxassetid://70948225384237',
    }
    local aU = {
        ['BloxyCola'] = 10,
        ['SlateskinPotion'] = 6,
        ['Ghostburger'] = 10,
    }

    local function aV(aW)
        if not u then
            return nil
        end

        local aX = u

        for aY, aZ in ipairs(aW)do
            if aX:FindFirstChild(aZ) then
                aX = aX[aZ]
            else
                return nil
            end
        end

        if aX:IsA('ModuleScript') then
            local aY, aZ = pcall(require, aX)

            if aY and type(aZ) == 'table' then
                return aZ
            end
        end

        return nil
    end
    local function aW(aX, aY, aZ)
        if not aX then
            return {}
        end
        if type(aY) == 'string' then
            aY = {aY}
        end

        local a_ = {}

        local function a0(a1)
            if type(a1) == 'string' or type(a1) == 'number' then
                return string.match(tostring(a1), '%d+')
            end

            return nil
        end

        if aZ and aX[aZ] then
            local a1 = a0(aX[aZ])

            if a1 then
                table.insert(a_, a1)
            end
        end
        if aY then
            for a1, a2 in ipairs(aY)do
                if aX[a2] then
                    local a3 = a0(aX[a2])

                    if a3 then
                        table.insert(a_, a3)
                    end
                end

                local a3 = string.split(a2, '.')
                local a4 = aX

                for a5, a6 in ipairs(a3)do
                    if type(a4) == 'table' then
                        a4 = a4[a6]
                    else
                        a4 = nil

                        break
                    end
                end

                local a5 = a0(a4)

                if a5 then
                    table.insert(a_, a5)
                end
                if #a3 > 1 then
                    local a6 = a3[#a3]

                    if aX[a6] then
                        local a7 = a0(aX[a6])

                        if a7 then
                            table.insert(a_, a7)
                        end
                    end
                end
            end
        end
        if #a_ == 0 then
            local function a1(a2)
                for a3, a4 in pairs(a2)do
                    if type(a4) == 'table' then
                        a1(a4)
                    else
                        local a5 = a0(a4)

                        if a5 then
                            local a6 = tostring(a3):lower()
                            local a7 = false

                            if aZ and a6:find(aZ:lower(), 1, true) then
                                a7 = true
                            end
                            if aY then
                                for a8, a9 in ipairs(aY)do
                                    if a6:find(a9:lower(), 1, true) or a9:lower():find(a6, 1, true) then
                                        a7 = true

                                        break
                                    end
                                end
                            end
                            if a7 then
                                table.insert(a_, a5)
                            end
                        end
                    end
                end
            end

            pcall(a1, aX)
        end

        return a_
    end
    local function aX(aY)
        local aZ = aY:GetAttribute('CharacterName') or aY.Name
        local a_ = aY:GetAttribute('SkinName') or ''
        local a0 = aY.Parent and aY.Parent.Name == 'Killers' and 'Killers' or 'Survivors'
        local a1 = aV({
            a0,
            aZ,
            'Config',
        })
        local a2 = aV({
            a0,
            aZ,
            'Behavior',
        })
        local a3 = a_ ~= '' and aV({
            'Skins',
            a0,
            aZ,
            a_,
            'Config',
        }) or nil
        local a4 = {}

        if a2 and a2.Abilities then
            local a5 = aS[aZ]

            if a5 then
                for a6, a7 in ipairs(a5)do
                    local a8 = a7.Name
                    local a9 = a2.Abilities[a8]

                    if a9 then
                        local ba = a9.Icon or ''

                        if a8 == 'Broadcast' and aZ == 'Veeronica' then
                            ba = aT[1]
                        end

                        local X = nil
                        local Y = {}

                        if typeof(a9.Cooldown) == 'number' then
                            X = a9.Cooldown
                        elseif a7.CooldownKey and a1 then
                            X = a1[a7.CooldownKey]
                        elseif a1 then
                            X = a1[a8 .. 'Cooldown']
                        end
                        if a7.Anim then
                            local Z = a7.Anim

                            if a3 and a3.Animations then
                                Y = aW(a3.Animations, Z, a8)
                            end
                            if (#Y == 0) and a1 and a1.Animations then
                                Y = aW(a1.Animations, Z, a8)
                            end
                        end

                        local Z = nil

                        if aZ == 'Slasher' and a8 == 'RagingPace' then
                            Z = 'IsEnraged'
                        elseif aZ == 'Veeronica' and a8 == 'Sk8' then
                            Z = 'IsSkating'
                        elseif aZ == 'Noob' and aU[a8] then
                            Z = a8 .. 'Active'
                        elseif aZ == 'TwoTime' and a8 == 'Crouch' then
                            Z = 'IsCrouching'
                        end
                        if (#Y > 0) or a7.CustomTrigger then
                            a4[a8] = {
                                AnimIds = Y,
                                Cooldown = X or 0,
                                Icon = ba,
                                AlwaysShow = a7.AlwaysShow or false,
                                CycleIcons = a7.CycleIcons or false,
                                CustomTrigger = a7.CustomTrigger,
                                LayoutOrder = a6,
                                ActiveCondition = Z,
                            }
                        end
                    end
                end
            else
                local a6 = 0

                for a7, a8 in pairs(a2.Abilities)do
                    a6 = a6 + 1

                    local a9 = a8.LayoutOrder or a6
                    local ba = a8.Icon or ''
                    local X = (typeof(a8.Cooldown) == 'number' and a8.Cooldown) or (a1 and a1[a7 .. 'Cooldown']) or 0
                    local Y = {}

                    if a3 and a3.Animations then
                        Y = aW(a3.Animations, nil, a7)
                    end
                    if (#Y == 0) and a1 and a1.Animations then
                        Y = aW(a1.Animations, nil, a7)
                    end
                    if #Y > 0 then
                        a4[a7] = {
                            AnimIds = Y,
                            Cooldown = X,
                            Icon = ba,
                            AlwaysShow = false,
                            CycleIcons = false,
                            LayoutOrder = a9,
                            ActiveCondition = nil,
                        }
                    end
                end
            end
        end
        if next(a4) == nil and a1 and a1.Animations then
            local a5 = 0

            for a6, a7 in pairs(a1.Animations)do
                local a8 = a1[a6 .. 'Cooldown']

                if a8 then
                    local a9 = {}

                    if a3 and a3.Animations then
                        a9 = aW(a3.Animations, nil, a6)
                    end
                    if #a9 == 0 then
                        a9 = aW(a1.Animations, nil, a6)
                    end
                    if #a9 > 0 then
                        a5 = a5 + 1
                        a4[a6] = {
                            AnimIds = a9,
                            Cooldown = a8,
                            Icon = '',
                            AlwaysShow = false,
                            CycleIcons = false,
                            LayoutOrder = a5,
                            ActiveCondition = nil,
                        }
                    end
                end
            end
        end

        return a4
    end
    local function aY(aZ, a_)
        if aZ:GetAttribute('FootstepOverride') == 'GolemFootsteps' then
            return true
        end
        if a_ and a_.AbilityState and a_.AbilityState.Animator then
            for a0, a1 in ipairs(a_.AbilityState.Animator:GetPlayingAnimationTracks())do
                if a1.Animation and a1.Animation.AnimationId then
                    local a2 = tostring(a1.Animation.AnimationId):lower()

                    if a2:find('golem') then
                        return true
                    end
                end
            end
        end

        return false
    end
    local function aZ(a_, a0)
        if aY(a_, a0) then
            return {
                MaxStamina = 50,
                StaminaGain = 20,
                StaminaLoss = 10,
                MinStamina = 0,
                PenaltyTime = 2,
            }
        end

        local a1 = a_.Parent and a_.Parent.Name == 'Survivors' and 'Survivors' or 'Killers'
        local a2 = a_.Name

        if a1 == 'Survivors' then
            return aQ
        else
            local a3 = aV({
                'Killers',
                a2,
                'Config',
            })

            if a3 then
                return {
                    MaxStamina = a3.MaxStamina or 100,
                    StaminaGain = a3.StaminaGain or 20,
                    StaminaLoss = a3.StaminaLoss or 10,
                    MinStamina = 0,
                    PenaltyTime = 2,
                }
            else
                return aQ
            end
        end
    end
    local function a_(a0, a1, a2)
        local a3 = a0.Parent and a0.Parent.Name == 'Survivors' and 'Survivors' or 'Killers'
        local a4 = a0.Name
        local a5 = a0:GetAttribute('SkinName') or ''
        local a6 = a2 and 'GolemRun' or (a1 and 'InjuredRun' or 'Run')

        if a5 ~= '' then
            local a7 = aV({
                'Skins',
                a3,
                a4,
                a5,
                'Config',
            })

            if a7 and a7.Animations and a7.Animations[a6] then
                return a7.Animations[a6]
            end
        end

        local a7 = aV({
            a3,
            a4,
            'Config',
        })

        if a7 and a7.Animations and a7.Animations[a6] then
            return a7.Animations[a6]
        end
        if a2 then
            return aP
        end
        if a1 then
            local a8 = aV({
                a3,
                a4,
                'Config',
            })

            if a8 and a8.Animations and a8.Animations['Run'] then
                return a8.Animations['Run']
            end
        end

        return a1 and aO or aN
    end
    local function a0(a1, a2)
        if not a1 then
            return false
        end

        for a3, a4 in ipairs(a1:GetPlayingAnimationTracks())do
            if a4.Animation and a4.Animation.AnimationId then
                local a5 = string.match(tostring(a4.Animation.AnimationId), '%d+')

                if a2 and a5 == a2 and a4.WeightCurrent > 0.45 then
                    return true
                end
            end
        end

        return false
    end
    local function a1(a2)
        if a2 and a2.MaxHealth > 0 then
            return a2.Health / a2.MaxHealth
        end

        return 1
    end
    local function a2(a3)
        for a4, a5 in pairs(aD)do
            if a5.Type == 'Survivor' and a4.Parent then
                local a6 = a4:FindFirstChild('HumanoidRootPart')

                if a6 and (a6.Position - a3).Magnitude <= aM then
                    return true
                end
            end
        end

        return false
    end
    local function a3(a4, a5)
        if not a4.AnimIds then
            return false
        end

        for a6, a7 in ipairs(a4.AnimIds)do
            if a7 == a5 then
                return true
            end
        end

        return false
    end
    local function a4(a5)
        local a6 = os.clock()

        if a5.LastCycleTime and (a6 - a5.LastCycleTime) < 0.5 then
            return
        end

        a5.LastCycleTime = a6
        a5.BroadcastChannelIndex = (a5.BroadcastChannelIndex % 3) + 1

        local a7 = aT[a5.BroadcastChannelIndex]

        if a7 then
            a5.Abilities['Broadcast'].Icon = a7

            local a8 = a5.Frames['Broadcast']

            if a8 then
                local a9 = a8:FindFirstChild('ImageLabel', true)

                if a9 and a9:IsA('ImageLabel') then
                    a9.Image = a7
                end
            end
        end
    end
    local function a5(a6, a7)
        local a8 = a6.Name .. '_' .. a6:GetDebugId()
        local a9 = aI:FindFirstChild(a8)
        local ba, X

        if not a9 then
            a9 = Instance.new('BillboardGui')
            a9.Name = a8
            a9.Size = UDim2.new(0, 250, 0, 60)
            a9.StudsOffsetWorldSpace = Vector3.new(0, 4.5, 0)
            a9.AlwaysOnTop = true
            ba = Instance.new('Frame')
            ba.Name = 'MainContainer'
            ba.Size = UDim2.new(1, 0, 1, 0)
            ba.BackgroundTransparency = 1
            ba.AnchorPoint = Vector2.new(0.5, 0.5)
            ba.Position = UDim2.new(0.5, 0, 0.5, 0)
            ba.Parent = a9
            X = Instance.new('UIScale')
            X.Name = 'DistanceScale'
            X.Parent = ba

            local Y = Instance.new('UIListLayout')

            Y.Parent = ba
            Y.FillDirection = Enum.FillDirection.Horizontal
            Y.HorizontalAlignment = Enum.HorizontalAlignment.Center
            Y.VerticalAlignment = Enum.VerticalAlignment.Center
            Y.SortOrder = Enum.SortOrder.LayoutOrder
            Y.Padding = UDim.new(0, 4)
            a9.Parent = aI
        end
        if a9 then
            a9.Adornee = a7
        end
        if a9 and not ba then
            ba = a9:FindFirstChild('MainContainer')
            X = ba and ba:FindFirstChild('DistanceScale')
        end

        return {
            Gui = a9,
            MainContainer = ba,
            DistanceScale = X,
        }
    end
    local function a6(a7, a8, a9)
        local ba = a7.BillboardCache

        if not ba or not ba.MainContainer then
            return nil
        end

        local X = Instance.new('Frame')

        X.Name = a8
        X.Size = UDim2.new(0, 42, 0, 55)
        X.BackgroundTransparency = 1
        X.BorderSizePixel = 0
        X.LayoutOrder = a9.LayoutOrder
        X.Parent = ba.MainContainer

        local Y = Instance.new('TextLabel')

        Y.Size = UDim2.new(1, 0, 0, 12)
        Y.BackgroundTransparency = 1
        Y.TextColor3 = Color3.fromRGB(255, 170, 0)
        Y.TextScaled = true
        Y.TextStrokeTransparency = 0.1
        Y.Font = Enum.Font.GothamBold
        Y.Text = a8
        Y.Parent = X

        local Z = Instance.new('UITextSizeConstraint')

        Z.MaxTextSize = 10
        Z.MinTextSize = 7
        Z.Parent = Y

        local _ = Instance.new('Frame')

        _.Name = 'IconFrame'
        _.Size = UDim2.new(0, 36, 0, 36)
        _.Position = UDim2.new(0.5, -18, 0, 14)
        _.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        _.BackgroundTransparency = 0.3
        _.BorderSizePixel = 0
        _.Parent = X

        local bb = Instance.new('UICorner')

        bb.CornerRadius = UDim.new(0, 6)
        bb.Parent = _

        local bc = Instance.new('ImageLabel')

        bc.Name = 'ImageLabel'
        bc.Size = UDim2.new(1, -2, 1, -2)
        bc.Position = UDim2.new(0, 1, 0, 1)
        bc.BackgroundTransparency = 1
        bc.Image = a9.Icon or ''
        bc.Parent = _

        local bd = Instance.new('TextLabel')

        bd.Name = 'Timer'
        bd.Size = UDim2.new(1, 0, 0, 15)
        bd.Position = UDim2.new(0, 0, 1, -13)
        bd.BackgroundTransparency = 1
        bd.TextColor3 = Color3.new(1, 1, 1)
        bd.TextSize = 13
        bd.TextStrokeTransparency = 0
        bd.TextStrokeColor3 = Color3.new(0, 0, 0)
        bd.Font = Enum.Font.GothamBlack
        bd.TextXAlignment = Enum.TextXAlignment.Center
        bd.TextYAlignment = Enum.TextYAlignment.Center
        bd.Text = ''
        bd.Parent = X
        a7.Frames[a8] = X
        a7.TimersUI[a8] = bd
        a7.IconLabels[a8] = bc

        return X
    end

    o.ThreatWarningToken = 0

    function o.showThreatWarning(a7, a8, a9)
        if not D.ThreatWarning then
            return
        end

        local ba = r.Character and r.Character:FindFirstChild('HumanoidRootPart')
        local bb = ba and a9 and math.floor((ba.Position - a9.Position).Magnitude + 0.5)

        if bb and bb > 120 then
            return
        end

        o.ThreatWarningToken += 1

        local bc = o.ThreatWarningToken
        local bd = o.findOrCreateGui('CursedsakenThreatWarning', 'ScreenGui')

        bd.ResetOnSpawn = false
        bd.DisplayOrder = 95

        local X = bd:FindFirstChild('Warning') or Instance.new('TextLabel')

        X.Name = 'Warning'
        X.AnchorPoint = Vector2.new(0.5, 0)
        X.Position = UDim2.new(0.5, 0, 0.12, 0)
        X.Size = UDim2.fromOffset(430, 46)
        X.BackgroundColor3 = Color3.fromRGB(35, 8, 10)
        X.BackgroundTransparency = 0.12
        X.BorderSizePixel = 0
        X.Font = Enum.Font.GothamBold
        X.TextSize = 18
        X.TextColor3 = Color3.fromRGB(255, 90, 95)
        X.TextStrokeTransparency = 0
        X.Text = 'DANGER \u{2022} ' .. a7 .. ' \u{2022} ' .. a8 .. (bb and (' \u{2022} ' .. bb .. 'm') or '')
        X.Parent = bd

        if not X:FindFirstChildOfClass('UICorner') then
            Instance.new('UICorner', X).CornerRadius = UDim.new(0, 8)
        end

        bd:SetAttribute('ExpiresAt', os.clock() + 1.5)

        if not o.ThreatCleanupConnection then
            o.ThreatCleanupConnection = f.Heartbeat:Connect(function()
                local Y = aA():FindFirstChild('CursedsakenThreatWarning')

                if not Y then
                    return
                end

                local Z = Y:GetAttribute('ExpiresAt')

                if typeof(Z) == 'number' and os.clock() >= Z then
                    Y:Destroy()
                end
            end)
        end
    end

    local function a7(a8, a9)
        if not a9.Animation or not a9.Animation.AnimationId then
            return
        end

        local ba = string.match(tostring(a9.Animation.AnimationId), '%d+')

        if not ba then
            return
        end

        for bb, bc in pairs(a8.Abilities)do
            if bc.AnimIds and #bc.AnimIds > 0 and a3(bc, ba) then
                local bd = a8.PlayerStateRef

                if bd and bd.Type == 'Killer' then
                    o.showThreatWarning(bd.Name, bb, bd.Root)
                end
                if not a8.Timers[bb] or a8.Timers[bb] <= 0 then
                    a8.Timers[bb] = bc.Cooldown

                    if bc.CycleIcons then
                        a4(a8)
                    end

                    local X = a8.PlayerStateRef

                    if X and X.NoobEffects and bc.ActiveCondition and aU[bb] then
                        X.NoobEffects[bb] = tick() + aU[bb]
                        X[bc.ActiveCondition] = true
                    end
                end
            end
        end

        if a8.EnragedAnimIds and a8.EnragedAnimIds[ba] then
            local bb = a8.PlayerStateRef

            if bb then
                bb.IsEnraged = true
                bb.EnrageStartTime = tick()
            end
        end
        if a8.Sk8StartAnimId and ba == a8.Sk8StartAnimId then
            local bb = a8.PlayerStateRef

            if bb then
                bb.IsSkating = true
            end
        end
    end
    local function a8(a9, ba, bb, bc)
        local bd = aY(a9, nil)
        local X = aZ(a9, nil)
        local Y = bc and bc:WaitForChild('Animator', 5)
        local Z = (a9.Parent and a9.Parent.Name == 'Survivors') and 'Survivor' or 'Killer'
        local _ = a1(bc)
        local be = _ <= 0.5
        local bf = a_(a9, false, false)
        local bg = a_(a9, true, false)
        local bh = a_(a9, false, true)
        local bi = string.match(tostring(bf or ''), '%d+')
        local bj = string.match(tostring(bg or ''), '%d+')
        local bk = string.match(tostring(bh or ''), '%d+')
        local bl = {
            Name = a9.Name,
            Type = Z,
            Root = ba,
            Stats = X,
            CurrentStamina = X.MaxStamina,
            TimeUntilRecovery = 0,
            IsSprinting = false,
            StaminaPenaltyActive = false,
            MovementState = 'IDLE',
            CurrentSpeed = 0,
            DisplaySpeed = 0,
            LastPosition = ba and ba.Position or Vector3.zero,
            LastUpdateTime = tick(),
            LastSpeedUpdateTime = tick(),
            TotalDistance = 0,
            SpeedSampleCount = 0,
            NormalRunAnimationIdStr = bi,
            InjuredRunAnimationIdStr = bj,
            GolemRunAnimationIdStr = bk,
            IsInjured = be,
            LastHealthCheck = _,
            AbilityState = nil,
            Hum = bc,
            IsStaminaFrozen = false,
            IsEnraged = false,
            EnragedAnimIds = nil,
            EnrageStartTime = 0,
            IsSkating = false,
            Sk8SkatingAnimId = nil,
            IsCrouching = false,
            NoobEffects = {},
            BloxyColaActive = false,
            SlateskinPotionActive = false,
            GhostburgerActive = false,
            CrouchAttrListener = nil,
            IsGolem = bd,
            GolemGraceUntil = bd and tick() + 3 or 0,
        }
        local bm = nil

        if ba and Y then
            local bn = aX(a9)

            if bn then
                local bo = a5(a9, ba)

                bm = {
                    Timers = {},
                    Abilities = bn,
                    Animator = Y,
                    Head = bb,
                    BillboardCache = bo,
                    Frames = {},
                    TimersUI = {},
                    IconLabels = {},
                    Connections = {},
                    BroadcastChannelIndex = 1,
                    LastCycleTime = 0,
                    WasInvisible = false,
                    PlayerStateRef = bl,
                    EnragedAnimIds = nil,
                    Sk8StartAnimId = nil,
                    Sk8SkatingAnimId = nil,
                }

                for bp, bq in pairs(bn)do
                    if bq.AlwaysShow then
                        a6(bm, bp, bq)
                    end
                end

                table.insert(bm.Connections, Y.AnimationPlayed:Connect(function(bp)
                    a7(bm, bp)
                end))

                for bp, bq in ipairs(Y:GetPlayingAnimationTracks())do
                    a7(bm, bq)
                end

                if a9.Name == 'Slasher' then
                    local bp = {}
                    local bq = aV({
                        'Killers',
                        'Slasher',
                        'Config',
                    })

                    if bq and bq.Animations then
                        local br = {
                            'EnragedStart',
                            'EnragedIdle',
                            'EnragedWalk',
                            'EnragedRun',
                            'EnragedSlash',
                            'EnragedBehead',
                        }

                        for bs, bt in ipairs(br)do
                            local bu = bq.Animations[bt]

                            if bu then
                                local bv = string.match(tostring(bu), '%d+')

                                if bv then
                                    bp[bv] = true
                                end
                            end
                        end
                    end

                    bm.EnragedAnimIds = bp
                end
                if a9.Name == 'Veeronica' then
                    local bp = aV({
                        'Survivors',
                        'Veeronica',
                        'Config',
                    })

                    if bp and bp.Animations then
                        local bq = bp.Animations['Sk8Skating']
                        local br = bp.Animations['Sk8Start']

                        if bq then
                            bl.Sk8SkatingAnimId = string.match(tostring(bq), '%d+')
                            bm.Sk8SkatingAnimId = bl.Sk8SkatingAnimId
                        end
                        if br then
                            bm.Sk8StartAnimId = string.match(tostring(br), '%d+')
                        end
                    end
                end
                if a9.Name == 'TwoTime' then
                    local function bp()
                        local bq = a9:GetAttribute('Crouching')

                        bl.IsCrouching = bq == true
                    end

                    bp()

                    bl.CrouchAttrListener = a9:GetAttributeChangedSignal('Crouching'):Connect(bp)
                end
            end
        end

        bl.AbilityState = bm
        aD[a9] = bl
    end
    local function a9(ba, bb, bc)
        if not ba or not ba.Parent then
            return
        end

        local bd = ba:FindFirstChild('HumanoidRootPart')

        if not bd then
            return
        end
        if bc <= 0 then
            bc = 1 / 60
        end

        local be = ba:GetAttribute('FootstepOverride')
        local bf = aY(ba, bb)
        local bg = be == 'GolemFootsteps' or bf
        local bh = be ~= nil and be ~= 'GolemFootsteps'
        local bi = tick()

        if bg then
            bb.GolemGraceUntil = bi + 3
        end
        if not bb.IsGolem then
            if bg then
                bb.IsGolem = true
                bb.Stats = aZ(ba, bb)
                bb.CurrentStamina = bb.Stats.MaxStamina
                bb.TimeUntilRecovery = 0
            end
        elseif not bg and (bh or bi >= (bb.GolemGraceUntil or 0)) then
            bb.IsGolem = false
            bb.Stats = aZ(ba, bb)
            bb.CurrentStamina = bb.Stats.MaxStamina
            bb.TimeUntilRecovery = 0
        end

        local bj = bb.IsGolem

        bb.IsStaminaFrozen = false

        if bj and bb.AbilityState and bb.AbilityState.Animator then
            for bk, bl in ipairs(bb.AbilityState.Animator:GetPlayingAnimationTracks())do
                local bm = bl.Animation and bl.Animation.Name or ''

                if bm:match('GolemShockwave') or bm:match('Blooming') then
                    bb.IsStaminaFrozen = true

                    break
                end
            end
        end

        local bk = a1(bb.Hum)

        if math.abs(bb.LastHealthCheck - bk) >= 0.05 then
            bb.IsInjured = bk <= 0.5
            bb.LastHealthCheck = bk
        end

        local bl

        if bj then
            bl = bb.GolemRunAnimationIdStr
        else
            bl = bb.IsInjured and bb.InjuredRunAnimationIdStr or bb.NormalRunAnimationIdStr
        end

        local bm = bd.Position
        local bn = (Vector3.new(bm.X, 0, bm.Z) - Vector3.new(bb.LastPosition.X, 0, bb.LastPosition.Z)).Magnitude
        local bo = bn / bc

        if bo > aK then
            bo = bb.CurrentSpeed
        end

        bb.CurrentSpeed = (bb.CurrentSpeed * (1 - aJ)) + (bo * aJ)
        bb.LastPosition = bm

        local bp = tick()

        bb.TotalDistance = bb.TotalDistance + bn
        bb.SpeedSampleCount = bb.SpeedSampleCount + 1

        if bp - bb.LastSpeedUpdateTime >= aL then
            local bq = bb.TotalDistance / (bp - bb.LastSpeedUpdateTime)

            bb.DisplaySpeed = math.min(bq, aK)
            bb.LastSpeedUpdateTime = bp
            bb.TotalDistance = 0
            bb.SpeedSampleCount = 0
        end

        local bq = bb.CurrentSpeed > 0.4
        local br = false

        if bb.AbilityState and bb.AbilityState.Animator then
            br = a0(bb.AbilityState.Animator, bl)
        end

        local bs = false

        if bb.Sk8SkatingAnimId and bb.AbilityState and bb.AbilityState.Animator then
            bs = a0(bb.AbilityState.Animator, bb.Sk8SkatingAnimId)
        end

        bb.IsSkating = bs

        local bt = bs
        local bu = 1
        local bv = 1

        if bs then
            bu = 0
            bv = 1.35
        end

        local X = bt or (br and bq)

        if bb.Type == 'Killer' and X and not a2(bm) then
            X = false
        end
        if bb.IsEnraged and bb.Name == 'Slasher' then
            local Y = false

            if bb.AbilityState and bb.AbilityState.EnragedAnimIds then
                for Z, _ in ipairs(bb.AbilityState.Animator:GetPlayingAnimationTracks())do
                    if _.Animation and _.Animation.AnimationId then
                        local bw = string.match(tostring(_.Animation.AnimationId), '%d+')

                        if bw and bb.AbilityState.EnragedAnimIds[bw] then
                            Y = true

                            break
                        end
                    end
                end
            end
            if not Y then
                bb.IsEnraged = false
            end
        end

        local bw = bb.Stats.MaxStamina

        if bb.IsEnraged and bb.Name == 'Slasher' then
            local Y = tick() - (bb.EnrageStartTime or tick())
            local Z = math.clamp(Y / 6.5, 0, 1)
            local _ = 70

            bw = bb.Stats.MaxStamina + (_ - bb.Stats.MaxStamina) * Z
        end
        if bb.NoobEffects then
            local Y = tick()

            bb.BloxyColaActive = (bb.NoobEffects['BloxyCola'] and Y < bb.NoobEffects['BloxyCola']) or false
            bb.SlateskinPotionActive = (bb.NoobEffects['SlateskinPotion'] and Y < bb.NoobEffects['SlateskinPotion']) or false
            bb.GhostburgerActive = (bb.NoobEffects['Ghostburger'] and Y < bb.NoobEffects['Ghostburger']) or false
        end
        if X then
            bb.IsSprinting = true
            bb.MovementState = bb.IsInjured and 'INJURED_RUN' or 'RUN'

            if not bb.IsStaminaFrozen then
                bb.TimeUntilRecovery = math.clamp(bb.TimeUntilRecovery + (bc * 0.05), 0.2, 3)
                bb.CurrentStamina = math.clamp(bb.CurrentStamina - (bb.Stats.StaminaLoss * bv * bc), bb.Stats.MinStamina, bw)

                if bb.CurrentStamina <= bb.Stats.MinStamina then
                    bb.IsSprinting = false
                    bb.StaminaPenaltyActive = true
                    bb.TimeUntilRecovery = bb.Stats.PenaltyTime
                end
            end
        else
            if bb.IsSprinting == true then
                bb.TimeUntilRecovery = math.max(bb.TimeUntilRecovery, 0.11)
            end

            bb.IsSprinting = false
            bb.MovementState = (bb.CurrentSpeed > 2) and 'WALK' or 'IDLE'

            if not bb.IsStaminaFrozen then
                bb.TimeUntilRecovery = math.clamp(bb.TimeUntilRecovery - bc, 0, 3)

                if bb.StaminaPenaltyActive then
                    if bb.TimeUntilRecovery <= 0 then
                        bb.StaminaPenaltyActive = false
                    end
                else
                    if bb.TimeUntilRecovery <= 0 then
                        bb.CurrentStamina = math.clamp(bb.CurrentStamina + (bb.Stats.StaminaGain * bu * bc), bb.Stats.MinStamina, bw)
                    end
                end
            end
        end

        bb.CurrentStamina = math.min(bb.CurrentStamina, bw)
    end

    o.ItemIcons = o.ItemIcons or (function()
        local ba = {}

        for bb, bc in ipairs({
            'BloxyCola',
            'Medkit',
        })do
            local bd, be = pcall(function()
                return require(d.Assets.Items[bc].Config)
            end)

            if bd and type(be) == 'table' and type(be.Icon) == 'string' then
                ba[bc] = be.Icon
            end
        end

        return ba
    end)()

    function CreatePlayerTagDrawing(ba, bb, bc, bd)
        if aC[ba] then
            RemovePlayerTagDrawing(ba)
        end
        if ba:GetAttribute('Username') == r.Name then
            return
        end

        local function be(bf, bg)
            local bh = o.textTag()

            bh.Visible = false
            bh.Center = true
            bh.Outline = true
            bh.Font = 2
            bh.Size = bf
            bh.Color = bg
            bh.Text = ''

            return bh
        end

        local bf = D.EspTextSize or 14
        local bg = math.max(8, bf - 1)
        local bh = c:GetPlayerFromCharacter(ba)
        local bi = nil

        if aH then
            bi = Instance.new('Frame')
            bi.Size = UDim2.new(0, 24, 0, 24)
            bi.BackgroundTransparency = 1
            bi.Visible = false
            bi.Parent = aH

            local bj = Instance.new('ImageLabel')

            bj.Size = UDim2.new(1, 0, 1, 0)
            bj.BackgroundTransparency = 1

            local bk = bh and bh:GetAttribute('Device') or 'Unknown'

            bj.Image = aR[bk] or aR['Unknown']
            bj.Parent = bi
        end

        local bj = nil
        local bk, bl = nil, nil

        if aH then
            bj = Instance.new('Frame')
            bj.Size = UDim2.new(0, 64, 0, 26)
            bj.BackgroundTransparency = 1
            bj.Visible = false
            bj.Parent = aH

            local function bm(bn)
                local bo = Instance.new('ImageLabel')

                bo.Size = UDim2.new(0, 26, 0, 26)
                bo.BackgroundTransparency = 1
                bo.Image = bn or ''
                bo.Visible = false
                bo.Parent = bj

                return bo
            end

            bk = bm(o.ItemIcons.BloxyCola)
            bl = bm(o.ItemIcons.Medkit)
        end

        aC[ba] = {
            MainText = be(bf, bb),
            SubText = be(bg, Color3.new(1, 1, 1)),
            DeviceGuiFrame = bi,
            ItemsFrame = bj,
            ColaIcon = bk,
            MedkitIcon = bl,
            HRP = bc,
            Hum = bd,
            RealNamePlr = bh,
            RealName = bh and bh.Name or ba.Name,
            CharName = ba.Name,
            _lastMainText = '',
            _lastSubText = '',
            _lastMainPos = Vector2.zero,
            _lastSubPos = Vector2.zero,
            _lastSubColor = Color3.new(1, 1, 1),
            _wasStunned = false,
            _stunEndsAt = 0,
            _hasCola = false,
            _hasMedkit = false,
        }
    end
    function RemovePlayerTagDrawing(ba)
        if aC[ba] then
            local bb = aC[ba]

            bb.MainText:Remove()
            bb.SubText:Remove()

            if bb.DeviceGuiFrame then
                bb.DeviceGuiFrame:Destroy()
            end
            if bb.ItemsFrame then
                bb.ItemsFrame:Destroy()
            end

            aC[ba] = nil
        end

        local bb = aD[ba]

        if bb then
            if bb.CrouchAttrListener then
                bb.CrouchAttrListener:Disconnect()
            end
            if bb.AbilityState then
                local bc = bb.AbilityState

                if bc.Connections then
                    for bd, be in ipairs(bc.Connections)do
                        be:Disconnect()
                    end
                end
                if bc.BillboardCache and bc.BillboardCache.Gui then
                    bc.BillboardCache.Gui:Destroy()
                end
            end
        end

        aD[ba] = nil
    end

    local ba = function()
        local ba = D.TagsOptions or {}

        if D.PlayersTagsEsp and (ba.Stamina or ba.Velocity or ba.Abilities) then
            if not aE then
                aE = f.Heartbeat:Connect(function(bb)
                    for bc, bd in pairs(aD)do
                        pcall(a9, bc, bd, bb)
                    end
                end)
            end
        else
            if aE then
                aE:Disconnect()

                aE = nil
            end
        end
    end
    local bb = {}

    o.StunDurations = o.StunDurations or {
        Default = 3,
        TwoTime = 2,
    }

    pcall(function()
        o.StunDurations.Shedletsky = tonumber(require(d.Assets.Survivors.Shedletsky.Config).SlashStunTime) or 3
        o.StunDurations.Guest1337 = tonumber(require(d.Assets.Survivors.Guest1337.Config).ParryStunTime) or 2
    end)

    local function bc(bd)
        local be = o.StunDurations.Default
        local bf = bd:GetAttribute('RecentAttacker')
        local bg = bf and c:FindFirstChild(tostring(bf))
        local bh = bg and bg.Character
        local bi = bh and bh.Name

        if bi == 'Shedletsky' then
            be = o.StunDurations.Shedletsky or 3
        elseif bi == 'Guest1337' then
            be = o.StunDurations.Guest1337 or 2
        elseif bi == 'TwoTime' then
            be = o.StunDurations.TwoTime or 2
        end
        if bd.Name == 'Sixer' then
            be *= 0.75
        end

        return be
    end

    local bd = function(bd)
        if type(bd) ~= 'number' then
            bd = 1 / 60
        end

        local be = D.TagsOptions or {}
        local bf = be.Abilities == true

        if not D.PlayersTagsEsp then
            for bg, bh in pairs(aC)do
                if bh.MainText.Visible then
                    bh.MainText.Visible = false
                end
                if bh.SubText.Visible then
                    bh.SubText.Visible = false
                end
                if bh.DeviceGuiFrame and bh.DeviceGuiFrame.Visible then
                    bh.DeviceGuiFrame.Visible = false
                end
                if bh.ItemsFrame and bh.ItemsFrame.Visible then
                    bh.ItemsFrame.Visible = false
                end

                local bi = aD[bg]

                if bi and bi.AbilityState and bi.AbilityState.BillboardCache and bi.AbilityState.BillboardCache.Gui then
                    if bi.AbilityState.BillboardCache.Gui.Enabled then
                        bi.AbilityState.BillboardCache.Gui.Enabled = false
                    end
                end
            end

            return
        end

        local bg = workspace.CurrentCamera
        local bh = nil

        if r.Character then
            local bi = r.Character:FindFirstChild('HumanoidRootPart')

            if bi then
                bh = bi.Position
            end
        end

        for bi, bj in pairs(aC)do
            local bk = bj.HRP
            local bl = bj.Hum
            local bm = aD[bi]

            if not bi or not bi.Parent then
                RemovePlayerTagDrawing(bi)

                continue
            end
            if not bk or not bk.Parent or not bl or not bl.Parent then
                local bn = bi:FindFirstChild('HumanoidRootPart')
                local bo = bi:FindFirstChild('Humanoid')
                local bp = bi:FindFirstChild('Head')

                if bn and bo and bp then
                    local bq = (bi.Parent.Name == 'Killers') and D.EspKillerColor or D.EspSurvivorsColor

                    CreatePlayerTagDrawing(bi, bq, bn, bo)
                    a8(bi, bn, bp, bo)
                else
                    if bj.MainText.Visible then
                        bj.MainText.Visible = false
                    end
                    if bj.SubText.Visible then
                        bj.SubText.Visible = false
                    end
                    if bj.DeviceGuiFrame and bj.DeviceGuiFrame.Visible then
                        bj.DeviceGuiFrame.Visible = false
                    end
                    if bj.ItemsFrame and bj.ItemsFrame.Visible then
                        bj.ItemsFrame.Visible = false
                    end
                    if bm and bm.AbilityState and bm.AbilityState.BillboardCache and bm.AbilityState.BillboardCache.Gui then
                        bm.AbilityState.BillboardCache.Gui.Enabled = false
                    end
                end

                continue
            end
            if not bj.RealNamePlr then
                local bn = c:GetPlayerFromCharacter(bi)

                if bn then
                    bj.RealNamePlr = bn
                    bj.RealName = bn.Name

                    if bj.DeviceGuiFrame then
                        local bo = bj.DeviceGuiFrame:FindFirstChild('ImageLabel')

                        if bo then
                            local bp = bn:GetAttribute('Device') or 'Unknown'

                            bo.Image = aR[bp] or aR['Unknown']
                        end
                    end
                end
            end

            local bn = bk.Position

            if bm and bm.AbilityState then
                local bo = bm.AbilityState
                local bp = bo.BillboardCache.Gui

                if not bo.Animator or not bo.Animator.Parent then
                    local bq = bl:FindFirstChild('Animator')

                    if bq then
                        bo.Animator = bq

                        if bo.Connections then
                            for br, bs in ipairs(bo.Connections)do
                                bs:Disconnect()
                            end
                        end

                        bo.Connections = {}

                        table.insert(bo.Connections, bq.AnimationPlayed:Connect(function(br)
                            a7(bo, br)
                        end))
                    end
                end
                if bp then
                    bp.Enabled = bf
                end
                if bh and bf then
                    local bq = (bh - bn).Magnitude
                    local br = (bq > 400) and 1 or math.clamp(1 - (bq - 20) / 80, 0.5, 1)

                    if bo.BillboardCache and bo.BillboardCache.DistanceScale then
                        bo.BillboardCache.DistanceScale.Scale = br
                    end
                end
                if bf and bl.Health > 0 then
                    local bq = bo.Head and (bo.Head.Transparency >= 0.5) or false

                    if bq and not bo.WasInvisible then
                        for br, bs in pairs(bo.Abilities)do
                            if bs.CustomTrigger == 'Invisibility' and (not bo.Timers[br] or bo.Timers[br] <= 0) then
                                bo.Timers[br] = bs.Cooldown
                            end
                        end
                    end

                    bo.WasInvisible = bq

                    for br, bs in pairs(bo.Timers)do
                        if bs > 0 then
                            bo.Timers[br] = bs - bd

                            local bt = bo.TimersUI[br]

                            if not bo.Frames[br] then
                                a6(bo, br, bo.Abilities[br])
                            end
                            if bt then
                                bt.Text = string.format('%.1f', bo.Timers[br])
                            end
                        else
                            local bt = bo.Abilities[br]

                            if not bt or not bt.AlwaysShow then
                                bo.Timers[br] = nil

                                if bo.Frames[br] then
                                    bo.Frames[br]:Destroy()

                                    bo.Frames[br] = nil
                                    bo.TimersUI[br] = nil
                                    bo.IconLabels[br] = nil
                                end
                            else
                                bo.Timers[br] = nil

                                if bo.TimersUI[br] then
                                    bo.TimersUI[br].Text = ''
                                end
                            end
                        end
                    end
                    for br, bs in pairs(bo.Abilities)do
                        if bs.AlwaysShow and not bo.Frames[br] then
                            a6(bo, br, bs)
                        end
                    end
                    for br, bs in pairs(bo.Abilities)do
                        local bt = bo.IconLabels[br]

                        if bt and bs.ActiveCondition then
                            local bu = bm[bs.ActiveCondition]

                            bt.ImageColor3 = bu and Color3.fromRGB(255, 255, 0) or Color3.new(1, 1, 1)
                        end
                    end
                end
            end

            local bo = bn + Vector3.new(0, 3, 0)
            local bp, bq = bg:WorldToViewportPoint(bo)

            if bq then
                local br = bn - Vector3.new(0, 3.5, 0)
                local bs, bt = bg:WorldToViewportPoint(br)
                local bu = ''

                if be.Name then
                    bu = bj.RealName
                end
                if be.Role and bj.CharName ~= bj.RealName then
                    bu = bu ~= '' and (bu .. ' | ' .. bj.CharName) or bj.CharName
                end
                if bu ~= '' then
                    if bj._lastMainText ~= bu then
                        bj.MainText.Text = bu
                        bj._lastMainText = bu
                    end

                    local bv = Vector2.new(bp.X, bp.Y)

                    if (bj._lastMainPos - bv).Magnitude > 0.5 then
                        bj.MainText.Position = bv
                        bj._lastMainPos = bv
                    end
                    if not bj.MainText.Visible then
                        bj.MainText.Visible = true
                        bj.MainText.Color = (bi.Parent.Name == 'Killers') and D.EspKillerColor or D.EspSurvivorsColor
                    end
                else
                    if bj.MainText.Visible then
                        bj.MainText.Visible = false
                    end
                end
                if bj.DeviceGuiFrame then
                    if be.Device then
                        bj.DeviceGuiFrame.Position = UDim2.new(0, bp.X - 12, 0, bp.Y - 85)

                        if not bj.DeviceGuiFrame.Visible then
                            bj.DeviceGuiFrame.Visible = true
                        end
                    else
                        if bj.DeviceGuiFrame.Visible then
                            bj.DeviceGuiFrame.Visible = false
                        end
                    end
                end
                if bt then
                    table.clear(bb)

                    local bv = ''
                    local bw = false
                    local X = bi:GetAttribute('Stunned')
                    local Y = be.Stunned == true and (X == true or (type(X) == 'number' and X > 0))

                    if Y then
                        if not bj._wasStunned then
                            bj._stunEndsAt = os.clock() + (type(X) == 'number' and X or bc(bi))
                        end

                        bj._wasStunned = true

                        local Z = math.max(0, bj._stunEndsAt - os.clock())

                        table.insert(bb, string.format('[STUNNED %.1fs]', Z))
                    else
                        bj._wasStunned = false
                        bj._stunEndsAt = 0
                    end
                    if be.Distance and bh then
                        table.insert(bb, string.format('%.1f m', (bh - bn).Magnitude))
                    end
                    if be.Health then
                        table.insert(bb, 'HP: ' .. math.floor(bl.Health) .. '/' .. math.floor(bl.MaxHealth))
                    end
                    if bj.ItemsFrame then
                        if be.Items then
                            if not bj._itemsAt or os.clock() >= bj._itemsAt then
                                bj._itemsAt = os.clock() + 0.5

                                local Z = bj.RealNamePlr or c:GetPlayerFromCharacter(bi)
                                local _ = Z and Z:FindFirstChild('Backpack')
                                local bx, by = false, false

                                local function bz(bA)
                                    if not bA then
                                        return
                                    end

                                    for bB, bC in ipairs(bA:GetChildren())do
                                        if bC:IsA('Tool') then
                                            if bC.Name == 'BloxyCola' then
                                                bx = true
                                            elseif bC.Name == 'Medkit' then
                                                by = true
                                            end
                                        end
                                    end
                                end

                                bz(_)
                                bz(bi)

                                bj._hasCola = bx
                                bj._hasMedkit = by
                            end
                            if bj._hasCola or bj._hasMedkit then
                                bj.ItemsFrame.Position = UDim2.new(0, bp.X + 14, 0, bp.Y - 92)

                                local bx = 0

                                if bj.ColaIcon then
                                    bj.ColaIcon.Visible = bj._hasCola

                                    if bj._hasCola then
                                        bj.ColaIcon.Position = UDim2.new(0, bx, 0, 0)

                                        bx += 28
                                    end
                                end
                                if bj.MedkitIcon then
                                    bj.MedkitIcon.Visible = bj._hasMedkit

                                    if bj._hasMedkit then
                                        bj.MedkitIcon.Position = UDim2.new(0, bx, 0, 0)
                                    end
                                end
                                if not bj.ItemsFrame.Visible then
                                    bj.ItemsFrame.Visible = true
                                end
                            else
                                if bj.ItemsFrame.Visible then
                                    bj.ItemsFrame.Visible = false
                                end
                                if bj.ColaIcon and bj.ColaIcon.Visible then
                                    bj.ColaIcon.Visible = false
                                end
                                if bj.MedkitIcon and bj.MedkitIcon.Visible then
                                    bj.MedkitIcon.Visible = false
                                end
                            end
                        else
                            if bj.ItemsFrame.Visible then
                                bj.ItemsFrame.Visible = false
                            end
                            if bj.ColaIcon and bj.ColaIcon.Visible then
                                bj.ColaIcon.Visible = false
                            end
                            if bj.MedkitIcon and bj.MedkitIcon.Visible then
                                bj.MedkitIcon.Visible = false
                            end
                        end
                    end
                    if bm then
                        if be.Stamina then
                            local bx = bm.IsStaminaFrozen and ' [FROZEN]' or ''
                            local by = 'STM: ' .. math.floor(bm.CurrentStamina) .. '/' .. math.floor(bm.Stats.MaxStamina) .. bx

                            table.insert(bb, by)

                            bw = (bm.CurrentStamina < 20 or bm.StaminaPenaltyActive)
                        end
                        if be.Velocity then
                            bv = '[' .. (bm.StaminaPenaltyActive and 'TIRED' or bm.MovementState) .. '] ' .. math.floor(bm.DisplaySpeed) .. ' m/s'
                        end
                    end

                    local bx = table.concat(bb, ' | ')

                    if bv ~= '' then
                        bx = bx ~= '' and (bx .. '\n' .. bv) or bv
                    end
                    if bx ~= '' then
                        if bj._lastSubText ~= bx then
                            bj.SubText.Text = bx
                            bj._lastSubText = bx
                        end

                        local by = Vector2.new(bs.X, bs.Y)

                        if (bj._lastSubPos - by).Magnitude > 0.5 then
                            bj.SubText.Position = by
                            bj._lastSubPos = by
                        end

                        local bz = (Y or (bw and not be.Velocity)) and Color3.fromRGB(255, 50, 50) or Color3.new(1, 1, 1)

                        if bj._lastSubColor ~= bz then
                            bj.SubText.Color = bz
                            bj._lastSubColor = bz
                        end
                        if not bj.SubText.Visible then
                            bj.SubText.Visible = true
                        end
                    else
                        if bj.SubText.Visible then
                            bj.SubText.Visible = false
                        end
                    end
                else
                    if bj.SubText.Visible then
                        bj.SubText.Visible = false
                    end
                end
            else
                if bj.MainText.Visible then
                    bj.MainText.Visible = false
                end
                if bj.SubText.Visible then
                    bj.SubText.Visible = false
                end
                if bj.DeviceGuiFrame and bj.DeviceGuiFrame.Visible then
                    bj.DeviceGuiFrame.Visible = false
                end
            end
        end
    end

    function StopESPSystem()
        aB = false

        if aF then
            aF:Disconnect()

            aF = nil
        end

        ba()

        for be, bf in ipairs(aG)do
            bf:Disconnect()
        end

        aG = {}

        for be, bf in pairs(aC)do
            RemovePlayerTagDrawing(be)
        end

        aD = {}

        if aH then
            aH:Destroy()

            aH = nil
        end
        if aI then
            aI:Destroy()

            aI = nil
        end
    end
    function StartESPSystem()
        if aB then
            return
        end

        aB = true

        if not aH then
            aH = o.findOrCreateGui('ForsakenDeviceESP', 'ScreenGui')
            aH.Name = 'ForsakenDeviceESP'
            aH.DisplayOrder = 10
        end
        if not aI then
            aI = o.findOrCreateGui('ForsakenAbilityESP', 'Folder')
            aI.Name = 'ForsakenAbilityESP'
        end

        local function be(bf)
            task.spawn(function()
                if bf:IsA('Model') then
                    local bg = bf:WaitForChild('HumanoidRootPart', 10)
                    local bh = bf:WaitForChild('Humanoid', 10)
                    local bi = bf:WaitForChild('Head', 10)

                    if bg and bh and bf.Parent then
                        local bj = (bf.Parent.Name == 'Killers') and D.EspKillerColor or D.EspSurvivorsColor

                        CreatePlayerTagDrawing(bf, bj, bg, bh)
                        a8(bf, bg, bi, bh)
                    end
                end
            end)
        end
        local function bf(bg)
            if not bg then
                return
            end

            for bh, bi in ipairs(bg:GetChildren())do
                be(bi)
            end

            table.insert(aG, bg.ChildAdded:Connect(be))
            table.insert(aG, bg.ChildRemoved:Connect(RemovePlayerTagDrawing))
        end

        local bg = workspace:WaitForChild('Players', 5)

        if bg then
            bf(bg:WaitForChild('Survivors', 5))
            bf(bg:WaitForChild('Killers', 5))
        end
        if aF then
            aF:Disconnect()
        end

        aF = f.RenderStepped:Connect(bd)

        ba()
    end

    aj:AddToggle({
        Name = 'Threat Warning',
        Description = 'Warns about killer abilities',
        Default = D.ThreatWarning,
        Callback = function(be)
            D.ThreatWarning = be

            if be and not aB then
                StartESPSystem()
            end
            if not be then
                o.ThreatWarningToken += 1

                for bf, bg in ipairs({
                    aA(),
                    e,
                })do
                    local bh = bg:FindFirstChild('CursedsakenThreatWarning')

                    if bh then
                        bh:Destroy()
                    end
                end

                if o.ThreatCleanupConnection then
                    o.ThreatCleanupConnection:Disconnect()

                    o.ThreatCleanupConnection = nil
                end
            end
        end,
    })
    aj:AddToggle({
        Name = 'Players Tags',
        Callback = function(be)
            D.PlayersTagsEsp = be

            if be then
                if not aB then
                    StartESPSystem()
                end
            else
                StopESPSystem()
            end

            ba()
        end,
    })
    aj:AddDropdown({
        Name = 'Tags Settings',
        Options = {
            'Name',
            'Role',
            'Health',
            'Distance',
            'Stamina',
            'Velocity',
            'Stunned',
            'Device',
            'Abilities',
            'Items',
        },
        Multi = true,
        Default = {
            ['Name'] = true,
        },
        Callback = function(be)
            D.TagsOptions = be

            ba()
        end,
    })
    aj:AddColorPicker({
        Name = 'Killer color',
        Default = Color3.new(1, 0, 0),
        Callback = function(be)
            D.EspKillerColor = be

            killerEspColorUpdate()
        end,
    })
    aj:AddColorPicker({
        Name = 'Killer supports color',
        Description = 'PizzaDelivery,1x1x1x1Zombie',
        Default = D.EspKillerSupportColor,
        Callback = function(be)
            D.EspKillerSupportColor = be

            killerSupportsEspColorUpdate()
        end,
    })
    aj:AddColorPicker({
        Name = 'survivors color',
        Default = Color3.new(0, 1, 0),
        Callback = function(be)
            D.EspSurvivorsColor = be

            survivorsEspColorUpdate()
        end,
    })

    local be = {}
    local bf, bg
    local bh = {}
    local bi = {}
    local bj = 0
    local bk = 0.15
    local bl = Color3.fromRGB(255, 185, 45)
    local bm = 4
    local bn = 0.8
    local bo = 650
    local bp = Vector3.new(0, 0, -2)
    local bq = {
        ['c00lkidd'] = {},
        ['1x1x1x1'] = {
            MassInfection = {
                Windup = 1.7,
                SpeedKey = 'MassInfectionShockwaveSpeed',
                Speed = 104,
                LifetimeKey = 'MassInfectionShockwaveLifetime',
                Lifetime = 6,
                Animation = '99050723653468',
                TemplateKey = 'ShockwaveTemplate',
            },
            Entanglement = {
                Windup = 0.75,
                SpeedKey = 'EntanglementSpeed',
                Speed = 125,
                LifetimeKey = 'EntanglementLifetime',
                Lifetime = 1,
                Animation = '133272604443790',
                TemplateKey = 'SwordsTemplate',
            },
        },
    }

    local function br(bs, bt)
        bt = bt or {}

        if typeof(bs) == 'Instance' and bs:IsA('Animation') then
            bs = bs.AnimationId
        end
        if type(bs) == 'string' or type(bs) == 'number' then
            local bu = tostring(bs):match('%d+')

            if bu then
                bt[bu] = true
            end
        elseif type(bs) == 'table' then
            br(bs.AnimationId or bs.Id or bs.ID, bt)

            for bu, bv in ipairs(bs)do
                br(bv, bt)
            end
        end

        return bt
    end
    local function bs(bt)
        if typeof(bt) ~= 'Instance' then
            return nil
        end
        if not bt:IsA('BasePart') and not bt:IsA('Model') then
            return nil
        end

        local bu = bt:GetPivot()
        local bv = Vector3.new(math.huge, math.huge, math.huge)
        local bw = Vector3.new(-math.huge, -math.huge, -math.huge)
        local bx = false
        local by = bt:IsA('BasePart') and {bt} or bt:GetDescendants()

        for bz, bA in ipairs(by)do
            if bA:IsA('BasePart') then
                local bB = bu:ToObjectSpace(bA.CFrame)
                local bC = bA.Size * 0.5

                for X = -1, 1, 2 do
                    for Y = -1, 1, 2 do
                        for Z = -1, 1, 2 do
                            local _ = bB:PointToWorldSpace(Vector3.new(bC.X * X, bC.Y * Y, bC.Z * Z))

                            bv = Vector3.new(math.min(bv.X, _.X), math.min(bv.Y, _.Y), math.min(bv.Z, _.Z))
                            bw = Vector3.new(math.max(bw.X, _.X), math.max(bw.Y, _.Y), math.max(bw.Z, _.Z))
                            bx = true
                        end
                    end
                end
            end
        end

        if bx then
            return bw - bv, (bw + bv) * 0.5
        end

        return nil
    end
    local function bt(bu)
        if bu.Part then
            bu.Part:Destroy()
        end

        bu.Part, bu.Box = nil, nil
    end
    local function bu(bv, bw, bx)
        local by = (bx - bw).Magnitude

        if by < 0.01 then
            bt(bv)

            return
        end
        if not bv.Part then
            local bz = Instance.new('Part')

            bz.Name = 'EstimatedWindup'
            bz.Anchored = true
            bz.CanCollide = false
            bz.CanQuery = false
            bz.CanTouch = false
            bz.CastShadow = false
            bz.Transparency = 1
            bz.Parent = bg

            local bA = Instance.new('BoxHandleAdornment')

            bA.Name = 'ApproximateDirection'
            bA.Adornee = bz
            bA.AlwaysOnTop = true
            bA.ZIndex = 10
            bA.Color3 = bv.Color or bl
            bA.Transparency = 0.45
            bA.Parent = bz
            bv.Part, bv.Box = bz, bA
        end

        local bz = Vector3.yAxis
        local bA = (bx - bw) / by

        if math.abs(bA:Dot(bz)) > 0.99 then
            bz = Vector3.xAxis
        end

        bv.Part.Size = Vector3.new(bv.Width, bv.Height, by)
        bv.Part.CFrame = CFrame.lookAt(bw, bx, bz) * CFrame.new(0, 0, -by / 2)
        bv.Box.Size = bv.Part.Size
    end
    local function bv(bw)
        for bx, by in ipairs(bw.Visuals)do
            bt(by)
        end

        table.clear(bw.Visuals)

        bw.Line, bw.Ring, bw.Trail = nil, nil, nil
        bw.LastPosition, bw.LastTrail = nil, nil
        bw.Started, bw.Velocity, bw.Phase = nil, nil, nil
    end
    local function bw(bx, by, bz)
        local bA = {
            Width = bz,
            Height = bz,
            Color = by,
        }

        table.insert(bx.Visuals, bA)

        return bA
    end
    local function bx(by, bz)
        if not by.Ring then
            by.Ring = {}

            for bA = 1, 40 do
                by.Ring[bA] = bw(by, Color3.fromRGB(255, 155, 45), 0.22)
            end
        end

        for bA = 1, 40 do
            local bB = (bA - 1) * math.pi * 2 / 40
            local bC = bA * math.pi * 2 / 40

            bu(by.Ring[bA], bz + Vector3.new(math.cos(bB), 0, math.sin(bB)) * by.Radius, bz + Vector3.new(math.cos(bC), 0, math.sin(bC)) * by.Radius)
        end
    end
    local function by(bz, bA, bB, bC, X, Y)
        if not bB or not bB:IsA('BasePart') or not bC or bC.Health <= 0 or not bA:IsDescendantOf(workspace) then
            bv(bz)

            return
        end

        local Z, _, bD

        for bE, bF in ipairs(X)do
            local bG = bF.Animation and tostring(bF.Animation.AnimationId):match('%d+')

            if bG and bF.IsPlaying and bF.WeightTarget > 0 then
                if bz.StartIds[bG] then
                    Z = bF
                end
                if bz.LoopIds[bG] then
                    _ = bF
                end
                if bz.EndIds[bG] then
                    bD = bF
                end
            end
        end

        if bD or not (Z or _) then
            bv(bz)

            return
        end

        local bE = _ and 'Moving' or 'Windup'

        if bz.Phase and bz.Phase ~= bE then
            bv(bz)
        end

        bz.Phase = bE

        local bF = bB.Position
        local bG = bC.HipHeight + bB.Size.Y * 0.5 - 0.12

        local function bH(bI)
            return bI - Vector3.new(0, bG, 0)
        end

        local bI = bB.CFrame.LookVector * Vector3.new(1, 0, 1)

        if bI.Magnitude < 0.001 then
            bI = Vector3.new(0, 0, -1)
        else
            bI = bI.Unit
        end
        if not bz.Line then
            bz.Line = bw(bz, bl, 0.45)
        end
        if bE == 'Windup' then
            if Z.TimePosition <= bz.Windup + 0.2 then
                local bJ = bi[bz.CacheKey] or math.max(0, bC.WalkSpeed)
                local bK = math.min(bo, bJ * bz.Duration)
                local bL = bF + bI * bK

                bu(bz.Line, bH(bF), bH(bL))
                bx(bz, bH(bL))
            else
                for bJ, bK in ipairs(bz.Visuals)do
                    bt(bK)
                end
            end

            return
        end

        local bJ = os.clock()

        if not bz.Started then
            bz.Started = bJ - math.min(_.TimePosition, bz.Duration)
            bz.LastPosition = bF
            bz.LastTrail = bF
            bz.LastSample = bJ
            bz.Trail = {}
            bz.SpeedSamples = {}
            bz.SpeedSampleTime = bJ
        end

        local bK = bJ - bz.Started

        if bK > bz.Duration + 0.3 then
            for bL, bM in ipairs(bz.Visuals)do
                bt(bM)
            end

            return
        end

        local bL = bB.AssemblyLinearVelocity * Vector3.new(1, 0, 1)

        if Y > 0 and Y <= 0.2 and bz.LastPosition then
            local bM = (bF - bz.LastPosition) * Vector3.new(1, 0, 1) / Y

            if bM.Magnitude > 0.5 then
                bL = bM
            end
        end

        bz.LastPosition = bF

        if bL.Magnitude > 500 then
            for bM, bN in ipairs(bz.Visuals)do
                bt(bN)
            end

            bz.Started = bJ - bz.Duration - 1

            return
        end

        local bM = 1 - math.exp(-12 * math.max(Y, 0))

        bz.Velocity = bz.Velocity and bz.Velocity:Lerp(bL, bM) or bL

        local bN = math.max(0, bz.Duration - bK)
        local bO = bF + bz.Velocity * bN

        bu(bz.Line, bH(bF), bH(bO))
        bx(bz, bH(bO))

        if bK >= 0.2 and bK < bz.Duration - 0.1 and bJ - bz.SpeedSampleTime >= 0.05 then
            bz.SpeedSampleTime = bJ

            local bP = bz.Velocity.Magnitude

            if bP > 1 and bP < 500 then
                table.insert(bz.SpeedSamples, bP)

                if #bz.SpeedSamples >= 5 then
                    local bQ = table.clone(bz.SpeedSamples)

                    table.sort(bQ)

                    bi[bz.CacheKey] = bQ[math.ceil(#bQ * 0.7)]
                end
            end
        end
        if bJ - bz.LastSample >= 0.05 and (bF - bz.LastTrail).Magnitude >= 0.6 then
            if #bz.Trail < 80 then
                local bP = bw(bz, Color3.fromRGB(90, 205, 255), 0.3)

                table.insert(bz.Trail, bP)
                bu(bP, bH(bz.LastTrail), bH(bF))
            end

            bz.LastTrail = bF
            bz.LastSample = bJ
        end
    end
    local function bz(bA)
        for bB, bC in ipairs(bA.Visuals)do
            bt(bC)
        end

        table.clear(bA.Visuals)

        bA.ChargeStart, bA.DashStart = nil, nil
        bA.Accum = 0
    end
    local function bA(bB, bC, bD, bE)
        local bF = bB.Visuals[bC]

        if not bF then
            bF = {Color = bl}
            bB.Visuals[bC] = bF
        end

        bF.Width, bF.Height = bD, bE

        return bF
    end
    local function bB(bC, bD, bE, bF, bG, bH)
        if not bE or not bE:IsA('BasePart') or not bF or bF.Health <= 0 or not bD:IsDescendantOf(workspace) then
            bz(bC)

            return
        end

        local bI, bJ, bK, bL = nil, nil, false, nil

        for bM, bN in ipairs(bG)do
            local bO = bN.Animation and tostring(bN.Animation.AnimationId):match('%d+')

            if bO and bN.IsPlaying and bN.WeightTarget > 0 then
                if bC.Ids[bO] then
                    bI = bN
                end
                if bC.StartIds and bC.StartIds[bO] then
                    bJ = bN
                end
                if bC.LoopIds and bC.LoopIds[bO] then
                    bL = bN
                end
                if bC.StopIds and bC.StopIds[bO] then
                    bK = true
                end
            end
        end

        if bK or not bI or (bC.Kind == 'Sixer' and bD:GetAttribute('PursuitState') == 'Cancelled') then
            bz(bC)

            return
        end
        if bC.Kind == 'Chance' and bI.TimePosition >= 0.9 then
            bz(bC)

            return
        end
        if bC.Kind == 'JohnDoe' and bI.TimePosition >= 3.6 then
            bz(bC)

            return
        end
        if bC.Kind == 'Sixer' and not bC.ChargeStart then
            bC.ChargeStart = os.clock() - (bJ and bJ.TimePosition or bI.TimePosition)
        end

        bC.Accum = bC.Accum + bH

        if bC.Accum < 1 / 30 then
            return
        end

        bC.Accum = 0

        local bM = bD.PrimaryPart or bE
        local bN = bM.CFrame.LookVector
        local bO = bM.Position

        if bC.Kind == 'Chance' then
            bu(bA(bC, 1, bC.Width, bC.Width), bO, bO + bN * bC.Range)
        elseif bC.Kind == 'Sixer' then
            local bP = bN * Vector3.new(1, 0, 1)

            if bP.Magnitude < 0.001 then
                bP = Vector3.new(0, 0, -1)
            end

            bP = bP.Unit

            local bQ = math.clamp(os.clock() - bC.ChargeStart, bC.Hold.Min, bC.Hold.Max)
            local X = (bC.BaseSpeed + (bC.MaxSpeed - bC.BaseSpeed) * (bQ / math.max(0.001, bC.Hold.Max))) * bC.Speed
            local Y = math.clamp(X * bC.Length, 0, bo)
            local Z = bD:FindFirstChild('CollisionHitbox')
            local _ = Z and Z:IsA('BasePart') and Z.Size.Y / 1.6 or bF.HipHeight + bE.Size.Y * 0.5
            local bR = bO - Vector3.new(0, _, 0)
            local bS = bR + bP * Y

            bu(bA(bC, 1, 0.6 * bm, 0.25 * bm), bR, bS)

            local bT = bP:Cross(Vector3.yAxis)

            bu(bA(bC, 2, 0.2, 0.2), bS - bT * 2, bS + bT * 2)
            bu(bA(bC, 3, 0.2, 0.2), bS - bP * 2, bS + bP * 2)
        elseif bC.Kind == 'c00lkidd' then
            local bP = bC.Duration
            local bQ = bN * Vector3.new(1, 0, 1)

            if bL then
                if not bC.DashStart then
                    bC.DashStart = os.clock() - math.min(bL.TimePosition, bC.Duration)
                end

                bP = math.max(0, bC.Duration - (os.clock() - bC.DashStart))

                local bR = bM.AssemblyLinearVelocity * Vector3.new(1, 0, 1)

                if bR.Magnitude > 1 then
                    bQ = bR.Unit
                end
            elseif bC.DashStart or bI.TimePosition > bC.Windup + 0.25 then
                for bR, bS in ipairs(bC.Visuals)do
                    bt(bS)
                end

                return
            end
            if bP <= 0 then
                for bR, bS in ipairs(bC.Visuals)do
                    bt(bS)
                end

                return
            end
            if bQ.Magnitude < 0.001 then
                bQ = Vector3.new(0, 0, -1)
            end

            bQ = bQ.Unit

            local bR = bO + bQ * math.min(bo, bC.Speed * bP)
            local bS = workspace:Raycast(bO, bR - bO, bC.Raycast)

            if bS then
                bR = bS.Position
            end

            bu(bA(bC, 1, 4, 4), bO, bR)
        else
            local bP = bN * Vector3.new(1, 0, 1)

            if bP.Magnitude < 0.001 then
                bP = Vector3.new(0, 0, -1)
            end

            bP = bP.Unit

            for bQ = 1, bC.Count do
                local bR = bO + bP * (bC.Spacing * bQ)
                local bS = workspace:Raycast(bR + Vector3.new(0, 12, 0), Vector3.new(0, -80, 0), bC.Raycast)

                if bS then
                    bR = Vector3.new(bR.X, bS.Position.Y + bC.Size.Y / 2, bR.Z)
                else
                    bR = bR - Vector3.new(0, bF.HipHeight + bE.Size.Y / 2 - bC.Size.Y / 2, 0)
                end

                bu(bA(bC, bQ, bC.Size.X, bC.Size.Y), bR - bP * bC.Size.Z / 2, bR + bP * bC.Size.Z / 2)
            end
        end
    end

    function o.resolvedVisualizerAnimationIds(bC, bD, bE, bF)
        local bG = br(bD and bD.Animations and bD.Animations[bE])

        if not next(bG) then
            bG = br(bC.Animations and bC.Animations[bE])
        end
        if not next(bG) and bF then
            bG[bF] = true
        end

        return bG
    end
    function o.visualRaycastParams(bC)
        local bD = RaycastParams.new()

        bD.FilterType = Enum.RaycastFilterType.Exclude

        local bE = workspace:FindFirstChild('Players')

        bD.FilterDescendantsInstances = bE and {bC, bE} or {bC}
        bD.RespectCanCollide = true

        return bD
    end

    local function bC(bD, bE, bF)
        local bG = (bD == 'JohnDoe' or bD == 'JoshDoe') and 'JohnDoe' or bD

        if bG ~= 'Chance' and bG ~= 'Sixer' and bG ~= 'JohnDoe' and bG ~= 'c00lkidd' then
            return nil
        end

        local function bH(bI, bJ)
            local bK = bF and bF[bI]

            if bK == nil then
                bK = bE[bI]
            end
            if bK == nil then
                return bJ
            end

            return bK
        end

        local bI = {
            Kind = bG,
            Visuals = {},
            Accum = 0,
        }

        if bG == 'Chance' then
            bI.Ids = o.resolvedVisualizerAnimationIds(bE, bF, 'AimGun', '133491532453922')
            bI.StopIds = {}

            for bJ, bK in ipairs({
                'GunFire',
                'GunFail',
                'GunExplode',
            })do
                for bL in pairs(o.resolvedVisualizerAnimationIds(bE, bF, bK))do
                    bI.StopIds[bL] = true
                end
            end

            bI.Width = bH('ShootHitboxSize', 2.5)
            bI.Range = bH('ShootHitboxRange', 90)
        elseif bG == 'Sixer' then
            bI.StartIds = o.resolvedVisualizerAnimationIds(bE, bF, 'DemonicPursuitStart', '133363345661032')
            bI.Ids = table.clone(bI.StartIds)

            for bJ in pairs(o.resolvedVisualizerAnimationIds(bE, bF, 'DemonicPursuitLoop', '128414736976503'))do
                bI.Ids[bJ] = true
            end

            bI.StopIds = o.resolvedVisualizerAnimationIds(bE, bF, 'DemonicPursuitLunge', '139309647473555')
            bI.Hold = bH('PursuitHold', NumberRange.new(0.6, 1.25))
            bI.BaseSpeed = bH('PursuitBaseSpeed', 7)
            bI.MaxSpeed = bH('PursuitMaxSpeed', 17)
            bI.Speed = bH('Speed', 9)
            bI.Length = bH('PursuitLength', 0.8)
        elseif bG == 'c00lkidd' then
            bI.Ids = o.resolvedVisualizerAnimationIds(bE, bF, 'WalkspeedOverrideStart', '98456918873918')
            bI.LoopIds = o.resolvedVisualizerAnimationIds(bE, bF, 'WalkspeedOverrideLoop', '106776364623742')

            for bJ in pairs(bI.LoopIds)do
                bI.Ids[bJ] = true
            end

            bI.StopIds = {}

            for bJ, bK in ipairs({
                'WalkspeedOverrideHit',
                'WalkspeedOverrideMiss',
                'WalkspeedOverrideDuration',
                'WalkspeedOverrideCollide',
            })do
                for bL in pairs(o.resolvedVisualizerAnimationIds(bE, bF, bK))do
                    bI.StopIds[bL] = true
                end
            end

            bI.Speed = bH('WalkspeedOverrideSpeed', 90)
            bI.Duration = bH('WalkspeedOverrideDuration', 1.34)
            bI.Windup = bH('WalkspeedOverrideWindup', 0.5)
            bI.Raycast = o.visualRaycastParams(bg)
        else
            bI.Ids = o.resolvedVisualizerAnimationIds(bE, bF, 'CorruptEnergy', '127172483138092')
            bI.Size = bH('SpikeHitboxSize', Vector3.new(11, 5, 5))
            bI.Spacing = bH('DistanceBetweenSpikes', 4)
            bI.Count = math.clamp(math.floor(bH('SpikeAmount', 31)), 0, 64)
            bI.Raycast = o.visualRaycastParams(bg)
        end

        return bI
    end
    local function bD(bE)
        local bF = bh[bE]

        if not bF then
            return
        end

        for bG, bH in pairs(bF.Abilities)do
            bt(bH)
        end

        if bF.Cat then
            bv(bF.Cat)
        end
        if bF.Extra then
            bz(bF.Extra)
        end

        bh[bE] = nil
    end
    local function bE(bF, bG, bH)
        local bI = bq[bG] or ((bG == 'Nosferatu' or bG == 'Chance' or bG == 'Sixer' or bG == 'JohnDoe' or bG == 'JoshDoe') and {})

        if not bI then
            return
        end

        local bJ = bG == 'Chance' and 'Survivors' or 'Killers'
        local bK = aV({
            bJ,
            bG,
            'Config',
        })

        if not bK then
            return
        end

        local bL = bH ~= '' and aV({
            'Skins',
            bJ,
            bG,
            bH,
            'Config',
        }) or nil

        if bH ~= '' and not bL then
            return
        end

        local bM = {
            Name = bG,
            Skin = bH,
            Abilities = {},
        }

        if bG == 'Nosferatu' then
            local function bN(bO, bP)
                local bQ = bL and bL.Spire and bL.Spire[bO]

                if bQ == nil then
                    bQ = bK.Spire and bK.Spire[bO]
                end

                return type(bQ) == 'number' and math.max(0, bQ) or bP
            end

            bM.Cat = {
                CacheKey = bG .. ':' .. bH,
                StartIds = o.resolvedVisualizerAnimationIds(bK, bL, 'SpireStart', '72186169160926'),
                LoopIds = o.resolvedVisualizerAnimationIds(bK, bL, 'SpireLoop', '103995840833619'),
                EndIds = o.resolvedVisualizerAnimationIds(bK, bL, 'SpireEnd', '88612618621871'),
                Windup = bN('Windup', 0.75),
                Duration = bN('Duration', 1.25),
                Radius = bN('ExplosionRadius', 17.5),
                Visuals = {},
            }
        end

        bM.Extra = bC(bG, bK, bL)

        for bN, bO in pairs(bI)do
            local bP = bL and bL.Animations
            local bQ = bK.Animations
            local bR = bO.AnimKey or bN
            local bS = br(bP and bP[bR])

            if not next(bS) then
                bS = br(bQ and bQ[bR])
            end
            if not next(bS) then
                bS[bO.Animation] = true
            end

            local bT = bL and bL.Instances
            local X = bK.Instances
            local Y = (bT and bT[bO.TemplateKey]) or (X and X[bO.TemplateKey])
            local Z, _ = bs(Y)
            local bU = (bO.SpeedKey and ((bL and bL[bO.SpeedKey]) or bK[bO.SpeedKey])) or bO.Speed
            local bV = (bO.LifetimeKey and ((bL and bL[bO.LifetimeKey]) or bK[bO.LifetimeKey])) or bO.Lifetime
            local bW = (bO.WindupKey and ((bL and bL[bO.WindupKey]) or bK[bO.WindupKey])) or bO.Windup
            local bX = bO.DisplayDistance

            if not bX and type(bU) == 'number' and type(bV) == 'number' then
                bX = bU * bV
            end
            if type(bX) == 'number' then
                bM.Abilities[bN] = {
                    Ids = bS,
                    Width = Z and math.max(0.05, Z.X) or bn,
                    Height = Z and math.max(0.05, Z.Y) or bn,
                    Center = _ or Vector3.zero,
                    Windup = bW,
                    Distance = math.clamp(bX, 0, bo),
                }
            end
        end

        bh[bF] = bM
    end
    local function bF()
        local bG = workspace:FindFirstChild('Players')
        local bH = bG and bG:FindFirstChild('Killers')
        local bI = bG and bG:FindFirstChild('Survivors')

        for bJ, bK in pairs(bh)do
            local bL = bJ:GetAttribute('CharacterName') or bJ.Name
            local bM = bJ:GetAttribute('SkinName') or ''

            if not bJ.Parent or (bJ.Parent ~= bH and bJ.Parent ~= bI) or bL ~= bK.Name or bM ~= bK.Skin then
                bD(bJ)
            end
        end

        local function bJ(bK)
            if not bK then
                return
            end

            for bL, bM in ipairs(bK:GetChildren())do
                if bM:IsA('Model') and not bh[bM] then
                    bE(bM, bM:GetAttribute('CharacterName') or bM.Name, bM:GetAttribute('SkinName') or '')
                end
            end
        end

        bJ(bH)
        bJ(bI)
    end

    function be.SetEnabled(bG)
        if bf then
            bf:Disconnect()

            bf = nil
        end

        for bH in pairs(bh)do
            bD(bH)
        end

        if bg then
            bg:Destroy()

            bg = nil
        end
        if not bG then
            return
        end

        bg = Instance.new('Folder')
        bg.Name = 'ProjectileWindupPreview'
        bg.Parent = workspace
        bj = bk
        bf = f.Heartbeat:Connect(function(bH)
            bj = bj + bH

            if bj >= bk then
                bj = 0

                bF()
            end

            for bI, bJ in pairs(bh)do
                local bK = bI:FindFirstChildOfClass('Humanoid')
                local bL = bI:FindFirstChild('HumanoidRootPart')
                local bM = bK and bK:FindFirstChildOfClass('Animator')
                local bN = bI:IsDescendantOf(workspace) and bK and bK.Health > 0
                local bO = bM and bM:GetPlayingAnimationTracks() or {}

                if bJ.Cat then
                    by(bJ.Cat, bI, bL, bK, bO, bH)
                end
                if bJ.Extra then
                    bB(bJ.Extra, bI, bL, bK, bO, bH)
                end

                local bP = {}

                if bN and bL and bL:IsA('BasePart') and bM then
                    for bQ, bR in ipairs(bO)do
                        local bS = bR.Animation
                        local bT = bS and tostring(bS.AnimationId):match('%d+')

                        if bT and bR.IsPlaying then
                            for bU, bV in pairs(bJ.Abilities)do
                                if bV.Ids[bT] and bR.TimePosition < bV.Windup then
                                    bP[bU] = true
                                end
                            end
                        end
                    end
                end

                for bQ, bR in pairs(bJ.Abilities)do
                    if bP[bQ] then
                        local bS = Vector3.new(bR.Center.X, bR.Center.Y, 0)
                        local bT = bL.CFrame:PointToWorldSpace(bp + bS)

                        bu(bR, bT, bT + bL.CFrame.LookVector * bR.Distance)
                    else
                        bt(bR)
                    end
                end
            end
        end)
    end

    aj:AddSection('Projectiles')

    local bG = nil
    local bH = {}
    local bI = Color3.fromRGB(255, 0, 0)
    local bJ = 3
    local bK = 0.8
    local bL = 3

    local function bM()
        for bN, bO in pairs(bH)do
            if type(bO) == 'table' and bO.Part then
                bO.Part:Destroy()
            end
        end

        table.clear(bH)
    end

    aj:AddToggle({
        Name = 'Projectile ESP',
        Callback = function(bN)
            be.SetEnabled(bN)

            if bN then
                local bO, bP = pcall(function()
                    return require(d.Systems.Player.Game.ProjectileReplication)
                end)
                local bQ, bR = pcall(function()
                    return require(d.Modules.Gameplay.PredictProjectile)
                end)

                if not (bO and bQ and bP and bR) then
                    return
                end
                if bG then
                    bG:Disconnect()
                end
                if type(bM) == 'function' then
                    bM()
                end

                local bS = pairs
                local bT = type
                local bU = math.max
                local bV = Vector3.new
                local bW = Vector3.zero
                local bX = CFrame.new
                local X = CFrame.lookAt

                local function Y(Z)
                    local _ = Z.Model

                    if _ then
                        if _:IsA('Model') then
                            local bY = _:GetExtentsSize()

                            return bU(bY.X, bY.Y)
                        elseif _:IsA('BasePart') then
                            return bU(_.Size.X, _.Size.Y)
                        end
                    end

                    return bK or 1
                end
                local function bY(Z)
                    local _ = Z.InitialCFrame.Position
                    local bZ = Z.InitialVelocity
                    local b_ = Z.Gravity or 0
                    local b0 = Y(Z)
                    local b1 = bR:FindLeadShot(_, bZ, bZ.Magnitude, _, bW, b_)

                    if not b1 or b1 == _ then
                        local b2 = bJ or 1

                        b1 = _ + (bZ * b2) + bV(0, b_ * 0.5 * (b2 * b2), 0)
                    end

                    local b2 = (b1 - _).Magnitude
                    local b3 = Instance.new('Part')

                    b3.Name = 'ESP_Line_' .. tostring(Z.UUID or 'Unknown')
                    b3.Anchored = true
                    b3.CanCollide = false
                    b3.CanQuery = false
                    b3.CanTouch = false
                    b3.CastShadow = false
                    b3.Size = bV(b0, b0, b2)
                    b3.CFrame = X(_, b1) * bX(0, 0, -b2 * 0.5)
                    b3.Material = Enum.Material.Plastic
                    b3.Color = bI or Color3.new(1, 0, 0)
                    b3.Transparency = 0.5
                    b3.Parent = workspace

                    local b4 = Instance.new('BoxHandleAdornment')

                    b4.Size = b3.Size
                    b4.AlwaysOnTop = true
                    b4.ZIndex = 10
                    b4.Color3 = bI or Color3.new(1, 0, 0)
                    b4.Transparency = 0.4
                    b4.Adornee = b3
                    b4.CFrame = bX()
                    b4.Parent = b3

                    return b3, b4, b1, b0
                end

                bG = f.Heartbeat:Connect(function(bZ)
                    local b_ = bP.Projectiles

                    if not b_ then
                        return
                    end

                    for b0, b1 in bS(b_)do
                        if bH[b0] == nil and b1.InitialCFrame and b1.InitialVelocity then
                            local b2, b3, b4, Z = bY(b1)

                            bH[b0] = {
                                Part = b2,
                                Highlight = b3,
                                Age = 0,
                                StartPos = b1.InitialCFrame.Position,
                                Velocity = b1.InitialVelocity,
                                Gravity = b1.Gravity or 0,
                                EndPos = b4,
                                Thickness = Z,
                            }
                        end
                    end
                    for b0, b1 in bS(bH)do
                        if bT(b1) == 'table' then
                            local b2 = b1.Age + bZ

                            b1.Age = b2

                            local b3 = b_[b0]
                            local b4 = b1.Part

                            if not b3 or b3.Running == false then
                                if b4 then
                                    b4:Destroy()
                                end

                                bH[b0] = nil
                            elseif b2 >= (bL or 10) then
                                if b4 then
                                    b4:Destroy()
                                end

                                bH[b0] = 'Expired'
                            else
                                local Z
                                local _ = b3.Model

                                if _ and _.Parent then
                                    Z = _:GetPivot().Position
                                else
                                    Z = b1.StartPos + (b1.Velocity * b2) + bV(0, b1.Gravity * 0.5 * (b2 * b2), 0)
                                end
                                if b4 and b4.Parent then
                                    local b5 = b1.EndPos - Z
                                    local b6 = b5.Magnitude
                                    local b7 = b1.EndPos - b1.StartPos
                                    local b8 = b7.Magnitude > 1e-4 and b7.Unit or Vector3.zero
                                    local b9 = b5.Magnitude > 1e-4 and b5.Unit or Vector3.zero

                                    if b8:Dot(b9) > 0 and b6 > 0.5 then
                                        local ca = bV(b1.Thickness, b1.Thickness, b6)

                                        b4.Size = ca
                                        b4.CFrame = X(Z, b1.EndPos) * bX(0, 0, -b6 * 0.5)

                                        if b1.Highlight then
                                            b1.Highlight.Size = ca
                                        end
                                    else
                                        b4:Destroy()

                                        bH[b0] = 'Expired'
                                    end
                                end
                            end
                        elseif b1 == 'Expired' then
                            if not b_[b0] then
                                bH[b0] = nil
                            end
                        end
                    end
                end)
            else
                if bG then
                    bG:Disconnect()

                    bG = nil
                end
                if type(bM) == 'function' then
                    bM()
                end
            end
        end,
    })

    local bN = nil
    local bO = nil
    local bP = {}
    local bQ = setmetatable({}, {
        __mode = 'k',
    })
    local bR

    pcall(function()
        bR = require(d.Systems.Player.Game.Generators.GeneratorClientBinder)
    end)

    local function bS()
        if type(bR) ~= 'table' then
            return
        end

        local bT

        for bU, bV in pairs(bR)do
            if tostring(bU) == 'BinderKey(Running)' and type(bV) == 'table' then
                bT = bV

                break
            end
        end

        if not bT then
            return
        end

        for bU, bV in pairs(bT)do
            if typeof(bU) == 'Instance' and type(bV) == 'table' then
                local bW = bV.Network
                local bX = bW and bW.Properties

                if bX then
                    bQ[bU] = bX
                end
            end
        end
    end
    local function bT(bU)
        local bV = bU:FindFirstChild('Progress')

        if bV and bV:IsA('ValueBase') then
            return math.clamp(tonumber(bV.Value) or 0, 0, 100)
        end

        local bW = bQ[bU]

        if bW and type(bW.Get) == 'function' then
            local bX, bY, bZ, b_ = pcall(function()
                return bW:Get('Counter'), bW:Get('MaxCounter'), bW:Get('Completed')
            end)

            if bX then
                if b_ then
                    return 100
                end

                bY, bZ = tonumber(bY) or 0, tonumber(bZ) or 0

                if bZ > 0 then
                    return math.clamp(math.round(bY / bZ * 100), 0, 100)
                end
            end
        end

        local bX = bU:GetAttribute('Completed')

        if bX == true then
            return 100
        end

        local bY = tonumber(bU:GetAttribute('Counter')) or 0
        local bZ = tonumber(bU:GetAttribute('MaxCounter')) or 0

        if bZ > 0 then
            return math.clamp(math.round(bY / bZ * 100), 0, 100)
        end

        return 0
    end

    function getGeneratorColor(bU)
        if bU.Name == 'FakeGenerator' then
            return D.FakeGeneratorColor
        elseif bT(bU) >= 100 then
            return D.DoneGeneratorColor
        else
            return D.GeneratorColor
        end
    end
    function GeneratorsEsp()
        if bN then
            bN:Disconnect()

            bN = nil
        end
        if bO then
            bO:Disconnect()

            bO = nil
        end

        o.disconnectAll(bP)

        if not D.GeneratorEsp then
            for bU, bV in pairs(workspace:GetDescendants())do
                if (bV.Name == 'Generator' or bV.Name == 'FakeGenerator') and bV:FindFirstChild('Highlight') then
                    bV.Highlight:Destroy()
                end
            end

            return
        end

        local function bU(bV)
            if bV.Name ~= 'Generator' and bV.Name ~= 'FakeGenerator' then
                return
            end

            createHighlight(bV, getGeneratorColor(bV))

            local bW = bV:FindFirstChild('Progress')

            if bW then
                local bX = bW:GetPropertyChangedSignal('Value'):Connect(function()
                    if D.GeneratorEsp and bV:FindFirstChild('Highlight') then
                        local bX = getGeneratorColor(bV)

                        bV.Highlight.FillColor = bX
                        bV.Highlight.OutlineColor = bX
                    end
                end)

                table.insert(bP, bX)
            end
        end
        local function bV(bW)
            for bX, bY in pairs(bW:GetChildren())do
                bU(bY)
            end

            bN = bW.ChildAdded:Connect(function(bX)
                task.wait(0.5)

                if D.GeneratorEsp and bX:IsDescendantOf(workspace) then
                    bU(bX)
                end
            end)
        end

        local bW = C:FindFirstChild('Map')

        if bW then
            bV(bW)
            task.defer(function()
                if not D.GeneratorEsp then
                    return
                end

                bS()

                if D.GeneratorEsp then
                    UpdateGeneratorColors()
                end
            end)
        end

        bO = C.ChildAdded:Connect(function(bX)
            if bX.Name == 'Map' then
                task.wait(1)

                if D.GeneratorEsp then
                    bS()
                    bV(bX)
                end
            end
        end)

        local bX = 0

        table.insert(bP, f.Heartbeat:Connect(function(bY)
            bX += bY

            if bX < 0.5 then
                return
            end

            bX = 0

            if D.GeneratorEsp then
                bS()
                UpdateGeneratorColors()
            end
        end))
    end
    function UpdateGeneratorColors()
        if not D.GeneratorEsp then
            return
        end

        local bU = C and C:FindFirstChild('Map')

        if not bU then
            return
        end

        for bV, bW in pairs(bU:GetChildren())do
            if (bW.Name == 'Generator' or bW.Name == 'FakeGenerator') and bW:FindFirstChild('Highlight') then
                local bX = getGeneratorColor(bW)

                bW.Highlight.FillColor = bX
                bW.Highlight.OutlineColor = bX
            end
        end
    end

    aj:AddSection('Generators')
    aj:AddToggle({
        Name = 'Generators esp',
        Callback = function(bU)
            D.GeneratorEsp = bU

            GeneratorsEsp()
        end,
    })

    local bU = {}
    local bV = {}
    local bW = nil
    local bX = nil
    local bY = nil
    local bZ = nil
    local b_ = string.format
    local b0 = Vector2.new
    local b1 = Vector3.new

    o.GeneratorPuzzleNames = {
        GearServerMinigame = 'Gears',
        ConnectServerMinigame = 'Dots Connect',
        FlowServerMinigame = 'Flow Game',
        LockServerMinigame = 'Lockpick',
    }

    function CreateGeneratorDrawing(b2)
        if bU[b2] then
            bU[b2]:Remove()

            bU[b2] = nil
        end

        local b3 = o.textTag()

        b3.Visible = false
        b3.Center = true
        b3.Outline = true
        b3.Font = 2
        b3.Size = D.EspTextSize or 14
        b3.Text = b2.Name == 'FakeGenerator' and 'Fake Generator' or 'Generator'
        b3.Color = getGeneratorColor(b2)
        bU[b2] = b3
    end
    function RemoveGeneratorDrawing(b2)
        if bU[b2] then
            bU[b2]:Remove()

            bU[b2] = nil
        end
        if bV[b2] then
            bV[b2] = nil
        end
    end

    local b2 = function()
        local b2 = os.clock()
        local b3 = b2 >= (o.GeneratorEspNextContentUpdate or 0)

        if b3 then
            o.GeneratorEspNextContentUpdate = b2 + 0.1
        end
        if b3 and b2 >= (bQ.__TagNext or 0) then
            bQ.__TagNext = b2 + 0.5

            bS()
        end

        local b4 = workspace.CurrentCamera

        if not b4 then
            return
        end

        for b5, b6 in pairs(bU)do
            if b5 and b5.Parent then
                local b7 = bV[b5]

                if not b7 then
                    local b8 = b5:FindFirstChildOfClass('Part')

                    if b8 then
                        b7 = {
                            MainPart = b8,
                            IsFake = (b5.Name == 'FakeGenerator'),
                            Offset = b1(0, b8.Size.Y / 2 + 1, 0),
                            LastProgress = -1,
                            LastPuzzle = nil,
                            LastAvailability = nil,
                            LastColor = nil,
                            LastScreenPosition = nil,
                        }
                        bV[b5] = b7
                    else
                        if b6.Visible then
                            b6.Visible = false
                        end

                        continue
                    end
                end

                local b8 = b7.MainPart.Position + b7.Offset
                local b9, ca = b4:WorldToViewportPoint(b8)

                if ca then
                    local X = b0(b9.X, b9.Y)

                    if not b7.LastScreenPosition or (b7.LastScreenPosition - X).Magnitude > 0.5 then
                        b7.LastScreenPosition = X
                        b6.Position = X
                    end
                    if b7.IsFake then
                        if b3 and b7.LastProgress ~= -2 then
                            b6.Text = 'Fake Generator'
                            b7.LastProgress = -2
                        end
                    elseif b3 then
                        local Y = bT(b5)
                        local Z = b5:GetAttribute('Puzzle')
                        local _ = b7.PuzzleName

                        if Z ~= b7.LastPuzzle or not _ then
                            _ = o.GeneratorPuzzleNames[Z] or 'Unknown minigame'
                            b7.PuzzleName = _
                        end

                        local cb = b7.MainPart:FindFirstChildOfClass('ProximityPrompt')
                        local cc = Y == 100 and 'Completed' or cb and cb.Enabled and 'Free' or 'Occupied'

                        if Y ~= b7.LastProgress or Z ~= b7.LastPuzzle or cc ~= b7.LastAvailability then
                            b7.LastProgress = Y
                            b7.LastPuzzle = Z
                            b7.LastAvailability = cc
                            b6.Text = (Y == 100) and (_ .. ' \u{2022} Completed') or b_('%d%% \u{2022} %s \u{2022} %s', Y, _, cc)
                        end
                    end

                    local cb = b3 and getGeneratorColor(b5) or b7.LastColor

                    if b3 and b7.LastColor ~= cb then
                        b7.LastColor = cb
                        b6.Color = cb
                    end
                    if not b6.Visible then
                        b6.Visible = true
                    end
                else
                    if b6.Visible then
                        b6.Visible = false
                    end
                end
            else
                RemoveGeneratorDrawing(b5)
            end
        end
    end

    function CleanupGeneratorESP()
        if bW then
            bW:Disconnect()

            bW = nil
        end
        if bX and not D.GeneratorEsp2 then
            bX:Disconnect()

            bX = nil
        end
        if bY then
            bY:Disconnect()

            bY = nil
        end
        if bZ then
            bZ:Disconnect()

            bZ = nil
        end

        for b3, b4 in pairs(bU)do
            b4:Remove()
        end

        table.clear(bU)
        table.clear(bV)
    end
    function SetupGeneratorESP(b3)
        for b4, b5 in pairs(b3:GetChildren())do
            if b5.Name == 'Generator' or b5.Name == 'FakeGenerator' then
                CreateGeneratorDrawing(b5)
            end
        end

        bY = b3.ChildAdded:Connect(function(b4)
            if b4.Name == 'Generator' or b4.Name == 'FakeGenerator' then
                task.wait(0.5)
                CreateGeneratorDrawing(b4)
            end
        end)
        bZ = b3.ChildRemoved:Connect(function(b4)
            if b4.Name == 'Generator' or b4.Name == 'FakeGenerator' then
                RemoveGeneratorDrawing(b4)
            end
        end)
    end
    function CheckAndSetupGeneratorESP()
        local b3 = C:FindFirstChild('Map')

        if b3 then
            SetupGeneratorESP(b3)

            return true
        else
            return false
        end
    end
    function InitializeGeneratorESP()
        CleanupGeneratorESP()

        if not D.GeneratorEsp2 then
            return
        end

        task.defer(function()
            if D.GeneratorEsp2 then
                bS()
            end
        end)

        if CheckAndSetupGeneratorESP() then
            bW = f.RenderStepped:Connect(b2)
        end

        bX = C.ChildAdded:Connect(function(b3)
            if b3.Name == 'Map' then
                if bW then
                    bW:Disconnect()

                    bW = nil
                end

                task.wait(1)
                CleanupGeneratorESP()
                SetupGeneratorESP(b3)

                bW = f.RenderStepped:Connect(b2)
            end
        end)
    end
    function GeneratorsEsp2()
        InitializeGeneratorESP()
    end

    aj:AddToggle({
        Name = 'Generators Tags',
        Callback = function(b3)
            D.GeneratorEsp2 = b3

            GeneratorsEsp2()
        end,
    })
    aj:AddColorPicker({
        Name = 'Generators color',
        Default = D.GeneratorColor,
        Callback = function(b3)
            D.GeneratorColor = b3

            UpdateGeneratorColors()
        end,
    })
    aj:AddColorPicker({
        Name = 'Done Generators color',
        Default = D.DoneGeneratorColor,
        Callback = function(b3)
            D.DoneGeneratorColor = b3

            UpdateGeneratorColors()
        end,
    })
    aj:AddColorPicker({
        Name = 'Fake Generators color',
        Default = D.FakeGeneratorColor,
        Callback = function(b3)
            D.FakeGeneratorColor = b3

            UpdateGeneratorColors()
        end,
    })

    local b3 = {
        ['BloxyCola'] = {},
        ['Medkit'] = {},
        ['Gear'] = {},
        ['Fruits'] = {},
    }
    local b4 = {
        BloxyCola = true,
        Medkit = true,
        Gear = true,
        Fruits = true,
    }

    o.ItemNames = {
        BloxyCola = true,
        Medkit = true,
        Gear = true,
        Fruit = true,
    }
    o.ItemsPending = {}

    local function b5(b6)
        if typeof(b6) ~= 'Instance' then
            return nil
        end
        if b6:IsA('Tool') and (b6.Name == 'BloxyCola' or b6.Name == 'Medkit') then
            return b6.Name
        end
        if (b6:IsA('Model') or b6:IsA('BasePart')) and b6.Name == 'Gear' and b6:FindFirstAncestor('GearsTest') then
            return 'Gear'
        end
        if b6:IsA('Tool') and b6.Name == 'Fruit' then
            return 'Fruits'
        end

        return nil
    end
    local function b6(b7)
        return b5(b7) ~= nil
    end
    local function b7(b8)
        local b9 = typeof(b8) == 'Instance' and b5(b8) or b8

        return b9 and b4[b9] == true
    end
    local function b8(b9)
        local ca = b5(b9)

        if ca == 'Fruits' then
            return tostring(b9:GetAttribute('Fruit') or 'Fruit')
        end

        return ca or b9.Name
    end
    local function b9()
        return D.ItemsColor or Color3.new(0.35, 0, 1)
    end
    local function ca(cb)
        if not b6(cb) then
            return
        end
        if not (D.ItemsEsp and b7(cb)) then
            return
        end

        local cc = b9()
        local X = cb:FindFirstChild('Highlight')

        if X then
            X.FillColor = cc
            X.OutlineColor = cc
        else
            createHighlight(cb, cc, {
                FillTransparency = 0.5,
                OutlineTransparency = 0.2,
            })
        end
    end
    local function cb()
        for cc, X in ipairs(C:GetDescendants())do
            if b6(X) then
                if D.ItemsEsp and b7(X) then
                    ca(X)
                else
                    local Y = X:FindFirstChild('Highlight')

                    if Y then
                        Y:Destroy()
                    end
                end
            end
        end
    end

    local cc = nil

    local function X()
        local Y = false

        if D.ItemsEsp then
            for Z in pairs(b3)do
                if b7(Z) then
                    Y = true

                    break
                end
            end
        end
        if Y and not cc then
            cc = C.DescendantAdded:Connect(function(Z)
                if o.ItemNames[Z.Name] then
                    ca(Z)
                end
            end)
        elseif not Y and cc then
            cc:Disconnect()

            cc = nil
        end

        cb()
    end

    aj:AddSection('Items')

    local Y = {}
    local Z, _, cd = nil, nil, nil

    local function ce(cf)
        local cg = Y[cf]

        if cg then
            cg.Text:Remove()

            Y[cf] = nil
        end
    end
    local function cf(cg)
        ce(cg)

        local ch = o.textTag()

        ch.Visible = true
        ch.Center = true
        ch.Outline = true
        ch.Font = 2
        ch.Size = D.EspTextSize or 14
        ch.Color = b9()
        ch.Text = b8(cg)

        local ci = cg:FindFirstChild('ItemRoot')
        local cj = cg:IsA('BasePart') and cg or (ci and (ci:IsA('BasePart') and ci or ci:FindFirstChildWhichIsA('BasePart', true))) or cg:FindFirstChild('Handle') or cg:FindFirstChild('Root') or (cg:IsA('Model') and (cg.PrimaryPart or cg:FindFirstChildWhichIsA('BasePart', true)))

        Y[cg] = {
            Text = ch,
            Part = cj,
            LastPosition = nil,
            Visible = false,
        }
    end

    local cg = function()
        local cg = workspace.CurrentCamera

        if not cg then
            return
        end

        local ch = os.clock()

        if D.ItemsTagsEsp and ch >= (o.ItemsTagNextScan or 0) then
            o.ItemsTagNextScan = ch + 10

            for ci, cj in ipairs(C:GetDescendants())do
                if o.ItemNames[cj.Name] and not Y[cj] and b6(cj) and b7(cj) then
                    local ck = cj:FindFirstChild('ItemRoot')
                    local cl = cj:IsA('BasePart') or ck or cj:FindFirstChildWhichIsA('BasePart', true)

                    if cl then
                        cf(cj)
                    end
                end
            end
        end
        if next(o.ItemsPending) ~= nil and ch >= (o.ItemsPendingNext or 0) then
            o.ItemsPendingNext = ch + 0.2

            local ci = o.ItemsPending

            o.ItemsPending = {}

            for cj in pairs(ci)do
                if cj.Parent and not Y[cj] and b6(cj) and b7(cj) then
                    cf(cj)
                end
            end
        end

        for ci, cj in pairs(Y)do
            if ci.Parent and cj.Part and cj.Part.Parent then
                local ck, cl = cg:WorldToViewportPoint(cj.Part.Position + b1(0, 2, 0))

                if cl then
                    local cm = b0(ck.X, ck.Y)

                    if not cj.LastPosition or (cj.LastPosition - cm).Magnitude > 0.5 then
                        cj.LastPosition = cm
                        cj.Text.Position = cm
                    end
                    if not cj.Visible then
                        cj.Visible = true
                        cj.Text.Visible = true
                    end
                elseif cj.Visible then
                    cj.Visible = false
                    cj.Text.Visible = false
                end
            else
                ce(ci)
            end
        end
    end

    local function ch()
        local ci = b9()

        for cj, ck in pairs(Y)do
            ck.Text.Color = ci
        end
    end
    local function ci()
        if Z then
            Z:Disconnect()

            Z = nil
        end
        if _ then
            _:Disconnect()

            _ = nil
        end
        if cd then
            cd:Disconnect()

            cd = nil
        end

        for cj, ck in pairs(Y)do
            ck.Text:Remove()
        end

        table.clear(Y)
    end
    local function cj(ck)
        for cl, cm in ipairs(ck:GetDescendants())do
            if b6(cm) and b7(cm) then
                cf(cm)
            end
        end

        Z = ck.DescendantAdded:Connect(function(cl)
            if o.ItemNames[cl.Name] then
                o.ItemsPending[cl] = true
            end
        end)
        _ = ck.DescendantRemoving:Connect(ce)
        cd = f.RenderStepped:Connect(cg)
    end
    local function ck()
        if not D.ItemsTagsEsp then
            return
        end

        for cl in pairs(Y)do
            if not b7(cl) then
                ce(cl)
            end
        end
        for cl, cm in ipairs(C:GetDescendants())do
            if b6(cm) and b7(cm) and not Y[cm] then
                cf(cm)
            end
        end
    end

    local cl = {}

    for cm in pairs(b3)do
        table.insert(cl, cm)
    end

    table.sort(cl)
    aj:AddToggle({
        Name = 'Items ESP',
        Description = 'Highlights colas, medkits and fruit',
        Callback = function(cm)
            D.ItemsEsp = cm

            X()
        end,
    })
    aj:AddDropdown({
        Name = 'Items',
        Options = cl,
        Default = cl,
        Multi = true,
        Callback = function(cm)
            cm = type(cm) == 'table' and cm or {}

            for cn in pairs(b3)do
                b4[cn] = cm[cn] == true
            end
            for cn, co in ipairs(cm)do
                if type(co) == 'string' and b3[co] then
                    b4[co] = true
                end
            end

            X()
            ck()
        end,
    })
    aj:AddColorPicker({
        Name = 'Items color',
        Default = Color3.new(0.35, 0, 1),
        Callback = function(cm)
            D.ItemsColor = cm

            cb()
            ch()
        end,
    })
    aj:AddToggle({
        Name = 'Items Tags',
        Callback = function(cm)
            D.ItemsTagsEsp = cm

            if cm then
                cj(C)
                task.defer(ck)
            else
                ci()
            end
        end,
    })
    aj:AddSection('Map Objectives')

    local cm = {
        HighlightEnabled = false,
        TagsEnabled = false,
        Selected = {
            ['Feed the Orange'] = true,
            ['Clean Graffiti'] = true,
        },
        Marks = setmetatable({}, {
            __mode = 'k',
        }),
        Tags = setmetatable({}, {
            __mode = 'k',
        }),
        Connections = {},
        Map = nil,
    }
    local cn = {
        {
            Name = 'Feed the Orange',
            Color = Color3.fromRGB(255, 145, 35),
            Match = function(cn, co)
                if not cn:IsA('Model') or cn.Name ~= 'Orange' then
                    return false
                end
                if not cn:GetAttribute('__BinderId') then
                    return false
                end

                return cn:FindFirstChild('FeedOrange', true) ~= nil
            end,
            Label = function()
                return 'Feed the Orange'
            end,
        },
        {
            Name = 'Clean Graffiti',
            Color = Color3.fromRGB(70, 210, 255),
            Match = function(cn, co)
                local cp = co:FindFirstChild('Graffiti')

                return cp ~= nil and cn.Name == 'Point' and cn:IsDescendantOf(cp)
            end,
            Label = function()
                return 'Clean Graffiti'
            end,
        },
    }

    local function co(cp, cq)
        for cr, cs in ipairs(cn)do
            if cs.Match(cp, cq) then
                return cs
            end
        end
    end
    local function cp(cq)
        if cq:IsA('BasePart') then
            return cq
        end
        if cq:IsA('Model') then
            return cq.PrimaryPart or cq:FindFirstChildWhichIsA('BasePart', true)
        end
    end
    local function cq(cr)
        local cs = cm.Marks[cr]

        if cs then
            cm.Marks[cr] = nil

            pcall(function()
                cs:Destroy()
            end)
        end

        local ct = cm.Tags[cr]

        if ct then
            cm.Tags[cr] = nil

            ct:Remove()
        end
    end
    local function cr(cs, ct)
        local cu = co(cs, ct)

        if not cu or not cm.Selected[cu.Name] then
            cq(cs)

            return
        end
        if cm.HighlightEnabled and not cm.Marks[cs] then
            local cv = Instance.new('Highlight')

            cv.Name = 'CursedsakenMapObjectiveESP'
            cv.Adornee = cs
            cv.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            cv.FillColor = cu.Color
            cv.OutlineColor = cu.Color
            cv.FillTransparency = D.HFillTransparency or 0.8
            cv.OutlineTransparency = D.DisableOutline and 1 or 0
            cv.Parent = cs
            cm.Marks[cs] = cv
        elseif not cm.HighlightEnabled and cm.Marks[cs] then
            cm.Marks[cs]:Destroy()

            cm.Marks[cs] = nil
        end
        if cm.TagsEnabled and not cm.Tags[cs] then
            local cv = cp(cs)

            if cv then
                local cw = o.textTag()

                cw.Visible = false
                cw.Center = true
                cw.Outline = true
                cw.Font = 2
                cw.Size = D.EspTextSize or 14
                cw.Color = cu.Color
                cw.Text = cu.Label(cs)
                cm.Tags[cs] = {
                    Drawing = cw,
                    Part = cv,
                    Config = cu,
                    LastPosition = nil,
                    Visible = false,
                }
            end
        elseif not cm.TagsEnabled and cm.Tags[cs] then
            cm.Tags[cs].Drawing:Remove()

            cm.Tags[cs] = nil
        end
    end
    local function cs()
        local ct = C and C:FindFirstChild('Map')

        if not ct then
            return
        end

        for cu, cv in ipairs(ct:GetDescendants())do
            cr(cv, ct)
        end
        for cu in pairs(cm.Marks)do
            if not cu.Parent or not cu:IsDescendantOf(ct) then
                cq(cu)
            end
        end
    end
    local function ct(cu)
        if not cu or cm.Map == cu then
            return
        end

        cm.Map = cu

        table.insert(cm.Connections, cu.DescendantAdded:Connect(function(cv)
            cr(cv, cu)
        end))
        table.insert(cm.Connections, cu.DescendantRemoving:Connect(cq))
        cs()
    end

    ct(C and C:FindFirstChild('Map'))
    table.insert(cm.Connections, C.ChildAdded:Connect(function(cu)
        if cu.Name == 'Map' then
            task.defer(ct, cu)
        end
    end))
    table.insert(cm.Connections, f.RenderStepped:Connect(function()
        local cu = b.CurrentCamera

        if not cu then
            return
        end

        for cv, cw in pairs(cm.Tags)do
            if not cv.Parent or not cw.Part.Parent then
                cq(cv)
            else
                local cx, cy = cu:WorldToViewportPoint(cw.Part.Position + Vector3.new(0, 2.5, 0))

                if cw.Visible ~= cy then
                    cw.Visible = cy
                    cw.Drawing.Visible = cy
                end
                if cy then
                    local cz = Vector2.new(cx.X, cx.Y)

                    if not cw.LastPosition or (cw.LastPosition - cz).Magnitude > 0.5 then
                        cw.LastPosition = cz
                        cw.Drawing.Position = cz
                    end
                end
            end
        end
    end))
    aj:AddToggle({
        Name = 'Map Objectives ESP',
        Callback = function(cu)
            cm.HighlightEnabled = cu

            cs()
        end,
    })
    aj:AddToggle({
        Name = 'Map Objectives Tags',
        Callback = function(cu)
            cm.TagsEnabled = cu

            cs()
        end,
    })
    aj:AddDropdown({
        Name = 'Map Objectives',
        Options = {
            'Feed the Orange',
            'Clean Graffiti',
        },
        Default = {
            'Feed the Orange',
            'Clean Graffiti',
        },
        Multi = true,
        Callback = function(cu)
            for cv, cw in ipairs(cn)do
                cm.Selected[cw.Name] = cu[cw.Name] == true
            end

            cs()
        end,
    })
    aj:AddSection('Objects')

    local cu = nil
    local cv = {
        {
            Name = 'Veeronica Graffiti',
            Color = 'VeeronicaGraffitiEspColor',
            ChangeTransparency = true,
            Match = function(cv)
                return cv.Name == 'GraffitiCL'
            end,
        },
        {
            Name = 'Taph Traps',
            Color = 'TaphTrapsEspColor',
            ChangeTransparency = false,
            Match = function(cv)
                return cv.Name == 'SubspaceTripmine' or cv:FindFirstChild('Wire') ~= nil
            end,
            Radius = function(cv)
                if cv.Name ~= 'SubspaceTripmine' then
                    return nil
                end

                local cw, cx = pcall(function()
                    return require(d.Assets.Survivors.Taph.Config)
                end)

                return cw and tonumber(cx.SubspaceRange) or 16
            end,
            RadiusPart = function(cv)
                return cv:FindFirstChild('SubspaceBox', true) or (cv:IsA('Model') and (cv.PrimaryPart or cv:FindFirstChildWhichIsA('BasePart', true))) or (cv:IsA('BasePart') and cv)
            end,
            RadiusEnabled = function(cv, cw)
                return cw == true
            end,
        },
        {
            Name = 'Two Time Rituals',
            Color = 'RespawnLocationEspColor',
            ChangeTransparency = true,
            Match = function(cv)
                return string.find(cv.Name, 'RespawnLocation') ~= nil
            end,
        },
        {
            Name = 'Builderman Sentry/Dispenser',
            Color = 'BuildermanEspColor',
            ChangeTransparency = false,
            Match = function(cv)
                return cv.Name == 'BuildermanSentry' or cv.Name == 'BuildermanDispenser'
            end,
        },
        {
            Name = 'Azure Traps',
            Color = 'AzureEspColor',
            ChangeTransparency = false,
            Match = function(cv)
                return cv.Name == 'GroundBulbModel' or string.find(cv.Name, 'GroundBulb') ~= nil or cv.Name == 'VineModel' or string.find(cv.Name, 'Vine') ~= nil or cv.Name == 'MisterBeast' or cv.Name == 'GolemStatue' or cv.Name == 'GolemHoverHitbox' or string.find(cv.Name, 'Golem') ~= nil
            end,
            Radius = function(cv)
                if cv.Name == 'GroundBulbModel' then
                    return 30
                end
                if cv.Name == 'VineModel' or string.find(cv.Name, 'Vine') ~= nil then
                    return 20
                end

                return nil
            end,
        },
    }
    local cw = {}

    for cx, cy in ipairs(cv)do
        cw[cy.Name] = true
    end

    local function cx(cy)
        for cz, cA in ipairs(cv)do
            if cA.Match(cy) then
                return cA
            end
        end

        return nil
    end

    local cy = {}
    local cz = nil
    local cA = 0

    local function cB(cC)
        if cC:IsA('Model') then
            return cC.PrimaryPart or cC:FindFirstChildWhichIsA('BasePart')
        elseif cC:IsA('BasePart') then
            return cC
        end

        return nil
    end
    local function cC(cD)
        local cE = cy[cD]

        if cE then
            cE.Drawing:Remove()

            cy[cD] = nil
        end
    end
    local function cD(cE)
        local cF = cE.Name or ''
        local cG = cE:IsA('Model') and 2 or 1

        if cF == 'GroundBulbModel' or cF == 'VineModel' then
            cG = cG + 3
        end
        if cF == 'GolemStatue' or cF == 'MisterBeast' then
            cG = cG + 3
        end
        if string.find(cF, 'Model') then
            cG = cG + 1
        end
        if string.find(cF, 'HoverHitbox') or string.find(cF, 'Hitbox') then
            cG = cG - 2
        end

        return cG
    end
    local function cE(cF, cG, cH)
        if cy[cF] then
            return
        end

        local cI = cB(cF)

        if not cI then
            return
        end

        local cJ = o.textTag()

        cy[cF] = {
            Drawing = cJ,
            Config = cG,
            ConfigName = cG.Name,
            ColorKey = cG.Color,
            Priority = cD(cF),
            Part = cI,
            LastPosition = nil,
            LastColor = nil,
            Visible = false,
            Loser = false,
            Sp = nil,
            World = nil,
        }
        cJ.Visible = false
        cJ.Center = true
        cJ.Outline = true
        cJ.Font = 2
        cJ.Size = D.EspTextSize or 14
        cJ.Color = cH or Color3.new(1, 1, 1)
        cJ.Text = cG.Name
    end

    local cF = 8

    o.ObjectTagVisible = o.ObjectTagVisible or {}
    o.ObjectTagDead = o.ObjectTagDead or {}

    local function cG()
        local cH = b.CurrentCamera

        if not cH then
            return
        end

        local cI = os.clock()
        local cJ = D.ObjectsTagsEsp == true

        if cJ and C and cI - cA > 0.5 then
            cA = cI

            for cK, cL in ipairs(C:GetChildren())do
                local cM = cx(cL)

                if cM and cw[cM.Name] and not cy[cL] then
                    local cN = cB(cL)

                    if cN then
                        cE(cL, cM, D[cM.Color])
                    end
                end
            end
        end

        local cK = o.ObjectTagVisible
        local cL = o.ObjectTagDead

        table.clear(cK)
        table.clear(cL)

        local cM = 0

        for cN, cO in pairs(cy)do
            if not cN.Parent then
                cL[#cL + 1] = cN
            else
                local cP = cO.Part

                if not cP or not cP.Parent then
                    cP = cB(cN)
                    cO.Part = cP
                end
                if not cP or not cJ or not cw[cO.ConfigName] then
                    if cO.Visible then
                        cO.Visible = false
                        cO.Drawing.Visible = false
                    end
                else
                    local cQ = cP.Size.Y / 2 + 2
                    local cR = cP.Position + Vector3.new(0, cQ, 0)
                    local cS, cT = cH:WorldToViewportPoint(cR)

                    if cT then
                        cO.World = cR
                        cO.Sp = Vector2.new(cS.X, cS.Y)

                        cM += 1

                        cK[cM] = cO
                    elseif cO.Visible then
                        cO.Visible = false
                        cO.Drawing.Visible = false
                    end
                end
            end
        end

        if cI >= (o.ObjectTagMergeNext or 0) then
            o.ObjectTagMergeNext = cI + 0.25

            for cN = 1, cM do
                cK[cN].Loser = false
            end
            for cN = 1, cM do
                local cO = cK[cN]

                for cP = 1, cM do
                    if cN ~= cP then
                        local cQ = cK[cP]

                        if cO.ConfigName == cQ.ConfigName and (cO.World - cQ.World).Magnitude < cF and cQ.Priority > cO.Priority then
                            cO.Loser = true

                            break
                        end
                    end
                end
            end
        end

        for cN = 1, cM do
            local cO = cK[cN]

            if cO.Loser then
                if cO.Visible then
                    cO.Visible = false
                    cO.Drawing.Visible = false
                end
            else
                local cP = cO.Sp

                if not cO.LastPosition or (cO.LastPosition - cP).Magnitude > 0.5 then
                    cO.LastPosition = cP
                    cO.Drawing.Position = cP
                end

                local cQ = D[cO.ColorKey] or Color3.new(1, 1, 1)

                if cO.LastColor ~= cQ then
                    cO.LastColor = cQ
                    cO.Drawing.Color = cQ
                end
                if not cO.Visible then
                    cO.Visible = true
                    cO.Drawing.Visible = true
                end
            end
        end
        for cN = 1, #cL do
            cC(cL[cN])
        end
    end
    local function cH(cI)
        if not cI or not cI.Parent then
            return
        end

        local cJ = cx(cI)

        if not cJ then
            return
        end

        local cK = D.ObjectsEsp == true and cw[cJ.Name] == true

        if cK then
            if cJ.ChangeTransparency and cI:IsA('BasePart') then
                cI.Transparency = 0
            end

            local cL = D[cJ.Color]
            local cM = D.HFillTransparency or 0.8
            local cN = D.DisableOutline and 1 or 0
            local cO = cI:FindFirstChild('Highlight')

            if not cO then
                createHighlight(cI, cL, {CheckWorkspace = true})

                cO = cI:FindFirstChild('Highlight')
            end
            if cO then
                cO.FillColor = cL
                cO.OutlineColor = cL
                cO.FillTransparency = cM
                cO.OutlineTransparency = cN
            end
        else
            if cJ.ChangeTransparency and cI:IsA('BasePart') then
                cI.Transparency = 1
            end

            local cL = cI:FindFirstChild('Highlight')

            if cL then
                cL:Destroy()
            end
        end

        local cL = D.ObjectsTagsEsp == true and cw[cJ.Name] == true

        if cL then
            cE(cI, cJ, D[cJ.Color])
        else
            cC(cI)
        end
        if cJ.Radius then
            local cM = cJ.Radius(cI)
            local cN = cI:FindFirstChild('ObjectAttackRadius') or cI:FindFirstChild('AzureAttackRadius')
            local cO = cJ.RadiusEnabled and cJ.RadiusEnabled(cI, cK) or (cJ.Name == 'Azure Traps' and D.AzureRadiusEsp == true)

            if cM and cO then
                local cP = cJ.RadiusPart and cJ.RadiusPart(cI) or (cI:IsA('Model') and (cI.PrimaryPart or cI:FindFirstChildWhichIsA('BasePart')) or cI)

                if cP then
                    if not cN then
                        cN = Instance.new('CylinderHandleAdornment')
                        cN.Name = 'ObjectAttackRadius'
                        cN.Color3 = Color3.fromRGB(255, 30, 30)
                        cN.Transparency = 0.75
                        cN.Height = 0.05
                        cN.AlwaysOnTop = true
                        cN.Parent = cI
                    end

                    cN.CFrame = cP.CFrame:ToObjectSpace(CFrame.new(cP.Position) * CFrame.Angles(math.rad(90), 0, 0))
                    cN.Radius = cM
                    cN.Adornee = cP
                end
            elseif cN then
                cN:Destroy()
            end
        end
    end
    local function cI()
        local cJ = D.AzureRadiusEsp == true

        if D.ObjectsTagsEsp then
            cJ = true
        end
        if D.ObjectsEsp then
            for cK, cL in ipairs(cv)do
                if cw[cL.Name] then
                    cJ = true

                    break
                end
            end
        end
        if cJ then
            if not cu and C then
                cu = C.ChildAdded:Connect(function(cK)
                    task.wait(0.5)
                    cH(cK)
                end)
            end
            if not cz then
                cz = f.RenderStepped:Connect(cG)
            end
        else
            if cu then
                cu:Disconnect()

                cu = nil
            end
            if cz then
                cz:Disconnect()

                cz = nil
            end

            for cK in pairs(cy)do
                cC(cK)
            end
        end
    end
    local function cJ()
        cI()

        if C then
            for cK, cL in ipairs(C:GetChildren())do
                cH(cL)
            end
        end
    end

    local cK = {}

    for cL, cM in ipairs(cv)do
        table.insert(cK, cM.Name)
    end

    aj:AddToggle({
        Name = 'Objects ESP',
        Callback = function(cL)
            D.ObjectsEsp = cL

            cJ()
        end,
    })
    aj:AddToggle({
        Name = 'Objects Tags',
        Callback = function(cL)
            D.ObjectsTagsEsp = cL

            cJ()
        end,
    })
    aj:AddDropdown({
        Name = 'Objects',
        Options = cK,
        Multi = true,
        Callback = function(cL)
            for cM, cN in ipairs(cv)do
                cw[cN.Name] = cL[cN.Name] == true
            end

            cJ()
        end,
    })

    for cL, cM in ipairs(cv)do
        aj:AddColorPicker({
            Name = cM.Name .. ' color',
            Default = D[cM.Color] or Color3.fromRGB(255, 255, 255),
            Callback = function(cN)
                D[cM.Color] = cN

                cJ()
            end,
        })
    end

    aj:AddToggle({
        Name = 'Azure Traps Attack Radius',
        Callback = function(cL)
            D.AzureRadiusEsp = cL

            cJ()
        end,
    })
    aj:AddSection('Settings')
    aj:AddSlider({
        Name = 'Highlight Transparency',
        Min = 0,
        Max = 1,
        Default = D.HFillTransparency or 0.8,
        Callback = function(cL)
            D.HFillTransparency = cL
        end,
    })

    local function cL(cM)
        local cN = cM
        local cO = math.max(8, cM - 1)

        for cP, cQ in pairs(as)do
            if cQ then
                cQ.Size = cN
            end
        end
        for cP, cQ in pairs(aC)do
            if cQ.MainText then
                cQ.MainText.Size = cN
            end
            if cQ.InfoText then
                cQ.InfoText.Size = cO
            end
            if cQ.StaminaText then
                cQ.StaminaText.Size = cO
            end
        end
        for cP, cQ in pairs(bU)do
            if cQ then
                cQ.Size = cN
            end
        end
        for cP, cQ in pairs(Y)do
            if cQ.Text then
                cQ.Text.Size = cN
            end
        end
        for cP, cQ in pairs(cy)do
            if cQ then
                cQ.Size = cN
            end
        end
    end

    aj:AddSlider({
        Name = 'Text Tags Size',
        Min = 8,
        Max = 30,
        Default = 14,
        Callback = function(cM)
            D.EspTextSize = cM

            cL(cM)
        end,
    })
end

local ak = ag:AddTab('Generators', 'Generator')

do
    local al, am, an, ao = false, nil, 0, 0
    local ap, aq, ar = false, false, false
    local as, at = {}, 'rbxassetid://80233106875927'
    local au, av = nil, nil
    local aw = false
    local ax, ay = 4, 10
    local az = {
        EnableESP = false,
        AutoComplete = false,
        ActionDelay = 0.05,
        ConnectDelay = 1,
        ConnectDragDuration = 0.65,
        GearDelay = 0.03,
        HelperEnabled = false,
        HelperTransparency = 0.55,
        ESPTransparency = 0.5,
        CustomGridSizeEnabled = false,
        GridSize = 10,
    }
    local aA = {
        Settings = {
            AutoEnter = false,
            AutoExit = false,
            KillerDist = 40,
        },
        State = {LoopThread = nil},
    }
    local aB = {
        ['Nino Nakano'] = 'rbxassetid://80233106875927',
        ['Ishowspeed'] = 'rbxassetid://85159980827707',
        ['Astolfo'] = 'rbxassetid://121262699921865',
        ['Nyansaken'] = 'rbxassetid://126404850818879',
        ['Random Cosplayer'] = 'rbxassetid://74684171596187',
    }
    local aC = {
        AutoEnabled = false,
        Generation = 0,
        LockBoard = nil,
        Installed = false,
    }

    local function aD(aE, ...)
        local aF = aE

        for aG, aH in ipairs({...})do
            aF = aF and aF:FindFirstChild(aH)
        end

        return aF
    end
    local function aE(aF)
        if not aF or not aF:IsA('ModuleScript') then
            return nil
        end

        local aG, aH = pcall(require, aF)

        return aG and aH or nil
    end

    local aF = aD(d, 'Systems', 'Player', 'Game', 'Minigames')
    local aG = aD(d, 'Modules', 'Minigames')
    local aH = aE(aG and aG:FindFirstChild('FlowBoard'))
    local aI = aE(aG and aG:FindFirstChild('LockBoard'))
    local aJ = aE(aD(aF, 'FlowClientMinigame', 'FlowInput'))
    local aK = aE(aD(aF, 'GearClientMinigame', 'GearInput'))
    local aL = aE(aD(aF, 'LockClientMinigame', 'LockInput'))
    local aM = aE(aD(aF, 'ConnectClientMinigame', 'ConnectInput'))
    local aN = aH and aI and aJ and aK and aL and aM

    local function aO()
        return math.max(0.03, az.ActionDelay or 0.05)
    end
    local function aP()
        return math.max(0, az.ConnectDelay or 1)
    end
    local function aQ()
        return aC.AutoEnabled
    end
    local function aR(aS, aT)
        return aQ() and aT and not aT.Ended
    end
    local function aS(aT)
        while aT and not aT.Ended and not aQ() do
            task.wait(0.05)
        end

        return aT and not aT.Ended and aQ()
    end

    local aT = setmetatable({}, {
        __mode = 'k',
    })

    local function aU(aV)
        local aW, aX = aV.Size, aV.Pairs
        local aY, aZ = {}, {}

        for a_, a0 in pairs(aX)do
            aY[#aY + 1] = a_
            aZ[a0[1] ], aZ[a0[2] ] = a_, a_
        end

        local a_ = {
            {
                -1,
                0,
            },
            {0, 1},
            {1, 0},
            {
                0,
                -1,
            },
        }

        local function a0(a1)
            local a2 = aX[a1]
            local a3, a4 = aH.ToRowCol(aW, a2[1])
            local a5, a6 = aH.ToRowCol(aW, a2[2])

            return math.abs(a3 - a5) + math.abs(a4 - a6)
        end
        local function a1(a2)
            local a3 = table.clone(aY)

            if a2 == 1 then
                table.sort(a3, function(a4, a5)
                    return a0(a4) < a0(a5)
                end)
            elseif a2 == 2 then
                table.sort(a3, function(a4, a5)
                    return a0(a4) > a0(a5)
                end)
            else
                local a4 = a2 * 1103515245 + aW * 12345

                for a5 = #a3, 2, -1 do
                    a4 = (a4 * 48271) % 2147483647

                    local a6 = a4 % a5 + 1

                    a3[a5], a3[a6] = a3[a6], a3[a5]
                end
            end

            return a3
        end
        local function a2(a3, a4, a5)
            local a6 = aX[a3]
            local a7, a8 = a6[1], a6[2]
            local a9, ba = {a7}, 1
            local bb = {[a7] = 0}
            local bc = (a5 + (tonumber(a3) or 0)) % 4

            while ba <= #a9 do
                local bd = a9[ba]

                ba += 1

                if bd == a8 then
                    break
                end

                local be, bf = aH.ToRowCol(aW, bd)

                for bg = 1, 4 do
                    local bh = a_[(bg + bc - 1) % 4 + 1]
                    local bi, bj = be + bh[1], bf + bh[2]

                    if bi >= 1 and bi <= aW and bj >= 1 and bj <= aW then
                        local bk = aH.ToIndex(aW, bi, bj)
                        local bl = aZ[bk]

                        if bb[bk] == nil and not a4[bk] and (not bl or (bl == a3 and bk == a8)) then
                            bb[bk] = bd
                            a9[#a9 + 1] = bk
                        end
                    end
                end
            end

            if bb[a8] == nil then
                return nil
            end

            local bd, be = {}, a8

            while be ~= 0 do
                table.insert(bd, 1, be)

                be = bb[be]
            end

            return bd
        end

        for a3 = 1, 180 do
            local a4, a5, a6 = {}, {}, false

            for a7, a8 in ipairs(a1(a3))do
                local a9 = a2(a8, a4, a3)

                if not a9 then
                    a6 = true

                    break
                end

                a5[a8] = a9

                for ba, bb in ipairs(a9)do
                    a4[bb] = true
                end
            end

            if not a6 then
                return a5
            end
            if a3 % 12 == 0 then
                task.wait()
            end
        end

        return nil
    end
    local function aV(aW)
        local aX = aT[aW]

        if aX then
            while not aX.Ready do
                task.wait()
            end

            return aX.Paths
        end

        aX = {
            Ready = false,
            Paths = nil,
        }
        aT[aW] = aX

        local aY, aZ = xpcall(function()
            return aU(aW)
        end, debug.traceback)

        aX.Paths = aY and aZ or nil
        aX.Ready = true

        return aX.Paths
    end

    local aW = setmetatable({}, {
        __mode = 'k',
    })

    local function aX(aY)
        local aZ = aW[aY]

        if not aZ then
            return
        end

        aW[aY] = nil

        if typeof(aZ) == 'Instance' then
            pcall(function()
                aZ:Destroy()
            end)
        elseif type(aZ) == 'table' then
            for a_, a0 in ipairs(aZ)do
                pcall(function()
                    a0:Destroy()
                end)
            end
        end
    end
    local function aY(aZ, a_, a0)
        task.spawn(function()
            local a1

            while aZ and not aZ.Ended do
                if not az.HelperEnabled then
                    aX(aZ)
                    task.wait(0.1)

                    continue
                end
                if not a1 then
                    a1 = aV(a_)
                end
                if a1 and not aW[aZ] and a0.Grid and a0.Grid.Parent then
                    local a2 = Instance.new('Folder')

                    a2.Name = 'CursedsakenGeneratorHelper'
                    a2.Parent = a0.Grid
                    aW[aZ] = a2

                    for a3, a4 in pairs(a1)do
                        local a5 = a0.Colors and a0.Colors[a3] or Color3.fromRGB(90, 210, 255)

                        for a6, a7 in ipairs(a4)do
                            local a8 = a0.Cells and a0.Cells[a7]
                            local a9 = a8 and a8:FindFirstChild('Button')

                            if a8 then
                                local ba = Instance.new('Frame')

                                ba.Name = 'Hint_' .. tostring(a3) .. '_' .. tostring(a6)
                                ba.BackgroundColor3 = a5
                                ba.BackgroundTransparency = az.HelperTransparency
                                ba.BorderSizePixel = 0
                                ba.Size = UDim2.fromScale(1, 1)
                                ba.ZIndex = math.max(1, (a9 and a9.ZIndex or a8.ZIndex) - 1)
                                ba.Active = false
                                ba.Parent = a8

                                ba:SetAttribute('CursedsakenGeneratorHelper', true)

                                local bb = Instance.new('UICorner')

                                bb.CornerRadius = UDim.new(0.12, 0)
                                bb.Parent = ba
                                ba.Parent = a2

                                local bc, bd = aH.ToRowCol(a_.Size, a7)

                                ba.Size = UDim2.fromScale(1 / a_.Size, 1 / a_.Size)
                                ba.Position = UDim2.fromScale((bd - 1) / a_.Size, (bc - 1) / a_.Size)
                            end
                        end
                    end
                end

                local a2 = aW[aZ]

                if a2 then
                    for a3, a4 in ipairs(a2:GetChildren())do
                        if a4:IsA('Frame') then
                            a4.BackgroundTransparency = az.HelperTransparency
                        end
                    end
                end

                task.wait(0.1)
            end

            aX(aZ)
        end)
    end
    local function aZ(a_, a0, a1)
        task.spawn(function()
            while a_ and not a_.Ended do
                if not az.HelperEnabled then
                    aX(a_)
                    task.wait(0.1)

                    continue
                end

                local a2 = aW[a_]

                if not a2 and a1.Grid and a1.Grid.Parent then
                    task.wait(0.75)

                    local a3, a4, a5 = 0, nil, nil

                    while a3 < 6 and a_ and not a_.Ended do
                        f.RenderStepped:Wait()

                        local a6, a7 = a1.Grid.AbsolutePosition, a1.Grid.AbsoluteSize

                        if a4 and (a6 - a4).Magnitude < 0.1 and (a7 - a5).Magnitude < 0.1 then
                            a3 += 1
                        else
                            a3 = 0
                        end

                        a4, a5 = a6, a7
                    end

                    if a_.Ended or not az.HelperEnabled then
                        continue
                    end

                    a2 = {}
                    aW[a_] = a2

                    for a6 in pairs(a0.Blobs)do
                        local a7 = a0:GetMate(a6)

                        if a7 and a6 < a7 then
                            local a8 = a1.Blobs and a1.Blobs[a6]
                            local a9 = a1.Blobs and a1.Blobs[a7]

                            if a8 and a9 then
                                local ba = a1.Colors[a0:GetColor(a6)] or Color3.fromRGB(90, 210, 255)
                                local bb = a1:__newLine(ba, az.HelperTransparency)

                                bb.Name = 'CursedsakenPair_' .. a6 .. '_' .. a7
                                bb.Active = false

                                local bc = a8.AbsolutePosition + a8.AbsoluteSize / 2
                                local bd = a9.AbsolutePosition + a9.AbsoluteSize / 2
                                local be = bd - bc
                                local bf = (bc + bd) / 2 - a1.Grid.AbsolutePosition

                                bb.Position = UDim2.fromOffset(bf.X, bf.Y)
                                bb.Size = UDim2.fromOffset(be.Magnitude, 6)
                                bb.Rotation = math.deg(math.atan2(be.Y, be.X))
                                a2[#a2 + 1] = bb
                            end
                        end
                    end
                end
                if a2 then
                    for a3, a4 in ipairs(a2)do
                        if a4.Parent then
                            a4.BackgroundTransparency = az.HelperTransparency
                        end
                    end
                end

                task.wait(0.1)
            end

            aX(a_)
        end)
    end

    function o.finishSolvedMinigame(a_, a0, a1, a2, a3)
        if a3(a_, a0) and a1:IsSolved() then
            a0:__finish()
            a2.OnSolved()
        end
    end

    local function a_()
        if aC.Installed then
            return
        end

        aC.Installed = true

        local a0 = aI.new

        aI.new = function(...)
            local a1 = a0(...)

            aC.LockBoard = a1

            return a1
        end

        local a1 = aJ.new

        aJ.new = function(a2, a3, a4)
            local a5 = a1(a2, a3, a4)

            aY(a5, a2, a3)

            local a6 = aC.Generation

            task.spawn(function()
                if not aS(a5) then
                    return
                end

                task.wait(aO())

                local a7 = aV(a2)

                if not a7 then
                    return
                end

                for a8, a9 in pairs(a7)do
                    if not aR(a6, a5) then
                        return
                    end

                    local ba = a2:Begin(a9[1])

                    a3:Render()
                    task.wait(aO())

                    for bb = 2, #a9 do
                        if not aR(a6, a5) then
                            return
                        end

                        a2:Step(ba, a9[bb], 0)
                        a3:Render()
                        task.wait(aO())
                    end

                    a2:Release(ba, true)
                    a3:Render()
                    task.wait(aO())
                end

                o.finishSolvedMinigame(a6, a5, a2, a4, aR)
            end)

            return a5
        end

        local a2 = aM.new

        aM.new = function(a3, a4, a5)
            local a6 = a2(a3, a4, a5)

            aZ(a6, a3, a4)

            local a7 = aC.Generation

            task.spawn(function()
                if not aS(a6) then
                    return
                end

                task.wait(aP())

                for a8 in pairs(a3.Blobs)do
                    if not aR(a7, a6) then
                        return
                    end
                    if not a3:GetLink(a8) then
                        local a9 = a3:GetMate(a8)

                        if a9 then
                            local ba = a4.Blobs and a4.Blobs[a8]
                            local bb = a4.Blobs and a4.Blobs[a9]

                            if not ba or not bb then
                                continue
                            end

                            local bc = ba.AbsolutePosition + ba.AbsoluteSize / 2
                            local bd = bb.AbsolutePosition + bb.AbsoluteSize / 2

                            a6:__begin(a8, bc)

                            local be = math.max(0.1, az.ConnectDragDuration or 0.65)
                            local bf = os.clock()

                            while aR(a7, a6) and a6.Dragging do
                                local bg = math.clamp((os.clock() - bf) / be, 0, 1)
                                local bh = bg * bg * (3 - 2 * bg)

                                a6:__drag(bc:Lerp(bd, bh))

                                if bg >= 1 then
                                    break
                                end

                                f.RenderStepped:Wait()
                            end

                            if aR(a7, a6) and a6.Dragging then
                                a6:__release(bd)
                            end

                            task.wait(aP())
                        end
                    end
                end

                o.finishSolvedMinigame(a7, a6, a3, a5, aR)
            end)

            return a6
        end

        local a3 = aK.new

        aK.new = function(a4, a5, a6)
            local a7 = a3(a4, a5, a6)
            local a8 = aC.Generation

            task.spawn(function()
                if not aS(a7) then
                    return
                end

                task.wait(math.max(0.55, aO()))

                for a9 = 1, 100 do
                    if not aR(a8, a7) then
                        return
                    end

                    a5.OnTurn(90)
                    task.wait(math.max(0, az.GearDelay or 0.03))
                end
            end)

            return a7
        end

        local a4 = aL.new

        aL.new = function(a5, a6)
            local a7 = a4(a5, a6)
            local a8 = aC.LockBoard
            local a9 = aC.Generation

            task.spawn(function()
                if not aS(a7) then
                    return
                end

                while aR(a9, a7) and a8 and not a8:IsBroken() do
                    local ba = workspace:GetServerTimeNow()

                    if a8:IsOnTarget(a8:AngleAt(ba)) then
                        a6.OnPress()
                        task.wait(math.max(0.08, aO()))
                    else
                        f.Heartbeat:Wait()
                    end
                end
            end)

            return a7
        end
    end

    if aN then
        pcall(a_)
    end

    local function a0()
        while al do
            local a1 = r.PlayerGui:FindFirstChild('PuzzleUI')

            if not a1 then
                aC.AutoEnabled = false
                ap = false
                an = 0

                task.wait(0.1)

                continue
            end

            ao = (D and D.AutoGeneratorsTime) or 1.5
            ap = true
            an = os.clock() + ao

            local a2 = os.clock()

            while al and r.PlayerGui:FindFirstChild('PuzzleUI') and os.clock() - a2 < ao do
                f.Heartbeat:Wait()
            end

            if not al then
                break
            end
            if not r.PlayerGui:FindFirstChild('PuzzleUI') then
                aC.AutoEnabled = false
                ap = false

                continue
            end

            aC.AutoEnabled = true

            aC.Generation += 1

            ap = false

            task.wait(0.05)
        end

        ap = false
    end
    local function a1(a2)
        al = a2
        aC.AutoEnabled = false

        if am then
            task.cancel(am)

            am = nil
        end
        if a2 then
            am = task.spawn(a0)
        end
    end

    ak:AddSection('Generator Automation')
    ak:AddToggle({
        Name = 'Auto Generator',
        Callback = a1,
    })
    ak:AddSlider({
        Name = 'Start Delay (seconds)',
        Min = 0,
        Max = 10,
        Default = 1.5,
        Callback = function(a2)
            D.AutoGeneratorsTime = a2
        end,
    })
    ak:AddSlider({
        Name = 'Flow Cell Speed (ms)',
        Min = 0,
        Max = 250,
        Default = 50,
        Callback = function(a2)
            az.ActionDelay = a2 / 1000
        end,
    })
    ak:AddSlider({
        Name = 'Connect Pair Delay (ms)',
        Min = 100,
        Max = 3000,
        Default = 1000,
        Callback = function(a2)
            az.ConnectDelay = a2 / 1000
        end,
    })
    ak:AddSlider({
        Name = 'Connect Drag Time (ms)',
        Min = 100,
        Max = 2000,
        Default = 650,
        Callback = function(a2)
            az.ConnectDragDuration = a2 / 1000
        end,
    })
    ak:AddSlider({
        Name = 'Gear Turn Speed (ms)',
        Min = 0,
        Max = 150,
        Default = 30,
        Callback = function(a2)
            az.GearDelay = a2 / 1000
        end,
    })
    ak:AddSection('Generator Helper')
    ak:AddToggle({
        Name = 'Generator Helper',
        Description = 'Shows paths for Flow and Connect',
        Callback = function(a2)
            az.HelperEnabled = a2

            if not a2 then
                for a3 in pairs(aW)do
                    aX(a3)
                end
            end
        end,
    })
    ak:AddSlider({
        Name = 'Helper Transparency',
        Min = 0,
        Max = 100,
        Default = 55,
        Callback = function(a2)
            az.HelperTransparency = a2 / 100
        end,
    })

    local function a2(a3)
        if not aq or not a3 then
            return
        end

        local a4 = a3:FindFirstChild('Container') and a3.Container:FindFirstChild('GridHolder') and a3.Container.GridHolder:FindFirstChild('Background')

        if a4 and a4:IsA('ImageLabel') then
            a4.Image = at
        end

        local a5 = a3:FindFirstChild('Container') and a3.Container:FindFirstChild('GridHolder') and a3.Container.GridHolder:FindFirstChild('Grid')

        if a5 then
            for a6, a7 in ipairs(a5:GetChildren())do
                local a8 = a7:FindFirstChild('Button')

                if a8 and a8:IsA('GuiObject') then
                    a8.BackgroundTransparency = 0.6
                end
            end
        end
    end

    ak:AddSection('Background Changer')
    ak:AddToggle({
        Name = 'BG Changer (Image)',
        Callback = function(a3)
            aq = a3

            if a3 then
                local a4 = r.PlayerGui:FindFirstChild('PuzzleUI')

                if a4 then
                    a2(a4)
                end

                av = r.PlayerGui.ChildAdded:Connect(function(a5)
                    if a5.Name == 'PuzzleUI' then
                        task.wait(0.1)
                        a2(a5)
                    end
                end)
            else
                if av then
                    av:Disconnect()

                    av = nil
                end
            end
        end,
    })
    ak:AddDropdown({
        Name = 'BG image',
        Options = {
            'Nino Nakano',
            'Ishowspeed',
            'Astolfo',
            'Nyansaken',
            'Random Cosplayer',
        },
        Callback = function(a3)
            at = aB[a3]

            local a4 = r.PlayerGui:FindFirstChild('PuzzleUI')

            if a4 then
                a2(a4)
            end
        end,
    })
    ak:AddInput({
        Name = 'Custom BG image',
        SaveUserText = true,
        Callback = function(a3)
            at = a3:match('%d+') and 'rbxassetid://' .. a3:match('%d+') or a3

            local a4 = r.PlayerGui:FindFirstChild('PuzzleUI')

            if a4 then
                a2(a4)
            end
        end,
    })
    ak:AddSection('Interact')

    local a3 = function()
        if aA.State.LoopThread then
            return
        end

        aA.State.LoopThread = task.spawn(function()
            while aA.Settings.AutoEnter or aA.Settings.AutoExit do
                task.wait(0.2)

                local a3 = r.Character
                local a4 = a3 and a3:FindFirstChild('HumanoidRootPart')

                if not a4 then
                    continue
                end

                local a5 = a4.Position
                local a6 = r:FindFirstChild('PlayerGui')
                local a7 = a6 and a6:FindFirstChild('PuzzleUI')
                local a8 = A and ad({Folder = A})
                local a9 = a8 and a8:FindFirstChild('HumanoidRootPart')

                if aA.Settings.AutoExit and a9 then
                    local ba = a9.Position
                    local bb = (ba - a5).Magnitude

                    if bb < (aA.Settings.KillerDist or 30) then
                        if a7 then
                            local bc = a3:FindFirstChildOfClass('Humanoid')

                            if bc then
                                local bd = a5 - ba
                                local be = bd.Magnitude > 0.1 and bd.Unit or Vector3.zero

                                bc:Move(Vector3.new(be.X, 0, be.Z))
                                task.wait(0.1 + math.random(2, 5) / 100)
                                bc:Move(Vector3.zero)
                            end
                        end

                        continue
                    end
                end
                if aA.Settings.AutoEnter and not a7 then
                    local ba = C and C:FindFirstChild('Map')

                    if ba then
                        for bb, bc in ipairs(ba:GetChildren())do
                            local bd = bc:FindFirstChild('Main')
                            local be = bd and (bd:FindFirstChildOfClass('ProximityPrompt') or bd:FindFirstChild('Prompt'))

                            if be and be:IsA('ProximityPrompt') and be.Enabled then
                                if (a5 - bd.Position).Magnitude < 11.5 then
                                    be:InputHoldBegin()
                                    task.wait(be.HoldDuration + 0.1)
                                    be:InputHoldEnd()

                                    break
                                end
                            end
                        end
                    end
                end
            end

            aA.State.LoopThread = nil
        end)
    end

    ak:AddToggle({
        Name = 'Auto Enter Generator',
        Callback = function(a4)
            aA.Settings.AutoEnter = a4

            if a4 then
                a3()
            end
        end,
    })
    ak:AddToggle({
        Name = 'Auto Exit (when killer is near)',
        Callback = function(a4)
            aA.Settings.AutoExit = a4

            if a4 then
                a3()
            end
        end,
    })
    ak:AddSlider({
        Name = 'Exit Distance',
        Min = 10,
        Max = 100,
        Default = 30,
        Callback = function(a4)
            aA.Settings.KillerDist = a4
        end,
    })
end

local al = ag:AddTab('Block', 'box')

do
    local am = 'Normal'
    local an = 'Guest1337'
    local ao = {
        Noli = Vector3.new(5, 7, 8),
        Slasher = Vector3.new(5, 7, 8),
        c00lkidd = Vector3.new(5, 7, 5.5),
        ['1x1x1x1'] = Vector3.new(5, 7, 8),
        JohnDoe = Vector3.new(5, 7, 8),
        Sixer = Vector3.new(5, 7, 8),
        Nosferatu = Vector3.new(5, 7, 8),
        Azure = Vector3.new(5, 7, 8),
    }
    local ap = {
        Noli = -1.7,
        Slasher = -2.1,
        c00lkidd = -0.3,
        ['1x1x1x1'] = -2,
        JohnDoe = -2.5,
        Sixer = 0,
        Nosferatu = -2,
    }
    local aq = Vector3.new(4.5, 6, 7.5)
    local ar = Color3.new(1, 0, 0)
    local as, at, au, av, aw = {}, {}, {}, {}, {}
    local ax, ay, az = nil, nil, nil
    local aA, aB = 0.5, 120
    local aC = RaycastParams.new()

    aC.FilterType = Enum.RaycastFilterType.Exclude

    local aD = OverlapParams.new()

    aD.FilterType = Enum.RaycastFilterType.Include

    local aE = CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 0, math.rad(90))
    local aF, aG, aH, aI = false, false, 10, 0
    local aJ, aK, aL = nil, nil, nil
    local aM = 0.55
    local aN = 0.12
    local aO = 0.04
    local aP = 0.25
    local aQ = 4
    local aR = 0.3
    local aS = 14
    local aT = 0.35
    local aU = 0.3
    local aV = 2
    local aW = false
    local aX = {
        Slasher = {
            ['112809109188560'] = true,
            ['102228729296384'] = true,
        },
    }
    local aY = {
        Slasher = {
            'Slash',
            'EnragedSlash',
        },
    }
    local aZ = {}
    local a_, a0 = math.sqrt, math.acos
    local a1 = Vector3.new
    local a2, a3, a4 = Color3.new(1, 0, 0), Color3.new(0, 1, 0), Color3.new(0, 0, 1)
    local a5 = a1(0, 1.5, 0)
    local a6, a7 = nil, 0
    local a8 = {}

    local function a9(ba)
        return ba and tostring(ba):match('%d+')
    end
    local function ba()
        O((an == 'Guest1337') and 'Block' or 'Clone')
    end
    local function bb(bc)
        return bc and (bc:FindFirstChild('HumanoidRootPart') or bc.PrimaryPart or bc:FindFirstChildWhichIsA('BasePart', true))
    end
    local function bc(bd)
        local be = {}
        local bf = {}
        local bg = u:FindFirstChild('Killers')

        bg = bg and bg:FindFirstChild(bd)

        if bg then
            bf[#bf + 1] = bg
        end

        local bh = u:FindFirstChild('Skins')

        bh = bh and bh:FindFirstChild('Killers')
        bh = bh and bh:FindFirstChild(bd)

        if bh then
            for bi, bj in ipairs(bh:GetChildren())do
                bf[#bf + 1] = bj
            end
        end

        for bi, bj in ipairs(bf)do
            local bk = bj:FindFirstChild('Config') or bj:FindFirstChildWhichIsA('ModuleScript')

            if bk then
                local bl, bm = pcall(require, bk)

                if bl and type(bm) == 'table' and type(bm.Animations) == 'table' then
                    for bn, bo in ipairs(aY[bd])do
                        local bp = bm.Animations[bo]

                        if type(bp) == 'string' and bp:match('%d+') then
                            be[bp:match('%d+')] = true
                        elseif type(bp) == 'table' then
                            for bq, br in pairs(bp)do
                                local bs = type(br) == 'string' and br:match('%d+')

                                if bs then
                                    be[bs] = true
                                end
                            end
                        end
                    end
                end
            end
        end

        return be
    end
    local function bd(be)
        if aG or not be or not be.Parent then
            return
        end

        local bf = r.Character

        if not bf then
            return
        end

        local bg = bf:FindFirstChild('HumanoidRootPart')
        local bh = bf:FindFirstChildOfClass('Humanoid')
        local bi = bb(be)

        if not (bg and bh and bi) then
            return
        end

        aG = true

        local bj = bh.WalkSpeed
        local bk = bh.JumpPower
        local bl = bh.PlatformStand
        local bm = bh.AutoRotate

        bh.WalkSpeed = 0
        bh.JumpPower = 0
        bh.PlatformStand = false
        bh.AutoRotate = false

        local bn = Instance.new('BodyVelocity')

        bn.MaxForce = a1(1e5, 0, 1e5)
        bn.Velocity = Vector3.zero
        bn.Parent = bg

        local bo

        bo = f.Heartbeat:Connect(function()
            if not aG or not (bf and bf.Parent and be and be.Parent) then
                if bo then
                    bo:Disconnect()

                    bo = nil
                end
                if bn and bn.Parent then
                    bn:Destroy()
                end
                if bh and bh.Parent then
                    bh.WalkSpeed = bj
                    bh.JumpPower = bk
                    bh.PlatformStand = bl
                    bh.AutoRotate = bm
                end

                aG = false

                return
            end

            bi = bb(be)

            if not bi then
                aG = false

                return
            end

            local bp, bq = bg.Position, bi.Position
            local br, bs = bq.X - bp.X, bq.Z - bp.Z
            local bt = br * br + bs * bs

            if bt > 0.0001 then
                local bu = math.sqrt(bt)

                bn.Velocity = a1(br / bu * aH, 0, bs / bu * aH)
                bg.CFrame = CFrame.lookAt(bp, a1(bq.X, bp.Y, bq.Z))
            else
                bn.Velocity = Vector3.zero
            end
            if (bq - bp).Magnitude <= 2 then
                aG = false
            end
        end)

        task.delay(0.4, function()
            aG = false
        end)
    end
    local function be()
        local bf = M()

        aL = bf and bf:FindFirstChildOfClass('Animator') or nil
    end
    local function bf()
        if aJ then
            aJ:Disconnect()

            aJ = nil
        end
        if aK then
            aK:Disconnect()

            aK = nil
        end
        if not aF then
            return
        end

        local function bg(bh)
            if not aF or aG then
                return
            end

            local bi = bh.Animation and bh.Animation.AnimationId:match('%d+')

            if bi and J.GuestBlockAnim[bi] then
                local bj = ad({Folder = A})

                if bj then
                    task.spawn(function()
                        if aI > 0 then
                            task.wait(aI)
                        end

                        bd(bj)
                    end)
                end
            end
        end
        local function bh(bi)
            if aK then
                aK:Disconnect()

                aK = nil
            end
            if bi then
                aK = bi.AnimationPlayed:Connect(bg)
            end
        end

        aJ = f.RenderStepped:Connect(function()
            if not aF then
                return
            end
            if not aL or not aL:IsDescendantOf(b) then
                be()
                bh(aL)
            end
        end)

        if not aL or not aL:IsDescendantOf(b) then
            be()
        end

        bh(aL)
    end
    local function bg(bh)
        return D.OverrideHitboxSizes and aq or (ao[bh] or aq)
    end
    local function bh()
        for bi, bj in pairs(av)do
            bj:SetAttribute('BaseSize', bg(bi.Name))
        end
    end
    local function bi(bj)
        local bk = Instance.new('Part')

        bk.Name = 'ForsakenWallTracer'
        bk.Anchored, bk.CanCollide, bk.Massless, bk.CastShadow = true, false, true, false
        bk.Material = Enum.Material.Neon
        bk.Color = Color3.new(0, 1, 0)
        bk.Transparency = 1
        bk.Size = Vector3.new(0.05, 0.05, 1)
        bk.Parent = b:FindFirstChild('Camera') or b

        return bk
    end
    local function bj(bk, bl)
        if not bl then
            return nil
        end

        local bm = bk:FindFirstChild('ForsakenAttackHitbox')

        if bm then
            bm:Destroy()
        end

        local bn = bg(bk.Name)
        local bo = Instance.new('Part')

        bo.Name = 'ForsakenAttackHitbox'
        bo.CanCollide, bo.Massless, bo.Anchored = false, true, true
        bo.Material = Enum.Material.ForceField
        bo.CastShadow, bo.Transparency = false, 1
        bo.Size = bn

        bo:SetAttribute('BaseSize', bn)

        local bp = Instance.new('Highlight')

        bp.Name = 'HitboxHighlight'
        bp.FillTransparency, bp.OutlineColor, bp.OutlineTransparency = 1, ar, 0
        bp.Parent = bo
        bo.Parent = bk
        av[bk] = bo

        return bo
    end
    local function bk(bl)
        if av[bl] then
            av[bl]:Destroy()

            av[bl] = nil
        end
        if aw[bl] and aw[bl].Tracer then
            aw[bl].Tracer:Destroy()
        end

        aw[bl] = nil
    end
    local function bl(bm)
        bm.blocked = true

        local bn = (D.GlobalDelay or 0) / 1000

        if bn > 0 then
            task.delay(bn, ba)
        else
            ba()
        end
    end
    local function bm(bn)
        local bo = {bn}
        local bp = b.CurrentCamera

        if bp then
            bo[#bo + 1] = bp
        end
        if A then
            for bq, br in ipairs(A:GetChildren())do
                bo[#bo + 1] = br
            end
        end

        for bq, br in ipairs(c:GetPlayers())do
            if br ~= r and br.Character then
                bo[#bo + 1] = br.Character
            end
        end

        aC.FilterDescendantsInstances = bo
    end
    local function bn(bo, bp)
        local bq = bo.Position + a5
        local br = (bp.Position + a5) - bq

        if br.X * br.X + br.Y * br.Y + br.Z * br.Z < 0.01 then
            return false
        end

        local bs = b:Raycast(bq, br, aC)

        return (bs and bs.Instance and bs.Instance.CanCollide == true and bs.Instance.Transparency < 0.8) or false
    end
    local function bo(bp, bq, br)
        local bs = a_(bq * bq + br * br)

        if bs < 1e-4 then
            return nil
        end

        local bt = a_(bp.X * bp.X + bp.Z * bp.Z)

        if bt < 1e-4 then
            return nil
        end

        return (bp.X * bq + bp.Z * br) / (bt * bs)
    end
    local function bp(bq, br, bs)
        if not br then
            return true
        end
        if br >= bs then
            return true
        end
        if not bq then
            return false
        end

        local bt = bq.AngVelSmooth or 0

        if bt < aV or (bq.DotRateSmooth or 0) <= 0 then
            return false
        end

        local bu = function(bu)
            return bu > 1 and 1 or (bu < -1 and -1 or bu)
        end
        local bv = a0(bu(br)) - a0(bu(bs))

        if bv <= 0 then
            return true
        end

        return bv / bt <= aU
    end
    local function bq(br)
        return {
            LastPosition = nil,
            LastLookX = nil,
            LastLookZ = nil,
            LastDotVal = nil,
            CurrentSpeed = 0,
            AngVelSmooth = 0,
            DotRateSmooth = 0,
            SpinUntil = 0,
            IsSpinning = false,
            ZOffset = ap[br.Name] or 0,
            WallCheckedAt = 0,
            IsWalled = false,
            Tracer = nil,
            Animators = nil,
            AnimatorsAt = 0,
            LastAnimTrack = nil,
            LastAnimTime = 0,
        }
    end
    local function br(bs)
        if a6 ~= bs then
            a6 = bs
            aD.FilterDescendantsInstances = {bs}
        end
    end
    local function bs(bt, bu, bv, bw, bx, by, bz, bA, bB)
        if not bt then
            local bC = D.AutoBlocStuds or 12

            if D.AntiSpin and by then
                bC = bC + (bu and bu.CurrentSpeed or 0) * 0.15 + 3
            end
            if bv * bv + bw * bw > bC * bC then
                return false
            end
            if D.WallCheck and bz then
                return false
            end

            return bB
        end

        return bA and bB and not (D.WallCheck and bz)
    end
    local function bt(bu)
        local bv = au[bu]

        if not bv or bv.blocked then
            return
        end

        local bw = r.Character
        local bx = bw and bw:FindFirstChild('HumanoidRootPart')
        local by = bu:FindFirstChild('HumanoidRootPart')

        if not (bx and by) then
            return
        end

        local bz = aw[bu]
        local bA = by.CFrame.LookVector
        local bB = bx.Position.X - by.Position.X
        local bC = bx.Position.Z - by.Position.Z
        local bD = bo(bA, bB, bC)
        local bE = bz and bz.IsSpinning or false
        local bF = (am == 'Anti Bait')
        local bG, bH = false, true

        if bF then
            local bI = av[bu]

            if not bI then
                return
            end

            br(bw)

            bG = #b:GetPartsInPart(bI, aD) > 0

            if (D.FacingCheck or D.VisFacing) and not (D.AntiSpin and bE) then
                bH = bp(bz, bD, 0.2)
            end
        elseif D.NormalFaceCheck then
            bH = bp(bz, bD, (D.AntiSpin and bE) and -0.2 or 0.05)
        end

        local bI = D.WallCheck and bn(by, bx) or false

        if bs(bF, bz, bB, bC, bD, bE, bI, bG, bH) then
            bl(bv)
        end
    end
    local function bu(bv)
        if not D.AutoBlockm1c then
            return
        end

        local bw = tick()
        local bx = au[bv]

        if bx and (bw - bx.createdAt) < aN then
            bx.endTime = bw + aM

            return
        end

        au[bv] = {
            createdAt = bw,
            endTime = bw + aM,
            blocked = false,
        }
    end
    local function bv(bw)
        if not bw or not bw.IsPlaying then
            return
        end

        local bx = a9(bw.SoundId)

        if not bx or not J.AutoBlockTriggerSounds[bx] then
            return
        end

        local by = bw:FindFirstAncestorOfClass('Model')

        if not (by and by.Parent and by.Parent.Name == 'Killers') then
            return
        end

        local bz = aX[by.Name]

        if bz and bz[bx] then
            if not (aW and bx == '112809109188560') then
                return
            end
        end
        if not D.AutoBlockm1c then
            return
        end

        bu(by)
        pcall(bt, by)
    end
    local function bw(bx, by, bz)
        local bA = aZ[bx.Name]

        if not bA then
            return
        end

        local bB = by.Animators

        if not bB or bz - by.AnimatorsAt > 1 then
            bB = {}

            for bC, bD in ipairs(bx:GetDescendants())do
                if bD:IsA('Animator') then
                    bB[#bB + 1] = bD
                end
            end

            by.Animators, by.AnimatorsAt = bB, bz
        end

        for bC = 1, #bB do
            local bD = bB[bC]:GetPlayingAnimationTracks()

            for bE = 1, #bD do
                local bF = bD[bE]
                local bG = bF.Animation

                if bG and bF.TimePosition <= 0.2 then
                    local bH = a9(bG.AnimationId)

                    if bH and bA[bH] then
                        if by.LastAnimTrack ~= bF or bz - by.LastAnimTime > aN then
                            by.LastAnimTrack, by.LastAnimTime = bF, bz

                            if D.AutoBlockm1c then
                                bu(bx)
                                pcall(bt, bx)
                            end
                        end
                    end
                end
            end
        end
    end
    local function bx()
        local by = tick()
        local bz = by - (az or by)

        if bz <= 0 then
            bz = 1 / 60
        end

        az = by

        local bA = r.Character
        local bB = bA and bA:FindFirstChild('HumanoidRootPart')

        if not bB or not A then
            return
        end

        br(bA)

        if a6 ~= bA or by - a7 >= aP then
            a7 = by

            bm(bA)
        end
        if D.VisualizeRadius then
            if not ay then
                ay = Instance.new('Part')
                ay.Shape, ay.Material = Enum.PartType.Cylinder, Enum.Material.Neon
                ay.Color, ay.Transparency = a2, 0.8
                ay.Anchored, ay.CanCollide, ay.CastShadow = true, false, false
                ay.Parent = b
            end

            local bC = D.AutoBlocStuds or 12

            ay.Size = a1(0.1, bC * 2, bC * 2)
            ay.CFrame = bB.CFrame * aE
        elseif ay then
            ay:Destroy()

            ay = nil
        end

        local bC = D.AntiSpin
        local bD = D.VisAntiSpin
        local bE = bC or bD
        local bF = D.VisWallCheck
        local bG = D.WallCheck
        local bH = D.FacingCheck or D.VisFacing
        local bI = D.VisFacing
        local bJ = D.SpeedPredict
        local bK = D.SpeedPredictMultiplier or 0.15
        local bL = D.NormalFaceCheck
        local bM = (am == 'Anti Bait')
        local bN = a8

        for bO = 1, #bN do
            local bP = bN[bO]
            local bQ = bP:FindFirstChild('HumanoidRootPart')

            if not bQ then
                continue
            end

            local bR = aw[bP]

            if not bR then
                bR = bq(bP)
                aw[bP] = bR
            end
            if aY[bP.Name] then
                bw(bP, bR, by)
            end

            local bS = bQ.Position
            local bT = bR.LastPosition

            if bT then
                local bU, bV = bS.X - bT.X, bS.Z - bT.Z
                local bW = a_(bU * bU + bV * bV) / bz

                if bW > aB then
                    bW = bR.CurrentSpeed
                end

                bR.CurrentSpeed = bR.CurrentSpeed * (1 - aA) + bW * aA
            end

            bR.LastPosition = bS

            local bU = bQ.CFrame.LookVector
            local bV, bW = bU.X, bU.Z
            local bX, bY = bR.LastLookX, bR.LastLookZ

            if bX then
                local bZ = a_(bV * bV + bW * bW)
                local b_ = a_(bX * bX + bY * bY)

                if bZ > 1e-4 and b_ > 1e-4 then
                    local b0, b1 = bV / bZ, bW / bZ
                    local b2, b3 = bX / b_, bY / b_
                    local b4 = b0 * b2 + b1 * b3

                    if b4 > 1 then
                        b4 = 1
                    elseif b4 < -1 then
                        b4 = -1
                    end

                    local b5 = a0(b4) / bz

                    if b3 * b0 - b2 * b1 < 0 then
                        b5 = -b5
                    end
                    if bE and (b5 >= aQ or b5 <= -aQ) then
                        bR.SpinUntil = by + aR
                    end
                    if b5 > aS then
                        b5 = aS
                    elseif b5 < -aS then
                        b5 = -aS
                    end

                    local b6 = b5 < 0 and -b5 or b5

                    bR.AngVelSmooth = bR.AngVelSmooth * (1 - aT) + b6 * aT
                end
            end

            bR.LastLookX, bR.LastLookZ = bV, bW

            local bZ = (bE and by < bR.SpinUntil) or false

            bR.IsSpinning = bZ

            local b_ = bB.Position.X - bS.X
            local b0 = bB.Position.Z - bS.Z
            local b1 = bo(bU, b_, b0)

            if b1 and bR.LastDotVal then
                local b2 = (b1 - bR.LastDotVal) / bz

                if b2 > 30 then
                    b2 = 30
                elseif b2 < -30 then
                    b2 = -30
                end

                bR.DotRateSmooth = bR.DotRateSmooth * (1 - aT) + b2 * aT
            elseif not b1 then
                bR.DotRateSmooth = 0
            end

            bR.LastDotVal = b1

            local b2 = au[bP]
            local b3 = false

            if bG or bF then
                if bF or (b2 and not b2.blocked) then
                    if by - bR.WallCheckedAt >= aO then
                        bR.WallCheckedAt = by
                        bR.IsWalled = bn(bQ, bB)
                    end

                    b3 = bR.IsWalled
                end

                local b4 = bR.Tracer

                if bF then
                    if not b4 then
                        b4 = bi(bP)
                        bR.Tracer = b4
                    end

                    local b5 = bB.Position + a5
                    local b6 = bS + a5
                    local b7 = (b6 - b5).Magnitude

                    b4.Size = a1(0.05, 0.05, b7)
                    b4.CFrame = CFrame.lookAt(b5, b6) * CFrame.new(0, 0, -b7 * 0.5)
                    b4.Color = b3 and a2 or a3
                    b4.Transparency = 0
                elseif b4 then
                    b4.Transparency = 1
                end
            elseif bR.Tracer then
                bR.Tracer.Transparency = 1
            end

            local b4, b5 = false, true
            local b6 = bM and av[bP] or nil

            if b6 then
                local b7 = b6:GetAttribute('BaseSize') or aq
                local b8, b9 = b7.X, b7.Z

                if bJ then
                    b9 = b9 + bR.CurrentSpeed * bK
                end

                local ca

                if bC and bZ then
                    b8, b9 = b8 + 12, b9 + 4
                    ca = bR.ZOffset * 0.2 + b9 * 0.15
                    b5 = true
                else
                    ca = bR.ZOffset + b9 * 0.5

                    if bH and not bp(bR, b1, 0.2) then
                        b5 = false
                    end
                end

                b6.Size = a1(b8, b7.Y, b9)
                b6.CFrame = CFrame.lookAt(bS + bU * ca, bS + bU * (ca + 1))

                local cb = b6:FindFirstChild('HitboxHighlight')

                if cb then
                    cb.OutlineColor = (bD and bZ) and a4 or ((bI and b5) and a3 or ar)
                end
                if b2 and not b2.blocked then
                    b4 = #b:GetPartsInPart(b6, aD) > 0
                end

                b6.Transparency, b6.Color = 0.5, b4 and a3 or ar
            end
            if b2 then
                if by > b2.endTime then
                    au[bP] = nil
                elseif not b2.blocked then
                    local b7 = true

                    if not bM then
                        if bL then
                            b7 = bp(bR, b1, (bC and bZ) and -0.2 or 0.05)
                        end
                    else
                        b7 = b5
                    end
                    if bs(bM, bR, b_, b0, b1, bZ, b3, b4, b7) then
                        bl(b2)
                    end
                end
            end
        end
    end
    local function by(bz)
        task.spawn(function()
            if aY[bz.Name] then
                aZ[bz.Name] = bc(bz.Name)
            end

            local bA = bz:WaitForChild('HumanoidRootPart', 5)

            if not bA then
                return
            end
            if am == 'Anti Bait' then
                bj(bz, bA)
            end
        end)
    end

    o.sounds.on(bv)

    local function bz()
        o.disconnectAll(as)
        table.clear(au)

        for bA in pairs(aw)do
            bk(bA)
        end

        table.clear(av)
        table.clear(aw)
        table.clear(a8)
        table.clear(aZ)

        if ax then
            ax:Disconnect()

            ax = nil
        end
        if ay then
            ay:Destroy()

            ay = nil
        end
        if not D.AutoBlockm1c then
            return
        end

        a6 = nil
        a7 = 0
        ax = f.Heartbeat:Connect(bx)

        if A then
            for bA, bB in ipairs(A:GetChildren())do
                a8[#a8 + 1] = bB

                by(bB)
            end

            table.insert(as, A.ChildAdded:Connect(function(bA)
                a8[#a8 + 1] = bA

                by(bA)
            end))
            table.insert(as, A.ChildRemoved:Connect(function(bA)
                for bB = #a8, 1, -1 do
                    if a8[bB] == bA then
                        table.remove(a8, bB)

                        break
                    end
                end

                au[bA] = nil

                bk(bA)
            end))
        end
    end

    local bA = al:AddDropdown({
        Name = 'Block Mode',
        Description = 'Normal (radius); Anti Bait (hitbox)',
        Options = {
            'Normal',
            'Anti Bait',
        },
        Default = am,
        Callback = function(bA)
            am = bA

            bz()
        end,
    })
    local bB = al:AddDropdown({
        Name = 'Auto Block Character',
        Options = {
            'Guest1337',
            '007n7',
        },
        Default = 'Guest1337',
        Callback = function(bB)
            an = bB
        end,
    })
    local bC
    local bD = {
        mobileButtonCreated = false,
        screenGui = nil,
        MobileButton = nil,
    }

    function createMobileAutoBlockButton()
        if bD.mobileButtonCreated then
            return
        end

        local bE = Q({
            name = 'MobileAutoBlock',
            text = D.AutoBlockm1c and 'BLOCK ON' or 'BLOCK OFF',
            position = UDim2.new(0.8, 0, 0.8, 0),
            backgroundColor3 = Color3.fromRGB(30, 30, 30),
            borderColor3 = Color3.fromRGB(255, 0, 0),
            onClick = function(bE)
                D.AutoBlockm1c = not D.AutoBlockm1c

                bz()

                bE.Text = D.AutoBlockm1c and 'BLOCK ON' or 'BLOCK OFF'

                if bC then
                    bC:SetState(D.AutoBlockm1c)
                end
            end,
            onClose = function()
                bD.mobileButtonCreated = false

                if bD.screenGui then
                    bD.screenGui:Destroy()

                    bD.screenGui = nil
                end
            end,
        })

        if bE then
            bD.screenGui, bD.MobileButton, bD.mobileButtonCreated = bE.gui, bE.button, true
        end
    end

    bC = al:AddToggle({
        Name = 'Auto block',
        Description = 'Auto block when killer attacks',
        Default = D.AutoBlockm1c,
        Callback = function(bE)
            D.AutoBlockm1c = bE

            bz()

            if pcall(function()
                return k.TouchEnabled
            end) then
                if bE and not bD.mobileButtonCreated then
                    createMobileAutoBlockButton()
                elseif bD.mobileButtonCreated and bD.MobileButton then
                    bD.MobileButton.Text = bE and 'BLOCK ON' or 'BLOCK OFF'
                end
            end
        end,
    })

    local bE = al:AddKeybind({
        Name = 'Auto Block Keybind',
        Callback = function()
            if bC then
                bC:Toggle()
            end
        end,
    })
    local bF = al:AddToggle({
        Name = 'Visualize Auto Block Radius',
        Default = D.VisualizeRadius,
        Callback = function(bF)
            D.VisualizeRadius = bF
        end,
    })
    local bG = al:AddSlider({
        Name = 'Auto block Radius (studs)',
        Min = 5,
        Max = 20,
        Default = D.AutoBlocStuds or 12,
        Callback = function(bG)
            D.AutoBlocStuds = bG

            if ay then
                ay.Size = Vector3.new(0.1, bG * 2, bG * 2)
            end
        end,
    })
    local bH = al:AddToggle({
        Name = 'Normal Mode Face Check',
        Default = D.NormalFaceCheck,
        Callback = function(bH)
            D.NormalFaceCheck = bH
        end,
    })
    local bI = al:AddSlider({
        Name = 'Global Auto Block Delay (ms)',
        Min = 0,
        Max = 200,
        Default = D.GlobalDelay or 0,
        Callback = function(bI)
            D.GlobalDelay = bI
        end,
    })

    function FAKEblock_FUNC()
        local bJ = r.Character or r.CharacterAdded:Wait()
        local bK = 'rbxassetid://72722244508749'

        if bJ.Name == 'Guest1337' and bJ:GetAttribute('SkinNameDisplay') and bJ:GetAttribute('SkinNameDisplay') ~= '' then
            local bL = bJ:GetAttribute('SkinNameDisplay')
            local bM = u and u:FindFirstChild('Skins') and u.Skins:FindFirstChild('Survivors') and u.Skins.Survivors:FindFirstChild('Guest1337')

            if bM then
                for bN, bO in pairs(bM:GetChildren())do
                    if bO:FindFirstChild('Config') then
                        local bP, bQ = pcall(require, bO.Config)

                        if bP and bQ and bQ.DisplayName == bL and bQ.Animations and bQ.Animations.Block then
                            bK = bQ.Animations.Block

                            break
                        end
                    end
                end
            end
        end

        local bL = bJ:WaitForChild('Humanoid'):WaitForChild('Animator')
        local bM = Instance.new('Animation')

        bM.AnimationId = bK

        local bN = bL:LoadAnimation(bM)

        if bN then
            bN:Play()
        end
    end

    local bJ = al:AddButton({
        Name = 'Fake Block',
        Callback = FAKEblock_FUNC,
    })
    local bK = al:AddKeybind({
        Name = 'Fake Block Keybind',
        Callback = FAKEblock_FUNC,
    })
    local bL, bM = false, nil

    function createMobileFakeBlockButton()
        if bL then
            return
        end

        local bN = Q({
            name = 'MobileFakeBlock',
            text = 'BLOCK',
            position = UDim2.new(0.8, 0, 0.6, 0),
            backgroundColor3 = Color3.fromRGB(30, 30, 30),
            borderColor3 = Color3.fromRGB(255, 120, 0),
            onClick = FAKEblock_FUNC,
            onClose = function()
                bL = false
                bM = nil
                D.MobileFakeBlockEnabled = false
            end,
        })

        if bN then
            bM, bL = bN.button, true
        end
    end

    local bN = al:AddToggle({
        Name = 'Mobile Fake Block Button',
        Default = D.MobileFakeBlockEnabled,
        Callback = function(bN)
            D.MobileFakeBlockEnabled = bN

            if bN and k.TouchEnabled then
                createMobileFakeBlockButton()
            elseif bM and bM.Parent then
                bM.Text = 'BLOCK'
            end
        end,
    })

    al:AddList{
        Name = 'Main Settings',
        Elems = {
            bA,
            bB,
            bC,
            bE,
            bF,
            bG,
            bH,
            bI,
            bJ,
            bK,
            bN,
        },
    }

    local bO = {}

    for bP, bQ in ipairs({
        {
            'Speed Predict (Z-Expansion)',
            'SpeedPredict',
        },
        {
            'Wall Check',
            'WallCheck',
        },
        {
            'Vis Wall Check',
            'VisWallCheck',
        },
        {
            'Facing Check',
            'FacingCheck',
        },
        {
            'Vis Facing Check',
            'VisFacing',
        },
        {
            'Anti Spin',
            'AntiSpin',
        },
        {
            'Vis Anti Spin',
            'VisAntiSpin',
        },
    })do
        bO[bP] = al:AddToggle({
            Name = bQ[1],
            Default = D[bQ[2] ],
            Callback = function(bR)
                D[bQ[2] ] = bR
            end,
        })
    end

    local bP = al:AddSlider({
        Name = 'Speed Predict Multiplier',
        Min = 0.1,
        Max = 2,
        Default = D.SpeedPredictMultiplier,
        Callback = function(bP)
            D.SpeedPredictMultiplier = bP
        end,
    })

    al:AddList{
        Name = 'Anti Bait Protection',
        Elems = {
            bO[1],
            bP,
            bO[2],
            bO[3],
            bO[4],
            bO[5],
            bO[6],
            bO[7],
        },
    }

    local bQ = al:AddToggle({
        Name = 'Override Default Sizes',
        Callback = function(bQ)
            D.OverrideHitboxSizes = bQ

            bh()
        end,
    })
    local bR = al:AddColorPicker({
        Name = 'Outline Color',
        Default = ar,
        Callback = function(bR)
            ar = bR

            for bS, bT in pairs(av)do
                local bU = bT:FindFirstChild('HitboxHighlight')

                if bU then
                    bU.OutlineColor = bR
                end
            end
        end,
    })
    local bS = al:AddSlider({
        Name = 'Width (X) - Global',
        Min = 1,
        Max = 20,
        Default = aq.X,
        Callback = function(bS)
            aq = Vector3.new(bS, aq.Y, aq.Z)

            if D.OverrideHitboxSizes then
                bh()
            end
        end,
    })
    local bT = al:AddSlider({
        Name = 'Height (Y) - Global',
        Min = 1,
        Max = 20,
        Default = aq.Y,
        Callback = function(bT)
            aq = Vector3.new(aq.X, bT, aq.Z)

            if D.OverrideHitboxSizes then
                bh()
            end
        end,
    })
    local bU = al:AddSlider({
        Name = 'Length (Z) - Global',
        Min = 1,
        Max = 20,
        Default = aq.Z,
        Callback = function(bU)
            aq = Vector3.new(aq.X, aq.Y, bU)

            if D.OverrideHitboxSizes then
                bh()
            end
        end,
    })

    al:AddList{
        Name = 'HitBox Settings',
        Elems = {
            bQ,
            bR,
            bS,
            bT,
            bU,
        },
    }

    local bV = al:AddToggle({
        Name = 'Hitbox Dragging Tech',
        CurrentValue = aF,
        Callback = function(bV)
            aF = bV

            if bV then
                bf()

                HDT_CharAddedConn = r.CharacterAdded:Connect(function()
                    task.wait(0.5)
                    bf()
                end)
            else
                if aJ then
                    aJ:Disconnect()

                    aJ = nil
                end
                if HDT_CharAddedConn then
                    HDT_CharAddedConn:Disconnect()

                    HDT_CharAddedConn = nil
                end

                aG = false
            end
        end,
    })
    local bW = al:AddSlider({
        Name = 'Dragging Speed',
        Min = 5,
        Max = 20,
        Default = aH,
        Callback = function(bW)
            aH = bW
        end,
    })
    local bX = al:AddSlider({
        Name = 'Start Delay (Seconds)',
        Min = 0,
        Max = 2,
        Default = aI,
        Callback = function(bX)
            aI = bX
        end,
    })

    al:AddList{
        Name = 'Hitbox Dragging',
        Elems = {bV, bW, bX},
    }

    local bY = false

    local function bZ()
        local b_ = r.Character
        local b0 = b_ and b_:FindFirstChildOfClass('Humanoid')
        local b1 = b0 and b0:FindFirstChildOfClass('Animator')

        if not b1 then
            return false
        end

        for b2, b3 in ipairs(b1:GetPlayingAnimationTracks())do
            local b4 = b3.Animation
            local b5 = b4 and b4.AnimationId:match('%d+$')

            if b5 and J.GuestPunchAnim[b5] then
                return true
            end
        end

        return false
    end
    local function b_()
        local b0 = L()

        if not b0 or not A then
            return false
        end

        for b1, b2 in ipairs(o.Roster.killers())do
            local b3 = b2:FindFirstChild('HumanoidRootPart')

            if b3 and (b3.Position - b0.Position).Magnitude < (D.AutoPunchStuds or 15) then
                return true
            end
        end

        return false
    end
    local function b0()
        O('Punch')
        task.spawn(function()
            W('Punch', D.AutoPunch_method)
            task.wait(0.45)
            V('Punch')
        end)
    end

    function ManageCombatLoop()
        if not D.AutoParry and not D.AnimCheck then
            bY = false

            V('Punch')

            return
        end
        if bY then
            return
        end

        bY = true

        task.spawn(function()
            local b1, b2, b3

            while bY and (D.AutoParry or D.AnimCheck) do
                local b4 = r.Character

                if not (b1 and b1.Parent) then
                    local b5 = r.PlayerGui:FindFirstChild('MainUI')
                    local b6 = b5 and b5:FindFirstChild('AbilityContainer')

                    b1 = b6 and b6:FindFirstChild('Punch')
                    b2 = b1 and b1:FindFirstChild('AbilityName')
                    b3 = b1 and b1:FindFirstChild('CooldownTime')
                end
                if b4 and b1 and b2 then
                    if D.AnimCheck then
                        if bZ() then
                            task.spawn(function()
                                W('Punch', D.AutoPunch_method)
                                task.wait(0.45)
                                V('Punch')
                            end)
                            task.wait(0.45)
                        end
                    end
                    if D.AutoParry then
                        if b3 and b3.Text == '' then
                            local b5 = b2:FindFirstChildOfClass('UIStroke')

                            if b5 and b_() then
                                task.spawn(function()
                                    if D.PunchDelay and D.PunchDelay > 0 then
                                        task.wait(D.PunchDelay / 1000)
                                    end
                                    if bY and D.AutoParry and b_() then
                                        b0()
                                    end
                                end)
                                task.wait(0.5)
                            end
                        end
                    end
                end

                task.wait(0.05)
            end

            bY = false
        end)
    end

    local b1 = al:AddDropdown({
        Name = 'Aim method',
        Options = {
            'HumanoidRoot Lock',
            'HumanoidRoot Lock + Camera Lock',
        },
        Default = D.AutoPunch_method,
        Callback = function(b1)
            D.AutoPunch_method = b1
        end,
    })
    local b2 = al:AddToggle({
        Name = 'Auto Parry',
        Callback = function(b2)
            D.AutoParry = b2

            ManageCombatLoop()
        end,
    })
    local b3 = al:AddToggle({
        Name = 'Aim On Punch',
        Description = 'Aim activates only when you punch manually',
        Callback = function(b3)
            D.AnimCheck = b3

            ManageCombatLoop()
        end,
    })
    local b4
    local b5

    local function b6(b7)
        if b4 then
            b4:Disconnect()

            b4 = nil
        end
        if not D.SuperPunch or not b7 or b7.Name ~= 'Guest1337' then
            return
        end

        local b8 = b7:WaitForChild('Humanoid', 5)
        local b9 = b8 and (b8:FindFirstChildOfClass('Animator') or b8:WaitForChild('Animator', 3))

        if not b9 then
            return
        end

        b4 = b9.AnimationPlayed:Connect(function(ca)
            local cb = ca.Animation
            local cc = cb and cb.AnimationId:match('%d+$')

            if not cc or not J.GuestPunchAnim[cc] then
                return
            end

            task.delay(0.62, function()
                if not D.SuperPunch or r.Character ~= b7 then
                    return
                end

                local cd = b7:FindFirstChild('HumanoidRootPart')
                local ce = cd and (cd:FindFirstChild('RootAttachment') or cd:FindFirstChildWhichIsA('Attachment'))

                if not cd or not ce then
                    return
                end

                local cf = Instance.new('LinearVelocity')

                cf.Name = 'CursedsakenSuperPunch'
                cf.Attachment0 = ce
                cf.RelativeTo = Enum.ActuatorRelativeTo.World
                cf.VelocityConstraintMode = Enum.VelocityConstraintMode.Plane
                cf.PrimaryTangentAxis = Vector3.xAxis
                cf.SecondaryTangentAxis = Vector3.zAxis
                cf.MaxForce = math.huge

                local cg = os.clock() + 0.22

                cf.Parent = cd

                while cf.Parent and os.clock() < cg do
                    local ch = cd.CFrame.LookVector

                    cf.PlaneVelocity = Vector2.new(ch.X, ch.Z) * 100

                    f.Heartbeat:Wait()
                end

                if cf then
                    cf:Destroy()
                end
            end)
        end)
    end

    local b7 = al:AddToggle({
        Name = 'Super Punch',
        Description = 'Fixed medium forward lunge during Guest punch',
        Default = D.SuperPunch,
        Callback = function(b7)
            D.SuperPunch = b7

            if b4 then
                b4:Disconnect()

                b4 = nil
            end
            if b5 then
                b5:Disconnect()

                b5 = nil
            end
            if b7 then
                b6(r.Character)

                b5 = r.CharacterAdded:Connect(function(b8)
                    task.wait(0.5)
                    b6(b8)
                end)
            end
        end,
    })
    local b8 = al:AddSlider({
        Name = 'Auto Parry Studs',
        Min = 5,
        Max = 20,
        Default = D.AutoPunchStuds,
        Callback = function(b8)
            D.AutoPunchStuds = b8
        end,
    })
    local b9 = al:AddSlider({
        Name = 'Parry Delay (ms)',
        Min = 0,
        Max = 1000,
        Callback = function(b9)
            D.PunchDelay = b9
        end,
    })

    al:AddList{
        Name = 'Auto Parry',
        Elems = {
            b1,
            b2,
            b3,
            b7,
            b8,
            b9,
        },
    }

    local ca, cb, cc = false, nil, nil
    local cd, ce = nil, nil

    local function cf(cg)
        cd = cg:WaitForChild('Humanoid')
        ce = cg:WaitForChild('HumanoidRootPart')
    end
    local function cg()
        if not ce or not A then
            return nil
        end

        local ch, ci = math.huge, nil

        for cj, ck in ipairs(o.Roster.killers())do
            local cl = ck:FindFirstChild('HumanoidRootPart')

            if cl then
                local cm = (cl.Position - ce.Position).Magnitude

                if cm < ch then
                    ch, ci = cm, cl
                end
            end
        end

        return ci
    end
    local function ch()
        if not r.Character or not cd or not ce then
            return
        end
        if r.Character:FindFirstChild('SpeedMultipliers') and r.Character.SpeedMultipliers:FindFirstChild('Guest1337Charge') then
            ca = true

            if D.ChargeControl or D.ChargeAim then
                f:UnbindFromRenderStep('GuestCharging')
            end

            local ci = false

            if D.ChargeAim then
                local cj = cg()

                if cj then
                    cd.AutoRotate = true

                    local ck = Vector3.new(cj.Position.X, ce.Position.Y, cj.Position.Z)

                    ce.CFrame = CFrame.new(ce.Position, ck)

                    local cl = ck - ce.Position

                    if cl.Magnitude > 0.05 then
                        cd:Move(cl.Unit)
                    end

                    ci = true
                end
            end
            if not ci and D.ChargeControl then
                cd.AutoRotate = true

                local cj = workspace.CurrentCamera and workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, -1)
                local ck = Vector3.new(cj.X, 0, cj.Z)

                ck = ck.Magnitude > 0 and ck.Unit or ce.CFrame.LookVector

                cd:Move(cd.MoveDirection.Magnitude > 0 and cd.MoveDirection or ck)

                ci = true
            end
            if not ci then
                cd.AutoRotate = true
            end
        else
            if ca then
                ca = false

                if cd then
                    cd.AutoRotate = true

                    cd:Move(Vector3.zero)
                end
            end
        end
    end
    local function ci()
        if D.ChargeControl or D.ChargeAim then
            if r.Character then
                cf(r.Character)
            end
            if not cc then
                cc = r.CharacterAdded:Connect(cf)
            end
            if not cb then
                cb = f.RenderStepped:Connect(ch)
            end
        else
            if cb then
                cb:Disconnect()

                cb = nil
            end
            if cc then
                cc:Disconnect()

                cc = nil
            end
            if ca and cd then
                cd.AutoRotate = true

                cd:Move(Vector3.zero)
            end

            ca, cd, ce = false, nil, nil
        end
    end

    local cj = al:AddToggle({
        Name = 'Charge Control',
        Callback = function(cj)
            D.ChargeControl = cj

            ci()
        end,
    })
    local ck = al:AddToggle({
        Name = 'Charge Aim',
        Callback = function(ck)
            D.ChargeAim = ck

            ci()
        end,
    })

    al:AddList{
        Name = 'Charge',
        Elems = {cj, ck},
    }

    local cl, cm, cn = false, Color3.new(1, 0, 0), Color3.new(0, 1, 0)
    local co, cp, cq, cr, cs = {}, {}, {}, {}, nil

    local function ct(cu)
        if not cu or not cu.IsPlaying then
            return
        end
        if a9(cu.SoundId) and J.AutoBlockTriggerSounds[a9(cu.SoundId)] then
            local cv = cu:FindFirstAncestorOfClass('Model')

            if cv and cv.Parent and cv.Parent.Name == 'Killers' then
                cp[cv] = tick() + 0.55
            end
        end
    end

    o.sounds.on(ct)

    local function cu()
        for cv, cw in ipairs(cq)do
            pcall(function()
                cw:Disconnect()
            end)
        end

        table.clear(cq)

        for cv, cw in pairs(co)do
            if cw and cw.Parent then
                pcall(function()
                    cw:Destroy()
                end)
            end
        end

        table.clear(co)
        table.clear(cp)

        if cs then
            cs:Disconnect()

            cs = nil
        end
        if not cl then
            return
        end

        cs = f.Heartbeat:Connect(function()
            if not A then
                return
            end

            for cv, cw in ipairs(A:GetChildren())do
                local cx = cw:FindFirstChild('HumanoidRootPart')

                if not cx or not cx.Parent then
                    continue
                end

                local cy = co[cw]

                if cy and not cy.Parent then
                    co[cw] = nil
                    cy = nil
                end
                if not cy then
                    cy = Instance.new('Part')
                    cy.Name, cy.CanCollide, cy.Massless, cy.Anchored = 'VisIndicatorHitbox', false, true, true
                    cy.Material, cy.CastShadow, cy.Transparency = Enum.Material.ForceField, false, 0.6

                    local cz = Instance.new('Highlight')

                    cz.Name, cz.FillTransparency, cz.OutlineTransparency, cz.Parent = 'VisHighlight', 1, 0, cy
                    cy.Parent = cw
                    co[cw] = cy
                end

                pcall(function()
                    local cz = ao[cw.Name] or Vector3.new(4.5, 6, 7.5)

                    cy.Size = cz

                    local cA = (ap[cw.Name] or 0) + (cz.Z / 2)

                    cy.CFrame = CFrame.lookAt(cx.Position + cx.CFrame.LookVector * cA, cx.Position + cx.CFrame.LookVector * (cA + 1))

                    local cB = (cp[cw] and tick() < cp[cw]) and cn or cm

                    cy.Color = cB

                    if cy:FindFirstChild('VisHighlight') then
                        cy.VisHighlight.OutlineColor = cB
                    end
                end)
            end
        end)

        if A then
            table.insert(cq, A.ChildRemoved:Connect(function(cv)
                if co[cv] then
                    pcall(function()
                        co[cv]:Destroy()
                    end)

                    co[cv] = nil
                end

                cp[cv] = nil
            end))
        end
    end

    al:AddToggle({
        Name = 'Enable Attack Visualizer (Legit)',
        Default = cl,
        Callback = function(cv)
            cl = cv

            cu()
        end,
    })

    local cv, cw

    local function cx(cy)
        if not cy then
            if cv then
                cv:Disconnect()

                cv = nil
            end
            if cw then
                cw:Destroy()

                cw = nil
            end

            return
        end
        if cw then
            return
        end

        cw = Instance.new('ScreenGui', e)
        cw.Name, cw.ResetOnSpawn = 'PingChecker', false

        local cz = Instance.new('Frame', cw)

        cz.Size, cz.Position, cz.BackgroundColor3, cz.BackgroundTransparency, cz.BorderSizePixel = UDim2.new(0, 140, 0, 45), UDim2.new(1, 
-160, 0, 20), Color3.fromRGB(15, 15, 15), 0.1, 0
        Instance.new('UICorner', cz).CornerRadius = UDim.new(0, 16)
        Instance.new('UIStroke', cz).Color = Color3.fromRGB(10, 200, 80)

        local cA = Instance.new('TextLabel', cz)

        cA.Size, cA.BackgroundTransparency, cA.TextColor3, cA.TextSize, cA.Font = UDim2.new(1, 0, 1, 0), 1, Color3.fromRGB(30, 230, 110), 20, Enum.Font.GothamBold

        local cB = 0

        cv = f.Heartbeat:Connect(function()
            if os.clock() - cB >= 1 then
                cB = os.clock()

                local cC, cD = pcall(function()
                    return math.round(r:GetNetworkPing() * 1000)
                end)

                cA.Text = 'Ping: ' .. (cC and cD or '0') .. ' ms'
            end
        end)
    end

    al:AddToggle({
        Name = 'Show Ping Checker',
        Callback = function(cy)
            cx(cy)
        end,
    })
end

local am = ag:AddTab('Survivors', 'Survivor')
local an = function() end

do
    local ao = {
        AutoLMS = false,
        AutoInvis = false,
        LMSConnections = {},
        InvisConnections = {},
        Zero007Ability = 'c00lgui',
    }

    local function ap()
        if not ao.AutoLMS then
            return
        end

        local aq = workspace.Players.Survivors:GetChildren()

        if #aq ~= 1 then
            return
        end

        local ar = aq[1]

        if ar.Name == '007n7' then
            O(ao.Zero007Ability)
        elseif ar.Name == 'Noob' then
            O('Ghostburger')
        end
    end
    local function aq()
        if next(ao.LMSConnections) then
            return
        end

        ao.LMSConnections.Added = workspace.Players.Survivors.ChildAdded:Connect(ap)
        ao.LMSConnections.Removed = workspace.Players.Survivors.ChildRemoved:Connect(ap)
    end
    local function ar()
        for as, at in pairs(ao.LMSConnections)do
            at:Disconnect()
        end

        table.clear(ao.LMSConnections)
    end

    local as = am:AddToggle({
        Name = 'LMS auto ability',
        Description = 'Noob, 007n7',
        Callback = function(as)
            ao.AutoLMS = as

            if as then
                aq()
                ap()
            else
                ar()
            end
        end,
    })
    local at = am:AddDropdown({
        Name = '007n7 ability',
        Options = {
            'Clone',
            'c00lgui',
        },
        Default = 'c00lgui',
        Callback = function(at)
            ao.Zero007Ability = at
        end,
    })

    local function au(av)
        if not av then
            return
        end
        if ao.InvisConnections.Attribute then
            ao.InvisConnections.Attribute:Disconnect()

            ao.InvisConnections.Attribute = nil
        end

        ao.InvisConnections.Attribute = av:GetAttributeChangedSignal('Undetectable'):Connect(function()
            if T() == 'Killers' then
                return
            end
            if not ao.AutoInvis then
                return
            end

            local aw = av:GetAttribute('Undetectable') == true

            D.Invisibility = aw

            ab()
        end)

        if ao.AutoInvis then
            D.Invisibility = (av:GetAttribute('Undetectable') == true)

            ab()
        end
    end
    local function av(aw)
        ao.AutoInvis = aw

        if aw then
            if r.Character then
                au(r.Character)
            end

            ao.InvisConnections.CharacterAdded = r.CharacterAdded:Connect(au)
        else
            for ax, ay in pairs(ao.InvisConnections)do
                ay:Disconnect()

                ao.InvisConnections[ax] = nil
            end

            D.Invisibility = false

            ab()
        end
    end

    local aw = am:AddToggle({
        Name = 'Auto Invis when ability (Rage)',
        Callback = function(aw)
            av(aw)
        end,
    })

    am:AddList{
        Name = 'Auto undetect',
        Elems = {at, as, aw},
    }

    local ax = {
        Play = function() end,
        Stop = function() end,
        AdjustSpeed = function() end,
        Length = 1,
    }
    local ay = {
        Shoot = false,
        Punch = false,
        Block = false,
        Cola = false,
        Sentry = false,
        Dispenser = false,
        Crystal = false,
        Axe = false,
    }

    local function az(aA, aB, aC)
        if not aA.Animations then
            return
        end
        if not aA._realAnims then
            aA._realAnims = {}

            for aD, aE in pairs(aA.Animations)do
                aA._realAnims[aD] = aE
            end
        end
        if aC then
            for aD, aE in ipairs(aB)do
                if aA.Animations[aE] then
                    aA.Animations[aE] = ax
                end
            end
        else
            for aD, aE in pairs(aA._realAnims)do
                aA.Animations[aD] = aE
            end
        end
    end
    local function aA(aB, aC, aD, aE)
        if ay[aC] then
            return
        end

        local aF = o.tryRequire(aB)

        if aF and type(aF) == 'table' and aF.Abilities and aF.Abilities[aC] then
            local aG = aF.Abilities[aC]
            local aH = aG.Callback

            if type(aH) ~= 'function' then
                return
            end

            local aI

            aI = hookfunction(aH, function(aJ, ...)
                if not f:IsServer() then
                    az(aJ, aD, D[aE])
                end
                if type(aI) == 'function' then
                    return aI(aJ, ...)
                end
            end)

            if type(aI) == 'function' then
                ay[aC] = true
            end
        end
    end

    local aB

    pcall(function()
        aB = u.Survivors.Guest1337.Behavior
    end)

    local aC = am:AddToggle({
        Name = 'Ghost Punch',
        Callback = function(aC)
            D.GhostPunch = aC

            if aC then
                aA(aB, 'Punch', {
                    'Punch',
                    'ParryPunch',
                }, 'GhostPunch')
            end
        end,
    })
    local aD = am:AddToggle({
        Name = 'Ghost Block',
        Callback = function(aD)
            D.GhostBlock = aD

            if aD then
                aA(aB, 'Block', {
                    'Block',
                }, 'GhostBlock')
            end
        end,
    })
    local aE

    pcall(function()
        aE = u.Survivors.JaneDoe.Behavior
    end)

    local aF = am:AddToggle({
        Name = 'Ghost Crystal Pitch',
        Callback = function(aF)
            D.GhostCrystalPitch = aF

            if aE then
                aA(aE, 'Crystal', {
                    'CrystalThrowCharge',
                    'CrystalThrow',
                }, 'GhostCrystalPitch')
            end
        end,
    })
    local aG = am:AddToggle({
        Name = 'Ghost Hatchet',
        Callback = function(aG)
            D.GhostHatchet = aG

            if aE then
                aA(aE, 'Axe', {
                    'Axe',
                }, 'GhostHatchet')
            end
        end,
    })
    local aH

    pcall(function()
        aH = u.Survivors.Chance.Behavior
    end)

    local aI = am:AddToggle({
        Name = 'Ghost Shoot',
        Callback = function(aI)
            D.GhostShoot = aI

            if aI then
                aA(aH, 'Shoot', {
                    'AimGun',
                    'GunFire',
                    'GunExplode',
                    'GunFail',
                }, 'GhostShoot')
            end
        end,
    })

    am:AddList{
        Name = 'Ghost abilities',
        Elems = {
            aC,
            aD,
            aF,
            aG,
            aI,
        },
    }

    local aJ = false
    local aK, aL

    local function aM()
        return r:GetAttribute('Device') == 'Mobile' or (k.TouchEnabled and not k.KeyboardEnabled)
    end
    local function aN(aO)
        local aP = r.Character and r.Character:FindFirstChild('HumanoidRootPart')

        if not aP then
            return nil
        end

        local aQ, aR = nil, aO or math.huge

        for aS, aT in ipairs(A:GetChildren())do
            local aU = aT:FindFirstChild('HumanoidRootPart')
            local aV = aT:FindFirstChild('Humanoid')

            if aU and aV and aV.Health > 0 then
                local aW = (aU.Position - aP.Position).Magnitude

                if aW < aR then
                    aR = aW
                    aQ = aU
                end
            end
        end

        return aQ
    end
    local function aO()
        if aJ then
            return
        end

        local aP, aQ = pcall(require, aE)

        if aP and type(aQ) == 'table' then
            if aQ.Abilities and aQ.Abilities.Crystal then
                aK = hookfunction(aQ.Abilities.Crystal.Callback, function(aR, aS)
                    if aR and aR.Config and aR.Config.Crystal then
                        aR.Config.Crystal.MaximumHoldTime = D.JaneInfHold and math.huge or 3
                        aR.Config.Crystal.MaxChargeTime = D.JaneAutoMaxCharge and 0.01 or 2
                        aR.Config.Crystal.MinChargeTime = D.JaneAutoMaxCharge and 0.01 or 0.5
                    end
                    if aS == true then
                        if D.JaneCrystalAim and not U['CrystalAim'] then
                            U['CrystalAim'] = f.RenderStepped:Connect(function()
                                if not aR.State or not aR.State.IsCrystalEquipped then
                                    V('CrystalAim')

                                    return
                                end

                                local aT = r.Character and r.Character:FindFirstChild('HumanoidRootPart')
                                local aU = aN(150)

                                if aT and aU then
                                    local aV = (aU.Position - aT.Position)
                                    local aW = Vector3.new(aV.X, 0, aV.Z)

                                    if aW.Magnitude > 0.05 then
                                        local aX = aW.Unit

                                        aT.CFrame = aT.CFrame:Lerp(CFrame.lookAt(aT.Position, aT.Position + aX), 0.3)

                                        if aM() or (D.JaneAimMethod and D.JaneAimMethod:find('Camera')) then
                                            local aY = workspace.CurrentCamera

                                            if aY then
                                                aY.CFrame = aY.CFrame:Lerp(CFrame.lookAt(aY.CFrame.Position, aU.Position), 0.3)
                                            end
                                        end
                                    end
                                end
                            end)
                        end
                    else
                        V('CrystalAim')
                    end
                    if type(aK) == 'function' then
                        return aK(aR, aS)
                    end
                end)
            end
            if aQ.Abilities and aQ.Abilities.Axe then
                aL = hookfunction(aQ.Abilities.Axe.Callback, function(aR, ...)
                    if D.JaneAxeAim then
                        local aS = tick()
                        local aT

                        aT = f.RenderStepped:Connect(function()
                            if tick() - aS > 0.6 then
                                if aT then
                                    aT:Disconnect()
                                end

                                return
                            end

                            local aU = r.Character and r.Character:FindFirstChild('HumanoidRootPart')
                            local aV = aN(60)

                            if aU and aV then
                                local aW = (aV.Position - aU.Position)
                                local aX = Vector3.new(aW.X, 0, aW.Z)

                                if aX.Magnitude > 0.05 then
                                    local aY = aX.Unit

                                    aU.CFrame = aU.CFrame:Lerp(CFrame.lookAt(aU.Position, aU.Position + aY), 0.4)

                                    if aM() or (D.JaneAimMethod and D.JaneAimMethod:find('Camera')) then
                                        local aZ = workspace.CurrentCamera

                                        if aZ then
                                            aZ.CFrame = aZ.CFrame:Lerp(CFrame.lookAt(aZ.CFrame.Position, aV.Position), 0.4)
                                        end
                                    end
                                end
                            end
                        end)
                    end
                    if type(aL) == 'function' then
                        return aL(aR, ...)
                    end
                end)
            end

            aJ = true
        end
    end

    local aP = am:AddToggle({
        Name = 'Infinite Crystal Hold',
        Callback = function(aP)
            D.JaneInfHold = aP

            aO()
        end,
    })
    local aQ = am:AddToggle({
        Name = 'Instant max Charge Crystal',
        Callback = function(aQ)
            D.JaneAutoMaxCharge = aQ

            aO()
        end,
    })
    local aR = am:AddDropdown({
        Name = 'Jane Doe Aim Method',
        Options = {
            'HumanoidRoot Lock',
            'Camera Lock',
            'HumanoidRoot Lock + Camera Lock',
        },
        Default = 'HumanoidRoot Lock + Camera Lock',
        Callback = function(aR)
            D.JaneAimMethod = aR
        end,
    })
    local aS = am:AddToggle({
        Name = 'Crystal Pitch Aimbot',
        Callback = function(aS)
            D.JaneCrystalAim = aS

            if aS then
                an()
            else
                V('CrystalAim')
            end
        end,
    })
    local aT = am:AddToggle({
        Name = 'Hatchet Aimbot',
        Callback = function(aT)
            D.JaneAxeAim = aT

            if aT then
                aO()
            end
        end,
    })

    am:AddList{
        Name = 'Jane Doe',
        Elems = {
            aP,
            aQ,
            aR,
            aS,
            aT,
        },
    }

    local aU = 0
    local aV = nil
    local aW = false
    local aX = nil
    local aY = nil

    local function aZ(a_)
        local a0 = nil
        local a1 = D.PizzaTargetLowestHP and math.huge or math.huge
        local a2 = 50

        for a3, a4 in ipairs(B:GetChildren())do
            if a4 ~= a_ then
                local a5 = a4:FindFirstChild('HumanoidRootPart')
                local a6 = a4:FindFirstChild('Humanoid')

                if a5 and a6 and a6.Health > 0 then
                    local a7 = (a_.HumanoidRootPart.Position - a5.Position).Magnitude

                    if a7 <= a2 then
                        if D.PizzaTargetLowestHP then
                            local a8 = a6.Health / a6.MaxHealth

                            if a8 < a1 then
                                a1 = a8
                                a0 = a5
                            end
                        else
                            if a7 < a1 then
                                a1 = a7
                                a0 = a5
                            end
                        end
                    end
                end
            end
        end

        return a0
    end

    local a_ = nil

    local function a0(a1)
        if a1 then
            if not aX then
                local a2, a3 = pcall(function()
                    return require(d.Assets.Survivors.Elliot.Behavior)
                end)

                if a2 and a3 then
                    aX = a3
                end
            end
            if aX and aX.Abilities and aX.Abilities.ThrowPizza and aX.Abilities.ThrowPizza.Callback then
                if not a_ then
                    a_ = hookfunction(aX.Abilities.ThrowPizza.Callback, function(a2, a3)
                        local a4 = r.Character

                        if a4 then
                            aY = aZ(a4)

                            if aY then
                                aU = tick() + 0.6
                            end
                        end
                        if type(a_) == 'function' then
                            return a_(a2, a3)
                        end
                    end)
                end
            end
        else
            aY = nil
        end
    end
    local function a1()
        if aV then
            aV:Disconnect()
        end

        aV = f.RenderStepped:Connect(function()
            if tick() > aU or not aY or not aY.Parent then
                aY = nil

                return
            end

            local a2 = r.Character

            if not a2 or a2.Name ~= 'Elliot' then
                return
            end

            local a3 = a2:FindFirstChild('HumanoidRootPart')

            if not a3 then
                return
            end

            local a4 = aY.Parent:FindFirstChild('Humanoid')
            local a5 = a4 and (a4.MoveDirection * a4.WalkSpeed) or Vector3.new(0, 0, 0)
            local a6 = (a3.Position - aY.Position).Magnitude
            local a7 = D.PizzaSpeed
            local a8 = a6 / a7
            local a9 = a8 + D.PizzaPrediction
            local ba = aY.Position + (a5 * a9)
            local bb = workspace.Gravity or 196.2
            local bc = 0.5 * bb * (a8 ^ 2) * 0.2

            ba = ba + Vector3.new(0, bc, 0)

            local bd = D.PizzaSmoothness

            if D.PizzaLockMode == 'Camera Lock' or D.PizzaLockMode == 'HumanoidRoot Lock + Camera Lock' then
                t.CFrame = t.CFrame:Lerp(CFrame.lookAt(t.CFrame.Position, ba), bd)
            end
            if D.PizzaLockMode == 'HumanoidRoot Lock' or D.PizzaLockMode == 'HumanoidRoot Lock + Camera Lock' then
                local be = (ba - a3.Position)

                be = Vector3.new(be.X, 0, be.Z)

                if be.Magnitude >= 0.1 then
                    local bf = CFrame.lookAt(a3.Position, a3.Position + be.Unit)

                    a3.CFrame = a3.CFrame:Lerp(bf, bd)
                end
            end
        end)
    end
    local function a2()
        if aV then
            aV:Disconnect()

            aV = nil
        end
    end

    function o.elliotSpeedMetadata()
        return {
            NoStack = {
                buffer.fromstring('\3\r\0\0\0HitSpeedBonus'),
            },
            MaxLevel = buffer.fromstring('\2\0\0\0\0\0\0$@'),
            Description = buffer.fromstring('\3Q\0\0\0Increases your movement speed.\nEvery level of this status increases speed by 10%.'),
            Duration = buffer.fromstring('\2\0\0\0\0\0\0\b@'),
            Stackable = buffer.fromstring('\1\0'),
            Level = buffer.fromstring('\2\0\0\0\0\0\0\b@'),
        }
    end

    local function a3()
        if aW then
            return
        end

        aW = true

        task.spawn(function()
            while aW do
                local a4 = r.Character

                if a4 and a4.Name == 'Elliot' then
                    pcall(function()
                        firesignal(y.OnClientEvent, 3, {
                            buffer.fromstring('\3\5\0\0\0Speed'),
                            {
                                Removed = buffer.fromstring('\0'),
                                Data = o.elliotSpeedMetadata(),
                                Character = a4,
                                Player = r,
                                TimePast = buffer.fromstring('\2\0\0\0\0\0\0\0\0'),
                                Applied = buffer.fromstring('\0'),
                                Level = buffer.fromstring('\2\0\0\0\0\0\0\b@'),
                                AppliedFrom = buffer.fromstring('\3\4\0\0\0None'),
                                TimeRequired = buffer.fromstring('\2\0\0\0\0\0\0\b@'),
                            },
                            o.elliotSpeedMetadata(),
                        })
                    end)
                end

                local a5 = D.RushHourCD

                task.wait(a5 > 0 and a5 or 3)
            end
        end)
    end
    local function a4()
        aW = false
    end

    local a5 = am:AddToggle({
        Name = 'Pizza Aimbot',
        Callback = function(a5)
            D.PizzaAimbot = a5

            a0(a5)

            if a5 then
                a1()
            else
                a2()
            end
        end,
    })
    local a6 = am:AddToggle({
        Name = 'Target Lowest HP',
        Callback = function(a6)
            D.PizzaTargetLowestHP = a6
        end,
    })
    local a7 = am:AddDropdown({
        Name = 'Lock mode',
        Options = {
            'HumanoidRoot Lock',
            'Camera Lock',
            'HumanoidRoot Lock + Camera Lock',
        },
        Default = D.PizzaLockMode,
        Callback = function(a7)
            D.PizzaLockMode = a7
        end,
    })
    local a8 = am:AddSlider({
        Name = 'Extra Prediction (Ping)',
        Min = 0,
        Max = 2,
        Default = D.PizzaPrediction,
        Callback = function(a8)
            D.PizzaPrediction = a8
        end,
    })
    local a9 = am:AddSlider({
        Name = 'Smoothness',
        Min = 0.1,
        Max = 1,
        Default = D.PizzaSmoothness,
        Callback = function(a9)
            D.PizzaSmoothness = a9
        end,
    })
    local ba = am:AddSlider({
        Name = 'Pizza Speed (Calculate Aim)',
        Min = 40,
        Max = 150,
        Default = D.PizzaSpeed or 80,
        Callback = function(ba)
            D.PizzaSpeed = ba
        end,
    })
    local bb = am:AddToggle({
        Name = 'Inf Rush Hour (Local Buff)',
        Callback = function(bb)
            D.InfRushHour = bb

            if bb then
                a3()
            else
                a4()
            end
        end,
    })
    local bc = am:AddInput({
        Name = 'Rush Hour Apply Rate (sec)',
        Default = tostring(D.RushHourCD),
        SaveUserText = true,
        Callback = function(bc)
            D.RushHourCD = tonumber(bc) or 3
        end,
    })

    am:AddList{
        Name = 'Elliot',
        Elems = {
            a5,
            a6,
            a7,
            a8,
            a9,
            ba,
            bb,
            bc,
        },
    }

    p = {
        Enabled = false,
        Distance = 7,
        Target = 'Killer',
        Behavior = 'Normal',
        Prediction = 15,
    }

    local function bd(be)
        local bf = b.Players:FindFirstChild(be)
        local bg = {}

        if bf then
            for bh, bi in ipairs(bf:GetChildren())do
                local bj = bi:FindFirstChild('HumanoidRootPart')
                local bk = bi:FindFirstChild('Humanoid')

                if bj and bk and bk.Health > 0 then
                    table.insert(bg, bi)
                end
            end
        end

        return bg
    end

    function getTarget()
        if p.Target == 'Yourself' then
            return r.Character
        end
        if p.Target == 'Killer' then
            local be = bd('Killers')

            return be[1]
        end

        local be = bd('Survivors')

        if p.Target == 'Survivor' then
            return be[1]
        end
        if p.Target == 'Nearest Survivor' then
            local bf = r.Character

            if not bf or not bf:FindFirstChild('HumanoidRootPart') then
                return nil
            end

            local bg = bf.HumanoidRootPart.Position
            local bh, bi = nil, math.huge

            for bj, bk in ipairs(be)do
                if bk ~= bf then
                    local bl = (bk.HumanoidRootPart.Position - bg).Magnitude

                    if bl < bi then
                        bi = bl
                        bh = bk
                    end
                end
            end

            return bh
        end
        if p.Target == 'Lowest HP' then
            local bf, bg = nil, math.huge

            for bh, bi in ipairs(be)do
                local bj = bi.Humanoid.Health

                if bj < bg then
                    bg = bj
                    bf = bi
                end
            end

            return bf
        end

        return nil
    end
    function calculateBehaviorPosition(be)
        local bf = be:FindFirstChild('HumanoidRootPart')

        if not bf then
            return nil
        end

        local bg = bf.AssemblyLinearVelocity
        local bh = bg.Magnitude > 1 and bg.Unit or bf.CFrame.LookVector
        local bi = bf.Position + (bg * (p.Prediction / 100))
        local bj = p.Distance
        local bk = tick()

        if p.Behavior == 'Normal' then
            return bi
        elseif p.Behavior == 'Front' then
            return bi + (bh * bj)
        elseif p.Behavior == 'Back' then
            return bi - (bh * bj)
        elseif p.Behavior == 'Orbit' then
            local bl = 4
            local bm = math.sin(bk * bl) * bj
            local bn = math.cos(bk * bl) * bj

            return bi + Vector3.new(bm, 0, bn)
        elseif p.Behavior == 'Strafe' then
            local bl = 6
            local bm = bj / 1.5
            local bn = bf.CFrame.RightVector
            local bo = bi + (bh * bj)
            local bp = bn * (math.sin(bk * bl) * bm)

            return bo + bp
        elseif p.Behavior == 'Run Away' then
            local bl = r.Character

            if bl and bl:FindFirstChild('HumanoidRootPart') then
                local bm = bl.HumanoidRootPart
                local bn = bm.CFrame.LookVector

                return bm.Position + (bn * (bj * 1.5))
            end

            return bi
        end

        return bi
    end

    local be = am:AddToggle({
        Name = 'BodyBlock Enabled',
        Callback = function(be)
            p.Enabled = be

            if be then
                an()
            end
        end,
    })
    local bf = am:AddDropdown({
        Name = 'BodyBlock Target',
        Options = {
            'Yourself',
            'Killer',
            'Survivor',
            'Nearest Survivor',
            'Lowest HP',
        },
        Callback = function(bf)
            p.Target = bf
        end,
    })
    local bg = am:AddDropdown({
        Name = 'BodyBlock Behavior',
        Options = {
            'Normal',
            'Orbit',
            'Front',
            'Back',
            'Run Away',
            'Strafe',
        },
        Callback = function(bg)
            p.Behavior = bg
        end,
    })
    local bh = am:AddSlider({
        Name = 'BodyBlock Prediction',
        Min = 0,
        Max = 30,
        Default = 15,
        Callback = function(bh)
            p.Prediction = bh
        end,
    })
    local bi = {
        Connections = {},
        Busy = false,
    }

    local function bj()
        for bk, bl in ipairs({
            'CursedsakenTr0llGui',
            'CursedsakenC00lCancel',
        })do
            local bm = s:FindFirstChild(bl, true)

            if bm then
                bm:Destroy()
            end
        end
    end
    local function bk(bl)
        if bi.Busy then
            return
        end

        bi.Busy = true

        local bm, bn = os.clock(), nil
        local bo

        bo = f.Heartbeat:Connect(function()
            local bp = r.Character
            local bq = bp and bp:FindFirstChildOfClass('Humanoid')
            local br = bp and bp:FindFirstChild('HumanoidRootPart')

            if not br or not bq or bq.Health <= 0 or os.clock() - bm > 7 then
                bo:Disconnect()

                bi.Busy = false

                return
            end

            local bs = bp:FindFirstChild('c00lgui')

            if bs and bl then
                local bt = s:FindFirstChild('TemporaryUI', true)
                local bu = bt and bt:FindFirstChild('ProgressBar')

                if bu then
                    bu:Destroy()
                end

                local bv = bp:FindFirstChild('SpeedMultipliers')
                local bw = bv and bv:FindFirstChild('c00lgui')

                if bw then
                    bw:Destroy()
                end

                local bx = bq:FindFirstChildOfClass('Animator')

                if bx then
                    for by, bz in ipairs(bx:GetPlayingAnimationTracks())do
                        local bA = bz.Animation

                        if bz.Name:lower():find('c00lgui', 1, true) or bA and bA.Name:lower():find('c00lgui', 1, true) then
                            bz:Stop()
                        end
                    end
                end
                if ai then
                    ai.CanSprint = true
                end

                bl = false
            end
            if not bn then
                bn = br.CFrame
            end
            if bn and (br.Position - bn.Position).Magnitude >= 40 then
                br.CFrame = bn

                bo:Disconnect()

                bi.Busy = false
            elseif bs then
                bn = br.CFrame
            end
        end)
    end
    local function bl()
        bj()

        local bm = r.Character

        if not bm or bm.Name ~= '007n7' then
            return
        end

        local bn = s:FindFirstChild('MainUI')
        local bo = bn and bn:FindFirstChild('AbilityContainer')
        local bp = bo and bo:FindFirstChild('c00lgui')

        if not bp then
            return
        end
        if D.TrollC00lGui then
            local bq = bp:Clone()

            bq.Name = 'CursedsakenTr0llGui'

            local br = bq:FindFirstChild('AbilityName')

            if br then
                br.Text = 'tr0llgui'
            end

            local bs = bq:FindFirstChild('KeybindName')

            if bs then
                bs:Destroy()
            end

            local bt = bq:FindFirstChild('DropButton')

            if bt then
                bt:Destroy()
            end

            bq.Parent = bo

            bq.MouseButton1Click:Connect(function()
                local bu = getNetworkLibrary()

                if bu then
                    bu:FireServerConnection('UseActorAbility', 'REMOTE_EVENT', 'c00lgui')
                    bk(false)
                end
            end)
        end
        if D.CancellableC00lGui then
            local bq = d:FindFirstChild('DropButton', true)

            if bq and bq:IsA('GuiButton') then
                local br = bq:Clone()

                br.Name = 'CursedsakenC00lCancel'
                br.Parent = bp

                br.MouseButton1Click:Connect(function()
                    if r.Character and r.Character:FindFirstChild('c00lgui') then
                        bk(true)
                    end
                end)
            end
        end
    end

    bi.Connections[#bi.Connections + 1] = r.CharacterAdded:Connect(function()
        task.delay(1, bl)
    end)

    local bm = s:FindFirstChild('MainUI')
    local bn = bm and bm:FindFirstChild('AbilityContainer')

    if bn then
        bi.Connections[#bi.Connections + 1] = bn.ChildAdded:Connect(function(bo)
            if bo.Name == 'c00lgui' then
                task.defer(bl)
            end
        end)
    end

    local bo = am:AddToggle({
        Name = 'Troll c00lgui',
        Default = D.TrollC00lGui,
        Callback = function(bo)
            D.TrollC00lGui = bo

            bl()
        end,
    })
    local bp = am:AddToggle({
        Name = 'Cancellable c00lgui',
        Default = D.CancellableC00lGui,
        Callback = function(bp)
            D.CancellableC00lGui = bp

            bl()
        end,
    })

    am:AddList({
        Name = '007n7',
        Elems = {
            bo,
            bp,
            be,
            bf,
            bg,
            bh,
        },
    })

    do
        local bq, br, bs

        pcall(function()
            bq = d.Assets.Survivors.Veeronica.Behavior
            br = require(bq)
            bs = require(d.Modules.Utilities.Util)
        end)

        local function bt(bu, bv)
            if br then
                br[bu] = bv
            end

            for bw, bx in pairs(getgc(true))do
                if type(bx) == 'table' and rawget(bx, 'DisplayName') == 'Veeronica' then
                    bx[bu] = bv
                end
            end
        end
        local function bu(bv)
            br.Sk8TurnControl = bv

            for bw, bx in pairs(getgc(true))do
                if type(bx) == 'table' and rawget(bx, 'Sk8TurnControl') then
                    bx.Sk8TurnControl = bv
                end
            end
        end

        local bv = nil

        function AutoTrick_FUNC()
            if bv then
                task.cancel(bv)

                bv = nil
            end
            if not D.AutoTrick then
                return
            end

            local function bw()
                if not k.TouchEnabled or k.MouseEnabled then
                    i:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                    task.wait(0.05)
                    i:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                else
                    local bx = r:FindFirstChild('PlayerGui')
                    local by = bx and bx:FindFirstChild('MainUI')
                    local bz = by and by:FindFirstChild('SprintingButton')

                    if bz then
                        local bA = getconnections(bz.MouseButton1Down)
                        local bB = getconnections(bz.MouseButton1Up)
                        local bC = getconnections(bz.Activated)

                        for bD, bE in pairs(bA)do
                            bE:Fire()
                        end

                        task.wait(0.05)

                        for bD, bE in pairs(bB)do
                            bE:Fire()
                        end
                        for bD, bE in pairs(bC)do
                            bE:Fire()
                        end
                    end
                end
            end

            bv = task.spawn(function()
                while task.wait() do
                    if not D.AutoTrick then
                        break
                    end

                    local bx = r.Character

                    if bx and bx.Name == 'Veeronica' then
                        local by = bq and bq:FindFirstChild('Highlight')

                        if by and by.Adornee == bx then
                            bw()
                            task.wait(0.1)
                        end
                    end
                end
            end)
        end

        local bw = am:AddToggle({
            Name = 'Auto Trick',
            Callback = function(bw)
                D.AutoTrick = bw

                AutoTrick_FUNC()
            end,
        })
        local bx = am:AddToggle({
            Name = 'Skate Control',
            Callback = function(bx)
                D.VeeronicaControl = bx

                bu(bx and 6.5 or 0.65)
            end,
        })
        local by = false
        local bz = false

        local function bA()
            if bz then
                return
            end

            bz = true

            o.namecall.add(function(bB, bC, bD)
                if by and bC == 'FireServer' and bB == y then
                    local bE = tostring(bD[1])
                    local bF = r.Name

                    if bE == bF .. 'SkateRebound' then
                        return false
                    end
                    if bE == bF .. 'StopSkate' and type(bD[2]) == 'table' then
                        for bG, bH in ipairs(bD[2])do
                            if typeof(bH) == 'Instance' then
                                y:FireServer(bF .. 'StopSkate', {
                                    buffer.fromstring('"Manual"'),
                                })

                                return false
                            end
                        end
                    end
                end

                return true
            end)
        end

        local bB = am:AddToggle({
            Name = 'Anti Rebound',
            Callback = function(bB)
                by = bB

                if bB then
                    bA()
                end
            end,
        })
        local bC = false
        local bD = false

        local function bE()
            if bD then
                return
            end

            bD = true

            f.Heartbeat:Connect(function()
                if not bC then
                    return
                end

                local bF = r.Character

                if not bF then
                    return
                end

                local bG = bF:FindFirstChild('HumanoidRootPart')

                if not bG then
                    return
                end

                local bH = bG:FindFirstChild('SkatePointer') ~= nil

                if bH and ai then
                    ai.Stamina = ai.MaxStamina
                end
            end)
        end

        local bF = am:AddToggle({
            Name = 'Unlimited Sk8',
            Callback = function(bF)
                bC = bF

                if bF then
                    bE()
                end
            end,
        })
        local bG = false
        local bH = false

        local function bI()
            if bH then
                return
            end

            bH = true

            task.spawn(function()
                while true do
                    if bG then
                        y:FireServer(r.Name .. 'SkateTrick', {})
                        task.wait(0.5)
                    else
                        task.wait(0.1)
                    end
                end
            end)
        end

        local bJ = am:AddToggle({
            Name = 'Auto Farm sk8',
            Callback = function(bJ)
                bG = bJ

                if bJ then
                    bI()
                end
            end,
        })
        local bK = false

        local function bL()
            if bK then
                bt('Sk8Speed', D.Sk8Speed or 1.15)
                bt('Sk8SpeedExhaust', D.Sk8Speed or 1.15)
                bt('Sk8TrickAirborneSpeed', D.Sk8TrickAirborneSpeed or 1.42)
                bt('Sk8BumpPower', D.Sk8BumpPower or 11.9)
                bt('Sk8BumpChargedPower', D.Sk8BumpPower or 15)
                bt('Sk8TrickStamina', D.Sk8TrickStamina or 10)
                bt('Sk8TrickStaminaNerfed', D.Sk8TrickStamina or 4)
                bt('Sk8TrickCooldown', D.Sk8TrickCooldown or 1)
            else
                bt('Sk8Speed', 1.15)
                bt('Sk8SpeedExhaust', 1.15)
                bt('Sk8TrickAirborneSpeed', 1.42)
                bt('Sk8BumpPower', 11.9)
                bt('Sk8BumpChargedPower', 15)
                bt('Sk8TrickStamina', 10)
                bt('Sk8TrickStaminaNerfed', 4)
                bt('Sk8TrickCooldown', 1)
            end
        end

        local bM = am:AddToggle({
            Name = 'Enable Custom Stats',
            Callback = function(bM)
                bK = bM

                bL()
            end,
        })
        local bN = am:AddSlider({
            Name = 'Skate Speed',
            Min = 1,
            Max = 10,
            Default = 1.15,
            Decimals = 2,
            Callback = function(bN)
                D.Sk8Speed = bN

                if bK then
                    bt('Sk8Speed', bN)
                    bt('Sk8SpeedExhaust', bN)
                end
            end,
        })
        local bO = am:AddSlider({
            Name = 'Trick Boost Speed',
            Min = 1,
            Max = 15,
            Default = 1.42,
            Decimals = 2,
            Callback = function(bO)
                D.Sk8TrickAirborneSpeed = bO

                if bK then
                    bt('Sk8TrickAirborneSpeed', bO)
                end
            end,
        })
        local bP = am:AddSlider({
            Name = 'Bumper Knockback Power',
            Min = 10,
            Max = 150,
            Default = 11.9,
            Decimals = 1,
            Callback = function(bP)
                D.Sk8BumpPower = bP

                if bK then
                    bt('Sk8BumpPower', bP)
                    bt('Sk8BumpChargedPower', bP)
                end
            end,
        })
        local bQ = am:AddSlider({
            Name = 'Stamina Per Trick',
            Min = 0,
            Max = 100,
            Default = 4,
            Decimals = 0,
            Callback = function(bQ)
                D.Sk8TrickStamina = bQ

                if bK then
                    bt('Sk8TrickStamina', bQ)
                    bt('Sk8TrickStaminaNerfed', bQ)
                end
            end,
        })
        local bR = am:AddSlider({
            Name = 'Trick Cooldown',
            Min = 0,
            Max = 5,
            Default = 1,
            Decimals = 1,
            Callback = function(bR)
                D.Sk8TrickCooldown = bR

                if bK then
                    bt('Sk8TrickCooldown', bR)
                end
            end,
        })
        local bS = nil
        local bT = nil

        local function bU(bV)
            if type(bV) ~= 'table' then
                return
            end

            local bW = bV.Sk8

            if type(bW) ~= 'table' or bW.__bypassed then
                return
            end

            local bX = bW.Callback

            if type(bX) ~= 'function' then
                return
            end

            bW.__origCallback = bX
            bW.__bypassed = true
            bW.Callback = function(bY, bZ)
                if bZ == 'BAD' then
                    bZ = nil
                end

                return bX(bY, bZ)
            end
        end
        local function bV(bW)
            if type(bW) ~= 'table' then
                return
            end

            local bX = bW.Sk8

            if type(bX) ~= 'table' or not bX.__bypassed then
                return
            end
            if bX.__origCallback then
                bX.Callback = bX.__origCallback
                bX.__origCallback = nil
            end

            bX.__bypassed = nil
        end
        local function bW()
            if not bs or type(bs.GetActor) ~= 'function' then
                return nil
            end

            local bX, bY = pcall(bs.GetActor, bs, r)

            if bX and type(bY) == 'table' then
                return bY
            end

            return nil
        end
        local function bX(bY)
            bY = bY and true or false

            if bY then
                if br.Abilities then
                    bU(br.Abilities)
                end

                local bZ = bW()

                if bZ then
                    if bZ.Behavior and bZ.Behavior.Abilities then
                        bU(bZ.Behavior.Abilities)
                    end
                    if bZ.State then
                        bZ.State.InZone = true
                    end
                end

                pcall(function()
                    bs:ToggleLockForAbilityIcon('Sk8', 'NoCharges', false)
                end)

                if bS then
                    task.cancel(bS)

                    bS = nil
                end

                bS = task.spawn(function()
                    while task.wait(0.5) do
                        if br.Abilities then
                            bU(br.Abilities)
                        end

                        local b_ = bW()

                        if b_ then
                            if b_.Behavior and b_.Behavior.Abilities then
                                bU(b_.Behavior.Abilities)
                            end
                            if b_.State then
                                b_.State.InZone = true
                            end
                        end

                        pcall(function()
                            bs:ToggleLockForAbilityIcon('Sk8', 'NoCharges', false)
                        end)
                    end
                end)
            else
                if bS then
                    task.cancel(bS)

                    bS = nil
                end
                if br and br.Abilities then
                    bV(br.Abilities)
                end

                local bZ = bW()

                if bZ and bZ.Behavior and bZ.Behavior.Abilities then
                    bV(bZ.Behavior.Abilities)
                end
                if bs and bT then
                    bs.ToggleLockForAbilityIcon = bT
                    bT = nil
                end
            end
        end

        local bY = am:AddToggle({
            Name = 'Sk8 Everywhere (rage 100% ban)',
            Callback = bX,
        })
        local bZ = nil

        function AutoPhase_FUNC()
            if bZ then
                task.cancel(bZ)

                bZ = nil
            end
            if not D.AutoPhase then
                return
            end

            local b_ = getNetworkLibrary()
            local b0 = false

            bZ = task.spawn(function()
                while task.wait(0.5) do
                    if not D.AutoPhase then
                        break
                    end
                    if not b_ then
                        b_ = getNetworkLibrary()
                    end

                    local b1 = r.Character

                    if b_ and b1 and b1.Name == 'Veeronica' and A then
                        local b2 = true

                        if b0 then
                            local b3 = bW()

                            b2 = b3 and b3.State and b3.State.isSkating
                        end
                        if b2 then
                            for b3, b4 in ipairs(A:GetChildren())do
                                if not D.AutoPhase then
                                    break
                                end

                                local b5 = b4:FindFirstChildOfClass('Humanoid')

                                if b5 and b5.Health > 0 then
                                    pcall(function()
                                        b_:FireServerConnection(r.Name .. 'SkatePhase', 'REMOTE_EVENT', b4)
                                    end)

                                    local b6 = (br and br.Sk8PhaseTime or 3) + 0.6

                                    task.wait(b6)
                                end
                            end
                        end
                    end
                end
            end)
        end

        local b_ = am:AddToggle({
            Name = 'Auto Phase',
            Callback = function(b_)
                D.AutoPhase = b_

                AutoPhase_FUNC()
            end,
        })

        am:AddList{
            Name = 'Veeronica',
            Elems = {
                bw,
                bx,
                bB,
                b_,
                bJ,
                bF,
                bY,
                bM,
                bN,
                bO,
                bP,
                bQ,
                bR,
            },
        }
    end

    local bq = {
        Enabled = false,
        Type = 'Teleport',
        LerpSpeed = 0.37,
        MaxDist = 8,
        BehindDist = 1.7,
        DelayStab = 0.08,
        Duration = 0.7,
        RangeMode = 'Around',
        DirectBehind = false,
        Prediction = false,
        PredStrength = 0.6,
        PredTime = 0.12,
        GlideStab = false,
        GlideStabType = 'Legit',
        AimingMode = 'Character',
        TargetAnimID = '89448354637442',
        KillerNoclip = false,
    }
    local br = {}
    local bs = false
    local bt = 0
    local bu = nil
    local bv = nil

    local function bw(bx)
        local by = s:FindFirstChild('MainUI')
        local bz = by and by:FindFirstChild('AbilityContainer')
        local bA = bz and bz:FindFirstChild(bx)

        if not bA then
            return false
        end

        local bB = bA:FindFirstChild('CooldownTime')

        return bB and (bB.Text == '' or bB.Text == ' ')
    end
    local function bx(by)
        local bz = by:FindFirstChildWhichIsA('Humanoid')

        if not bz then
            return false
        end

        for bA, bB in ipairs(bz:GetPlayingAnimationTracks())do
            if bB.Animation and string.find(tostring(bB.Animation.AnimationId), bq.TargetAnimID) then
                return true
            end
        end

        return false
    end
    local function by(bz, bA)
        local bB = (bz.Position - bA.Position).Magnitude

        if bq.RangeMode == 'Around' then
            return bB <= bq.MaxDist
        else
            local bC = bz.Position - bA.Position
            local bD = bC:Dot(bA.CFrame.LookVector)
            local bE = bC.Magnitude > 0 and (bC.Unit):Dot(bA.CFrame.LookVector) or 0
            local bF = bq.DirectBehind and (bE <= -0.85) or (bD < 0.3)

            return bF and bB <= bq.MaxDist
        end
    end
    local function bz()
        if not A then
            return
        end

        local bA = os.clock()

        for bB, bC in pairs(A:GetChildren())do
            local bD = bC:FindFirstChild('HumanoidRootPart')

            if bD then
                local bE = br[bD]
                local bF = bD.Position
                local bG = bD.CFrame.LookVector

                if bE and bE.t and bE.pos then
                    local bH = bA - bE.t

                    if bH > 0 then
                        local bI = (bF - bE.pos) / bH
                        local bJ = bE.vel and (bE.vel:Lerp(bI, math.clamp(bH * 10, 0, 1))) or bI

                        br[bD] = {
                            pos = bF,
                            look = bG,
                            vel = bJ,
                            t = bA,
                            prevLook = bE.look,
                        }
                    else
                        br[bD] = {
                            pos = bF,
                            look = bG,
                            vel = Vector3.new(0, 0, 0),
                            t = bA,
                            prevLook = bE and bE.look or bG,
                        }
                    end
                else
                    br[bD] = {
                        pos = bF,
                        look = bG,
                        vel = Vector3.new(0, 0, 0),
                        t = bA,
                        prevLook = bG,
                    }
                end
            end
        end
    end
    local function bA(bB, bC)
        local bD = bC.CFrame
        local bE = bD.Position - (bD.LookVector.Unit * bq.BehindDist)

        bE = Vector3.new(bE.X, bD.Position.Y, bE.Z)

        if not bq.Prediction then
            return CFrame.new(bE, bE + bD.LookVector.Unit)
        end

        local bF = br[bC]
        local bG = (bF and bF.vel) or bC.Velocity or Vector3.new(0, 0, 0)
        local bH = Vector3.new(bG.X, 0, bG.Z)
        local bI = bH * bq.PredTime * bq.PredStrength
        local bJ = bD.LookVector
        local bK = bD.RightVector
        local bL = bJ * (bI:Dot(bJ))
        local bM = bK * (bI:Dot(bK))
        local bN = Vector3.new(0, 0, 0)

        if bF and bF.prevLook then
            local bO = bF.prevLook
            local bP = bJ - bO
            local bQ = bP:Dot(bK)

            bN = bK * (bQ * 3 * bq.PredStrength)
        end

        local bO = bL + bM + bN
        local bP = bE + Vector3.new(bO.X, 0, bO.Z)

        return CFrame.new(bP, bP + bD.LookVector.Unit)
    end
    local function bB(bC, bD, bE)
        bs = true
        bC.Humanoid.AutoRotate = false

        task.spawn(function()
            task.wait(bq.DelayStab)
            pcall(function()
                O('Dagger')
            end)
        end)

        local bF = os.clock()
        local bG

        bG = f.Heartbeat:Connect(function()
            if os.clock() - bF >= bq.Duration or not bD or not bE then
                bG:Disconnect()

                bs = false

                if bC:FindFirstChild('Humanoid') then
                    bC.Humanoid.AutoRotate = true
                end

                return
            end
            if bq.Type == 'just auto stab (if its on)' then
                local bH = bE.CFrame.LookVector
                local bI = bD.Position

                bD.CFrame = CFrame.new(bI, bI + bH)
            else
                local bH = bA(bD, bE)

                if bq.Type == 'Lerp' then
                    bD.CFrame = bD.CFrame:Lerp(bH, bq.LerpSpeed)
                else
                    bD.CFrame = bH
                end
            end
        end)
    end
    local function bC()
        if bs then
            return
        end

        local bD = r.Character
        local bE = bD and bD:FindFirstChild('HumanoidRootPart')

        if not bE then
            return
        end

        local bF, bG = nil, bq.MaxDist

        if A then
            for bH, bI in ipairs(A:GetChildren())do
                local bJ = bI:FindFirstChild('HumanoidRootPart')
                local bK = bI:FindFirstChildWhichIsA('Humanoid')

                if bJ and bK and bK.Health > 0 and by(bE, bJ) then
                    local bL = (bE.Position - bJ.Position).Magnitude

                    if bL <= bG then
                        bG = bL
                        bF = bI
                    end
                end
            end
        end
        if not bF then
            return
        end

        local bH = bF:FindFirstChild('HumanoidRootPart')

        if bF ~= bD then
            for bI, bJ in ipairs(bF:GetDescendants())do
                if bJ:IsA('BasePart') or bJ:IsA('MeshPart') then
                    bJ.CanCollide = not bq.KillerNoclip
                end
            end
        end
        if bq.GlideStab and bx(bD) then
            if bq.GlideStabType == 'Teleport' then
                bE.CFrame = bA(bE, bH)
            else
                if bq.AimingMode == 'Character' then
                    bE.CFrame = CFrame.lookAt(bE.Position, bH.Position)
                elseif bq.AimingMode == 'Camera' and t then
                    t.CFrame = CFrame.new(t.CFrame.Position, bH.Position)
                end
            end

            return
        end
        if bq.Enabled and bw('Dagger') then
            if os.clock() - bt < 5 then
                return
            end

            bt = os.clock()

            bB(bD, bE, bH)
        end
    end
    local function bD()
        local bE = bq.Enabled or bq.GlideStab

        if bE and not bu then
            bv = f.Heartbeat:Connect(bz)
            bu = f.Heartbeat:Connect(bC)
        elseif not bE and bu then
            bu:Disconnect()
            bv:Disconnect()

            bu = nil
            bv = nil
            br = {}
        end
    end

    local bE = {
        am:AddToggle({
            Name = 'Auto Backstab',
            Callback = function(bE)
                bq.Enabled = bE

                bD()
            end,
        }),
        am:AddDropdown({
            Name = 'Backstab Type',
            Options = {
                'Teleport',
                'Lerp',
                'just auto stab (if its on)',
            },
            Default = 'Teleport',
            Callback = function(bE)
                bq.Type = bE
            end,
        }),
        am:AddSlider({
            Name = 'Trigger Distance',
            Min = 3,
            Max = 30,
            Default = 8,
            Callback = function(bE)
                bq.MaxDist = bE
            end,
        }),
        am:AddToggle({
            Name = 'Enable Prediction',
            Callback = function(bE)
                bq.Prediction = bE
            end,
        }),
        am:AddToggle({
            Name = 'GlideStab',
            Callback = function(bE)
                bq.GlideStab = bE

                bD()
            end,
        }),
        am:AddToggle({
            Name = 'Killer Noclip',
            Callback = function(bE)
                bq.KillerNoclip = bE
            end,
        }),
    }

    am:AddList{
        Name = 'Two Time',
        Elems = bE,
    }

    local bF = nil
    local bG = nil

    function Auto_CoinFlip_FUNC()
        if bF then
            bF:Disconnect()

            bF = nil
        end
        if bG then
            task.cancel(bG)

            bG = nil
        end

        local bH = false
        local bI = nil

        local function bJ()
            if bG then
                task.cancel(bG)
            end

            bG = task.spawn(function()
                while task.wait(1.85) do
                    if not D.AutoCoinFlip then
                        break
                    end
                    if not bH then
                        break
                    end
                    if bI and bI.Text ~= '3' then
                        O('CoinFlip')
                    end
                end
            end)
        end

        if D.AutoCoinFlip then
            if r.Character and r.Character.Name == 'Chance' then
                bH = true
                bI = r.PlayerGui.MainUI.AbilityContainer.Shoot.Charges

                bJ()
            end

            bF = r.CharacterAdded:Connect(function(bK)
                bH = false

                if bG then
                    task.cancel(bG)

                    bG = nil
                end
                if bK.Name == 'Chance' then
                    bH = true

                    task.wait(2)

                    local bL = c:GetPlayerFromCharacter(bK)

                    bI = bL.PlayerGui.MainUI.AbilityContainer.Shoot.Charges

                    bJ()
                end
            end)
        end
    end

    local bH = nil
    local bI = nil
    local bJ = nil

    function Shoot_Aim_helper_FUNC()
        local bK = {}
        local bL, bM = pcall(function()
            return require(u.Survivors.Chance.Config)
        end)

        if not bL or not bM then
            return
        end

        table.insert(bK, bM.Animations['AimGun'])

        local bN = u.Skins.Survivors:FindFirstChild('Chance')

        if bN then
            for bO, bP in pairs(bN:GetChildren())do
                if bP:FindFirstChild('Config') then
                    local bQ = require(bP.Config)

                    if bQ and bQ.Animations then
                        table.insert(bK, bQ.Animations['AimGun'])
                    end
                end
            end
        end
        if bH then
            bH:Disconnect()

            bH = nil
        end
        if bI then
            bI:Disconnect()

            bI = nil
        end
        if bJ then
            bJ:Disconnect()

            bJ = nil
        end
        if not D.Shoot_Aim_helper then
            V('Shoot')

            return
        end

        local function bO()
            local bP = r.Character and r.Character:FindFirstChild('Humanoid')

            if bP then
                bH = bP.AnimationPlayed:Connect(function(bQ)
                    if bQ.Animation and table.find(bK, bQ.Animation.AnimationId) then
                        task.spawn(function()
                            if D.Shoot_360_Spin then
                                local bR = r.Character and r.Character:FindFirstChild('HumanoidRootPart')

                                if bR then
                                    local bS = 0.5
                                    local bT = tick()
                                    local bU

                                    bU = f.RenderStepped:Connect(function()
                                        if not bR or not bR.Parent then
                                            bU:Disconnect()

                                            return
                                        end

                                        local bV = tick() - bT

                                        if bV <= bS then
                                            local bW = bV / bS
                                            local bX = math.rad(360 * bW)

                                            bR.CFrame = CFrame.new(bR.Position) * CFrame.Angles(0, bX, 0)
                                        else
                                            bU:Disconnect()
                                        end
                                    end)

                                    task.wait(bS)
                                end
                            end

                            W('Shoot', D.Shoot_Aim_helper_method or 'HumanoidRoot Lock')
                            task.wait(D.Shoot_Aim_helper_look_loock)
                            V('Shoot')
                        end)
                    end
                end)
            end
        end

        bO()

        bI = r.CharacterAdded:Connect(function()
            task.wait(1)
            bO()
        end)
        bJ = r.CharacterRemoving:Connect(function()
            if bH then
                bH:Disconnect()

                bH = nil
            end

            V('Shoot')
        end)
    end

    local bK = false
    local bL = false
    local bM = 2
    local bN = false

    local function bO()
        if bN then
            return
        end

        bN = true

        o.namecall.add(function(bP, bQ, bR)
            if bL and not bK and bQ == 'FireServer' and bP == y then
                local bS = bR[1]
                local bT = r.Name .. 'ChanceFireShot'

                if type(bS) == 'string' and bS == bT then
                    task.delay(bM, function()
                        local bU = r.Character
                        local bV = bU and bU:FindFirstChild('HumanoidRootPart')

                        if bV then
                            bK = true

                            local bW = bV.CFrame.LookVector
                            local bX = {
                                Vector3.new(bW.X, bW.Y, bW.Z),
                            }

                            y:FireServer(bS, bX)

                            bK = false
                        end
                    end)

                    return false
                end
            end

            return true
        end)
    end

    local bP = {
        am:AddDropdown({
            Name = 'Aim method',
            Options = {
                'HumanoidRoot Lock',
                'HumanoidRoot Lock + Camera Lock',
            },
            Default = D.Shoot_Aim_helper_method,
            Callback = function(bP)
                D.Shoot_Aim_helper_method = bP
            end,
        }),
        am:AddToggle({
            Name = 'Shoot Aim helper',
            Callback = function(bP)
                D.Shoot_Aim_helper = bP

                Shoot_Aim_helper_FUNC()
            end,
        }),
        am:AddSlider({
            Name = 'Lock Aim (seconds)',
            Min = 1,
            Max = 2,
            Default = D.Shoot_Aim_helper_look_loock,
            Callback = function(bP)
                D.Shoot_Aim_helper_look_loock = bP
            end,
        }),
        am:AddToggle({
            Name = 'Shoot 360 Spin',
            Callback = function(bP)
                D.Shoot_360_Spin = bP
            end,
        }),
        am:AddToggle({
            Name = 'Auto Coin Flip',
            Callback = function(bP)
                D.AutoCoinFlip = bP

                Auto_CoinFlip_FUNC()
            end,
        }),
        am:AddToggle({
            Name = 'Chance Hitbox Storing',
            Callback = function(bP)
                bL = bP

                if bP then
                    bO()
                end
            end,
        }),
        am:AddInput({
            Name = 'Storing Delay (seconds)',
            Default = tostring(bM),
            SaveUserText = true,
            Callback = function(bP)
                bM = tonumber(bP) or 2
            end,
        }),
    }

    am:AddList{
        Name = 'Chance',
        Elems = bP,
    }

    local bQ = nil
    local bR = nil
    local bS = nil
    local bT = 0

    D.Auto_Slash_Delay = D.Auto_Slash_Delay or 0.1
    D.Auto_Slash_TP = D.Auto_Slash_TP or false
    D.Auto_Slash_TP_Dist = D.Auto_Slash_TP_Dist or 3.5

    function Shedletsky_Auto_Slash_FUNC()
        if bQ then
            bQ:Disconnect()

            bQ = nil
        end
        if bR then
            bR:Disconnect()

            bR = nil
        end
        if bS then
            bS:Disconnect()

            bS = nil
        end
        if not D.Auto_Slash_Shad then
            if V then
                V('Slash')
            end

            return
        end

        local bU = nil
        local bV = false

        local function bW()
            bS = f.Heartbeat:Connect(function()
                if bV then
                    return
                end

                local bX = L()

                if not bX then
                    return
                end
                if bU and bU.Text ~= '' then
                    return
                end
                if tick() - bT < D.Auto_Slash_Delay then
                    return
                end

                local bY = nil
                local bZ = D.Auto_Slash_Shad_Dis

                for b_, b0 in pairs(A:GetChildren())do
                    if b0:IsA('Model') then
                        local b1 = b0:FindFirstChild('HumanoidRootPart')
                        local b2 = b0:FindFirstChild('Humanoid')

                        if b1 and b2 and b2.Health > 0 then
                            local b3 = (bX.Position - b1.Position).Magnitude

                            if b3 < bZ then
                                bZ = b3
                                bY = b1
                            end
                        end
                    end
                end

                if bY then
                    bV = true
                    bT = tick()

                    local b_ = bY.Parent

                    if D.ShedSlashAimbot and W then
                        W('Slash', 'HumanoidRoot Lock', b_)
                    end
                    if D.Auto_Slash_TP then
                        local b0 = D.Auto_Slash_TP_Dist
                        local b1 = bY.AssemblyLinearVelocity

                        if b1.Magnitude > 100 then
                            b1 = Vector3.zero
                        end

                        local b2 = bY.Position + b1 * 0.12
                        local b3 = b2 - bY.CFrame.LookVector * b0

                        bX.CFrame = CFrame.lookAt(b3, b2)
                    end

                    O('Slash')
                    task.delay(1, function()
                        if V then
                            V('Slash')
                        end

                        bV = false
                    end)
                end
            end)
        end
        local function bX()
            if bS then
                bS:Disconnect()

                bS = nil
            end
            if V then
                V('Slash')
            end
        end

        if r.Character and r.Character.Name == 'Shedletsky' then
            bU = r.PlayerGui.MainUI.AbilityContainer.Slash.CooldownTime

            bW()
        end

        bQ = r.CharacterAdded:Connect(function(bY)
            task.wait(0.5)

            if bY.Name == 'Shedletsky' then
                task.wait(1)

                bU = r.PlayerGui.MainUI.AbilityContainer.Slash.CooldownTime

                bX()
                bW()
            end
        end)
        bR = r.CharacterRemoving:Connect(function()
            bX()
        end)
    end

    local function bU(bV, bW)
        if type(bV) ~= 'string' or type(bW) ~= 'string' then
            return false
        end
        if bV == bW then
            return true
        end

        local bX = bV:match('%d+$')
        local bY = bW:match('%d+$')

        return bX ~= nil and bX == bY
    end
    local function bV()
        local bW = r.Character
        local bX = {}

        if not bW then
            return bX
        end

        local bY, bZ = pcall(function()
            return require(d.Assets.Survivors[bW.Name].Config)
        end)

        if not bY or type(bZ) ~= 'table' then
            bY, bZ = pcall(function()
                return require(d.Assets.Killers[bW.Name].Config)
            end)
        end
        if not bY or type(bZ) ~= 'table' then
            return bX
        end

        local b_ = bZ.Animations or {}

        for b0, b1 in ipairs({
            'Slash',
            'SlashStart',
            'SlashAttack',
            'Attack',
            'Punch',
            'ParryPunch',
        })do
            local b2 = b_[b1]

            if type(b2) == 'string' then
                bX[#bX + 1] = b2
            elseif type(b2) == 'table' then
                for b3, b4 in ipairs(b2)do
                    if type(b4) == 'string' then
                        bX[#bX + 1] = b4
                    end
                end
            end
        end

        return bX
    end

    function o.buildSlashControls(bW)
        local bX = {}

        bX[#bX + 1] = bW:AddToggle({
            Name = 'Auto Slash 360',
            Description = 'Spins your character on hit',
            Default = D.AutoSlash360,
            Callback = function(bY)
                D.AutoSlash360 = bY

                if o.RefreshSlashEffects then
                    o.RefreshSlashEffects()
                end
            end,
        })
        bX[#bX + 1] = bW:AddSlider({
            Name = '360 Duration',
            Min = 0.1,
            Max = 1.5,
            Default = D.AutoSlash360_Duration or 0.35,
            Callback = function(bY)
                D.AutoSlash360_Duration = bY
            end,
        })
        bX[#bX + 1] = bW:AddSlider({
            Name = '360 Delay',
            Min = 0,
            Max = 1.5,
            Default = D.AutoSlash360_Delay or 0.55,
            Callback = function(bY)
                D.AutoSlash360_Delay = bY
            end,
        })
        bX[#bX + 1] = bW:AddToggle({
            Name = 'Slash Lunge',
            Description = 'Pulls you forward on hit',
            Default = D.SlashLunge,
            Callback = function(bY)
                D.SlashLunge = bY

                if o.RefreshSlashEffects then
                    o.RefreshSlashEffects()
                end
            end,
        })
        bX[#bX + 1] = bW:AddSlider({
            Name = 'Lunge Power',
            Min = 10,
            Max = 120,
            Default = D.SlashLungePower or 45,
            Callback = function(bY)
                D.SlashLungePower = bY
            end,
        })

        return bX
    end
    function o.buildOverrideHitControls(bW)
        local bX = {}

        bX[#bX + 1] = bW:AddToggle({
            Name = 'Walkspeed Override TP Hit',
            Description = 'Jumps behind survivor on override',
            Default = D.OverrideTPHit,
            Callback = function(bY)
                if o.SetOverrideTPHit then
                    o.SetOverrideTPHit(bY)
                end
            end,
        })
        bX[#bX + 1] = bW:AddSlider({
            Name = 'Override TP Range',
            Min = 5,
            Max = 60,
            Default = D.OverrideTP_Range or 30,
            Callback = function(bY)
                D.OverrideTP_Range = bY
            end,
        })
        bX[#bX + 1] = bW:AddSlider({
            Name = 'Min Speed To Trigger',
            Min = 20,
            Max = 120,
            Default = D.OverrideTP_MinSpeed or 45,
            Callback = function(bY)
                D.OverrideTP_MinSpeed = bY
            end,
        })

        return bX
    end
    function o.buildM1VisualizerControls(bW)
        local bX = {}

        bX[#bX + 1] = bW:AddToggle({
            Name = 'M1 Hitbox Visualizer',
            Description = 'Shows your M1 hitbox',
            Default = D.M1Visualizer,
            Callback = function(bY)
                if o.SetM1Visualizer then
                    o.SetM1Visualizer(bY)
                end
            end,
        })
        bX[#bX + 1] = bW:AddDropdown({
            Name = 'M1 Hitbox Material',
            Options = {
                'ForceField',
                'Neon',
                'Plastic',
                'Glass',
                'SmoothPlastic',
            },
            Default = 'ForceField',
            Callback = function(bY)
                D.M1VisualizerMaterial = Enum.Material[bY] or Enum.Material.ForceField
            end,
        })
        bX[#bX + 1] = bW:AddSlider({
            Name = 'M1 Hitbox Transparency',
            Min = 0.1,
            Max = 1,
            Default = D.M1VisualizerTransparency or 0.7,
            Callback = function(bY)
                D.M1VisualizerTransparency = bY
            end,
        })

        return bX
    end

    local function bW(bX)
        local bY = r.Character
        local bZ = bY and bY:FindFirstChild('HumanoidRootPart')

        if not bZ then
            return
        end

        local b_ = os.clock()
        local b0

        b0 = f.RenderStepped:Connect(function()
            local b1 = r.Character and r.Character:FindFirstChild('HumanoidRootPart')

            if not b1 or not b1.Parent then
                b0:Disconnect()

                return
            end

            local b2 = os.clock() - b_

            if b2 >= bX then
                b0:Disconnect()

                return
            end

            local b3 = math.rad(360 * (b2 / bX))

            b1.CFrame = CFrame.new(b1.Position) * CFrame.Angles(0, b3, 0)
        end)
    end
    local function bX()
        local bY = r.Character
        local bZ = bY and bY:FindFirstChild('HumanoidRootPart')

        if not bZ then
            return
        end

        local b_ = D.SlashLungePower or 45
        local b0 = Instance.new('BodyVelocity')

        b0.Name = 'CursedsakenLunge'
        b0.MaxForce = Vector3.new(100000, 0, 100000)

        local b1 = bZ.CFrame.LookVector

        b0.Velocity = Vector3.new(b1.X, 0, b1.Z).Unit * b_
        b0.Parent = bZ

        task.delay(0.16, function()
            if b0 and b0.Parent then
                b0:Destroy()
            end
        end)
    end

    local bY, bZ

    local function b_()
        if bY then
            bY:Disconnect()

            bY = nil
        end
        if bZ then
            bZ:Disconnect()

            bZ = nil
        end
        if not (D.AutoSlash360 or D.SlashLunge) then
            return
        end

        local function b0(b1)
            if not b1 then
                return
            end

            local b2 = b1:FindFirstChildOfClass('Humanoid')

            if not b2 then
                return
            end

            local b3 = bV()

            if #b3 == 0 then
                return
            end

            bY = b2.AnimationPlayed:Connect(function(b4)
                if not b4.Animation then
                    return
                end

                local b5 = false

                for b6, b7 in ipairs(b3)do
                    if bU(b4.Animation.AnimationId, b7) then
                        b5 = true

                        break
                    end
                end

                if not b5 then
                    return
                end
                if D.AutoSlash360 then
                    local b6 = D.AutoSlash360_Delay or 0.55
                    local b7 = D.AutoSlash360_Duration or 0.35

                    task.delay(b6, function()
                        if D.AutoSlash360 then
                            bW(b7)
                        end
                    end)
                end
                if D.SlashLunge then
                    task.delay(0.05, function()
                        if D.SlashLunge then
                            bX()
                        end
                    end)
                end
            end)
        end

        b0(r.Character)

        bZ = r.CharacterAdded:Connect(function(b1)
            task.wait(0.5)
            b0(b1)
        end)
    end

    local b0 = {
        am:AddToggle({
            Name = 'Auto Slash',
            Callback = function(b0)
                D.Auto_Slash_Shad = b0

                Shedletsky_Auto_Slash_FUNC()
            end,
        }),
        am:AddToggle({
            Name = 'Slash Aimbot',
            Default = D.ShedSlashAimbot,
            Callback = function(b0)
                D.ShedSlashAimbot = b0

                if not b0 and V then
                    V('Slash')
                end
            end,
        }),
        am:AddSlider({
            Name = 'Auto Slash Delay',
            Min = 0,
            Max = 3,
            Default = D.Auto_Slash_Delay,
            Callback = function(b0)
                D.Auto_Slash_Delay = b0
            end,
        }),
        am:AddSlider({
            Name = 'Auto Slash Distance(studs)',
            Min = 1,
            Max = 30,
            Default = D.Auto_Slash_Shad_Dis,
            Callback = function(b0)
                D.Auto_Slash_Shad_Dis = b0
            end,
        }),
        am:AddToggle({
            Name = 'TP Slash (Teleport Behind)',
            Default = D.Auto_Slash_TP,
            Callback = function(b0)
                D.Auto_Slash_TP = b0
            end,
        }),
        am:AddSlider({
            Name = 'TP Behind Distance',
            Min = 1,
            Max = 10,
            Default = D.Auto_Slash_TP_Dist,
            Callback = function(b0)
                D.Auto_Slash_TP_Dist = b0
            end,
        }),
    }

    for b1, b2 in ipairs(o.buildSlashControls(am))do
        b0[#b0 + 1] = b2
    end

    am:AddList{
        Name = 'Shedletsky',
        Elems = b0,
    }

    local b1 = {
        isActive = false,
        oldIsOnScreen = nil,
        oldIsCharWithinRadius = nil,
        targetRadiusFunc = nil,
    }

    local function b2()
        local b3, b4 = pcall(function()
            return require(d.Modules.Utilities.Util)
        end)

        if not b3 and v then
            local b5 = v:FindFirstChild('Util', true)

            if b5 then
                b3, b4 = pcall(require, b5)
            end
        end

        local b5, b6 = pcall(function()
            return require(u.Survivors.Dusekkar.Behavior)
        end)

        if not b5 then
            local b7 = u.Survivors:FindFirstChild('Dusekkar')
            local b8 = b7 and b7:FindFirstChild('Behavior')

            if b8 then
                b5, b6 = pcall(require, b8)
            end
        end
        if not (b3 and b5 and b4 and b6) then
            return
        end
        if not b1.targetRadiusFunc then
            b1.targetRadiusFunc = debug.getupvalue(b6.Created, 3)
        end
        if not b1.isActive then
            b1.oldIsOnScreen = hookfunction(b4.IsOnScreen, function()
                return true
            end)
            b1.oldIsCharWithinRadius = hookfunction(b1.targetRadiusFunc, function()
                return true, 0
            end)
        else
            if b1.oldIsOnScreen then
                hookfunction(b4.IsOnScreen, b1.oldIsOnScreen)

                b1.oldIsOnScreen = nil
            end
            if b1.oldIsCharWithinRadius then
                hookfunction(b1.targetRadiusFunc, b1.oldIsCharWithinRadius)

                b1.oldIsCharWithinRadius = nil
            end
        end

        b1.isActive = not b1.isActive
    end

    local b3 = not k.MouseEnabled
    local b4 = 'Killer'
    local b5 = true
    local b6 = 0.2
    local b7 = {
        ['77894750279891'] = true,
        ['118933622288262'] = true,
    }
    local b8 = {
        enabled = false,
        isUsingPlasmaBeam = false,
        conns = {},
    }

    local function b9()
        if not b8.enabled then
            return nil
        end

        local ca = r.Character

        if not ca or not ca.PrimaryPart then
            return nil
        end

        local cb = workspace.CurrentCamera
        local cc = nil
        local cd = math.huge
        local ce = {}

        if b4 ~= 'Survivor' then
            for cf, cg in ipairs(A:GetChildren())do
                table.insert(ce, cg)
            end
        end
        if b4 ~= 'Killer' then
            for cf, cg in ipairs(B:GetChildren())do
                table.insert(ce, cg)
            end
        end

        local cf = RaycastParams.new()

        cf.FilterType = Enum.RaycastFilterType.Blacklist
        cf.FilterDescendantsInstances = {ca}
        cf.IgnoreWater = true

        for cg, ch in ipairs(ce)do
            if ch.Name == 'Dusekkar' and ca.Name == 'Dusekkar' then
                continue
            end
            if ch and ch.PrimaryPart then
                local ci, cj = cb:WorldToViewportPoint(ch.PrimaryPart.Position)

                if cj then
                    local ck = (cb.CFrame.Position - ch.PrimaryPart.Position).Magnitude
                    local cl = ch.PrimaryPart.Position - cb.CFrame.Position

                    if cl.Magnitude > 0.05 then
                        local cm = cl.Unit * 500
                        local cn = workspace:Raycast(cb.CFrame.Position, cm, cf)

                        if cn and cn.Instance:IsDescendantOf(ch) and ck < cd then
                            cd = ck
                            cc = ch
                        end
                    end
                end
            end
        end

        return cc
    end
    local function ca(cb, cc)
        if not cb or not cb.PrimaryPart then
            return nil
        end

        local cd = cb.PrimaryPart.Position

        if not b5 or b6 <= 0 then
            return cd
        end

        local ce = Vector3.new()

        if cb.PrimaryPart:IsA('BasePart') then
            ce = cb.PrimaryPart.Velocity
        end

        local cf = cb:FindFirstChildOfClass('Humanoid')

        if cf and cf.MoveDirection then
            ce += (cf.MoveDirection * cf.WalkSpeed)
        end

        local cg = (cd - cc).Magnitude / 500
        local ch = cd + (ce * cg * b6)

        if cb.PrimaryPart.Velocity.Y < 0 then
            ch += Vector3.new(0, -2 * b6, 0)
        end

        return ch
    end
    local function cb()
        if not (b8.enabled and b8.isUsingPlasmaBeam) then
            return
        end

        local cc = r.Character

        if not cc or cc.Name ~= 'Dusekkar' then
            return
        end

        local cd = cc:FindFirstChild('HumanoidRootPart')

        if not cd then
            return
        end

        local ce = b9()

        if not ce then
            return
        end

        local cf = workspace.CurrentCamera
        local cg = ca(ce, cf.CFrame.Position)

        if not cg then
            return
        end

        local ch = cg + Vector3.new(0, 1.5, 0)

        cf.CFrame = CFrame.new(cf.CFrame.Position, ch)
        cd.CFrame = CFrame.new(cd.Position, Vector3.new(ch.X, cd.Position.Y, ch.Z))
    end
    local function cc(cd)
        local ce = cd:WaitForChild('Humanoid', 5)

        if not ce then
            return
        end

        local cf = ce:FindFirstChildOfClass('Animator')

        if not cf then
            return
        end
        if b8.conns.anim then
            b8.conns.anim:Disconnect()
        end

        b8.conns.anim = cf.AnimationPlayed:Connect(function(cg)
            for ch in pairs(b7)do
                if tostring(cg.Animation.AnimationId):find(ch) then
                    if b8.enabled then
                        b8.isUsingPlasmaBeam = true

                        local function ci()
                            b8.isUsingPlasmaBeam = false
                        end

                        cg.Stopped:Once(ci)
                        cg.Ended:Once(ci)
                    end

                    break
                end
            end
        end)
    end
    local function cd()
        local ce, cf = pcall(require, x)

        if not (ce and cf and cf.SetConnection) then
            return
        end

        cf:SetConnection('GetMousePosition', 'REMOTE_FUNCTION', function()
            local cg = b9()

            if cg and cg.PrimaryPart then
                local ch = ca(cg, workspace.CurrentCamera.CFrame.Position)

                if ch then
                    return ch
                end

                return cg.PrimaryPart.Position
            end

            return r:GetMouse().Hit.Position
        end)
    end
    local function ce(cf)
        if cf.Name == 'Dusekkar' then
            task.wait(1)

            if not b3 then
                cd()
            else
                cc(cf)

                if not b8.conns.render then
                    b8.conns.render = f.RenderStepped:Connect(cb)
                end
            end
        else
            b8.isUsingPlasmaBeam = false

            if b8.conns.render then
                b8.conns.render:Disconnect()

                b8.conns.render = nil
            end
        end
    end
    local function cf(cg)
        b8.enabled = cg

        if cg then
            if not b8.conns.charAdded then
                b8.conns.charAdded = r.CharacterAdded:Connect(ce)
            end
            if r.Character then
                ce(r.Character)
            end
            if k.TouchEnabled then
                Q({
                    name = 'DusekkarAimTarget',
                    text = 'Target: ' .. b4,
                    size = UDim2.new(0, 150, 0, 40),
                    position = UDim2.new(0.5, -75, 0.8, 0),
                    backgroundColor3 = Color3.fromRGB(20, 20, 20),
                    onClick = function(ch)
                        if b4 == 'Killer' then
                            b4 = 'Survivor'
                        else
                            b4 = 'Killer'
                        end

                        ch.Text = 'Target: ' .. b4
                    end,
                })
            end
        else
            for ch, ci in pairs(b8.conns)do
                ci:Disconnect()
            end

            b8.conns = {}
            b8.isUsingPlasmaBeam = false

            R('DusekkarAimTarget')
        end
    end

    local cg = {
        am:AddToggle({
            Name = 'Plasma Beam Aim',
            Callback = cf,
        }),
        am:AddDropdown({
            Name = 'Aim Target',
            Options = {
                'Killer',
                'Survivor',
                'Nearest',
            },
            Callback = function(cg)
                b4 = cg

                local ch = S('DusekkarAimTarget')

                if ch then
                    ch.updateText('Target: ' .. cg)
                end
            end,
        }),
        am:AddSlider({
            Name = 'Prediction (seconds)',
            Min = 0,
            Max = 1,
            Default = 0.2,
            Callback = function(cg)
                b6 = cg
            end,
        }),
        am:AddToggle({
            Name = 'Protection Wallbang (rage use on own risk)',
            Callback = b2,
        }),
    }

    am:AddList{
        Name = 'Dusekkar',
        Elems = cg,
    }
end

local ao = ag:AddTab('Killers', 'Killer')

local function ap(aq)
    if aq == 'Noli' then
        return 'Stab'
    elseif aq == 'c00lkidd' then
        return 'Punch'
    elseif aq == 'Sixer' then
        return 'Carving Slash'
    else
        return 'Slash'
    end
end

do
    local function aq(ar)
        local as = ap(ar)

        return buffer.fromstring(string.pack('<Bi4', 3, #as) .. as)
    end

    local ar = {
        Enabled = false,
        Distance = 15,
        FacingCheck = false,
        AutoLock = false,
        Prediction = 0.1,
        AimMethod = 'HRP + Camera Lock',
        LockDuration = 0.7,
        Smoothness = 0.08,
        HumanizeRadius = 1.2,
    }
    local as = nil
    local at = 0
    local au = 0
    local av = nil

    local function aw()
        if as then
            as:Disconnect()

            as = nil
        end
        if not ar.Enabled then
            return
        end

        as = f.Heartbeat:Connect(function()
            if T() ~= 'Killers' then
                return
            end

            local ax = r.Character

            if not ax then
                return
            end

            local ay = ax:FindFirstChild('HumanoidRootPart')

            if not ay then
                return
            end

            local az = os.clock()

            if ar.AutoLock and az < au and av and av.Parent then
                local aA = av.Position
                local aB = av.AssemblyLinearVelocity or Vector3.zero
                local aC = az * 2.5
                local aD = Vector3.new(math.noise(aC, 0, 0), math.noise(0, aC, 0), math.noise(0, 0, aC)) * ar.HumanizeRadius
                local aE = aA + (aB * ar.Prediction) + aD
                local aF = ar.AimMethod
                local aG = ar.Smoothness

                if aF == 'HRP' or aF == 'HRP + Camera Lock' then
                    local aH = CFrame.lookAt(ay.Position, Vector3.new(aE.X, ay.Position.Y, aE.Z))

                    ay.CFrame = ay.CFrame:Lerp(aH, aG)
                end
                if aF == 'Camera Lock' or aF == 'HRP + Camera Lock' then
                    local aH = CFrame.lookAt(t.CFrame.Position, aE)

                    t.CFrame = t.CFrame:Lerp(aH, aG)
                end
            end
            if az - at < 1.9 then
                return
            end

            local aA = nil
            local aB = ar.Distance
            local aC = ay.Position

            for aD, aE in pairs(B:GetChildren())do
                local aF = aE:FindFirstChild('HumanoidRootPart')
                local aG = aE:FindFirstChild('Humanoid')

                if aF and aG and aG.Health > 0 then
                    local aH = (aF.Position - aC).Magnitude

                    if aH <= aB then
                        aB = aH
                        aA = aF
                    end
                end
            end

            if aA then
                local aD = true

                if ar.FacingCheck then
                    local aE = aA.Position.X - aC.X
                    local aF = aA.Position.Z - aC.Z
                    local aG = math.sqrt(aE * aE + aF * aF)

                    if aG > 0 then
                        local aH = ay.CFrame.LookVector
                        local aI = ((aE / aG) * aH.X) + ((aF / aG) * aH.Z)

                        if aI < 0.4 then
                            aD = false
                        end
                    end
                end
                if aD then
                    at = az

                    y:FireServer('UseActorAbility', {
                        aq(ax.Name),
                    })

                    if ar.AutoLock then
                        av = aA
                        au = az + ar.LockDuration
                    end
                end
            end
        end)
    end

    ao:AddSection('Auto M1')
    ao:AddToggle({
        Name = 'Enable Auto M1',
        Callback = function(ax)
            ar.Enabled = ax

            aw()
        end,
    })
    ao:AddToggle({
        Name = 'Facing Check',
        Callback = function(ax)
            ar.FacingCheck = ax
        end,
    })
    ao:AddToggle({
        Name = 'Auto Lock (On Attack)',
        Callback = function(ax)
            ar.AutoLock = ax
        end,
    })
    ao:AddDropdown({
        Name = 'Aim Method',
        Description = 'Choose aim method',
        Options = {
            'HRP',
            'Camera Lock',
            'HRP + Camera Lock',
        },
        Default = ar.AimMethod,
        Callback = function(ax)
            ar.AimMethod = ax
        end,
    })
    ao:AddSlider({
        Name = 'Aim Lock Duration',
        Min = 0.1,
        Max = 3,
        Default = 0.7,
        Callback = function(ax)
            ar.LockDuration = ax
        end,
    })
    ao:AddSlider({
        Name = 'Aim Smoothness (Legit)',
        Min = 0.01,
        Max = 0.15,
        Default = 0.05,
        Callback = function(ax)
            ar.Smoothness = ax
        end,
    })
    ao:AddSlider({
        Name = 'Auto Lock Prediction',
        Min = 0,
        Max = 1,
        Default = 0.1,
        Callback = function(ax)
            ar.Prediction = ax
        end,
    })
    ao:AddSlider({
        Name = 'Attack Distance',
        Min = 5,
        Max = 30,
        Default = 15,
        Callback = function(ax)
            ar.Distance = ax
        end,
    })
end
do
    local aq = {
        Enabled = false,
        Radius = 18,
        Cooldown = 0.8,
    }
    local ar = {
        ['JohnDoe'] = '\3\b\0\0\0' .. '404Error',
        ['Slasher'] = '\3\n\0\0\0RagingPace',
    }
    local as = {}
    local at = {}
    local au = 0

    local function av()
        if not aq.Enabled then
            return
        end
        if tick() - au < aq.Cooldown then
            return
        end

        local aw = r.Character

        if not aw then
            return
        end

        local ax = ar[aw.Name]

        if ax and y then
            y:FireServer('UseActorAbility', {
                buffer.fromstring(ax),
            })

            au = tick()
        end
    end
    local function aw(ax)
        local ay = tostring(ax.SoundId):match('%d+')

        if ay and J.TriggerSounds[ay] then
            local az = J.ChanceSounds[ay] and 75 or aq.Radius
            local aA = ad({
                Folder = B,
                MaxDist = az,
                IgnoreSelf = true,
            })

            if aA then
                av()
            end
        end
    end

    o.sounds.on(aw)

    local function ax(ay)
        o.disconnectAll(at)
    end

    ao:AddSection('Auto Dodge')
    ao:AddToggle({
        Name = 'Auto Raging Pace/404',
        Description = 'Punch/Slash/Dagger/Shoot/Axe',
        Callback = function(ay)
            aq.Enabled = ay

            ax(ay)
        end,
    })
    ao:AddSlider({
        Name = 'Dodge Radius',
        Min = 5,
        Max = 40,
        Default = 18,
        Callback = function(ay)
            aq.Radius = ay
        end,
    })
    ao:AddSection('Anti Backstab')
end
do
    local aq = {
        Enabled = false,
        ShowCone = false,
        Mode = 'Behind',
        Range = 10,
        Angle = 90,
    }
    local ar = {
        ['99820161736138'] = true,
        ['86710781315432'] = true,
        ['144352131'] = true,
    }
    local as = {}
    local at = {}
    local au = nil
    local av = {}
    local aw = function(aw, ax)
        if not av[aw] then
            local ay = Instance.new('Part')

            ay.Anchored = true
            ay.CanCollide = false
            ay.CanTouch = false
            ay.CanQuery = false
            ay.CastShadow = false
            ay.Material = Enum.Material.Neon
            ay.Shape = ax and Enum.PartType.Cylinder or Enum.PartType.Block
            ay.Parent = workspace
            av[aw] = ay
        end

        return av[aw]
    end
    local ax = function()
        for ax, ay in pairs(av)do
            ay.Transparency = 1
        end
    end
    local ay = function(ay, az, aA, aB)
        local aC = aw(ay, false)
        local aD = (aA - az).Magnitude

        aC.Size = Vector3.new(0.08, 0.08, aD)
        aC.CFrame = CFrame.lookAt(az, aA) * CFrame.new(0, 0, -aD / 2)
        aC.Color = aB
        aC.Transparency = 0
    end
    local az = function(az, aA, aB, aC)
        local aD = aw(az, true)

        aD.Size = Vector3.new(0.05, aB * 2, aB * 2)
        aD.CFrame = CFrame.new(aA) * CFrame.Angles(0, 0, math.rad(90))
        aD.Color = aC
        aD.Transparency = 0.7
    end
    local aA = function(aA, aB, aC)
        local aD = aw(aA, false)

        aD.Size = Vector3.new(0.5, 0.5, 0.5)
        aD.CFrame = CFrame.new(aB)
        aD.Color = aC
        aD.Transparency = 0

        return aD
    end
    local aB = function()
        local aB = {}

        for aC, aD in ipairs(B:GetChildren())do
            if aD:IsA('Model') then
                local aE = string.lower(aD.Name):gsub('%s+', '')

                if aE == 'twotime' and aD:FindFirstChild('HumanoidRootPart') then
                    table.insert(aB, aD)
                end
            end
        end

        return aB
    end
    local aC = false
    local aD = nil
    local aE = function()
        local aE = r.Character
        local aF = aE and aE:FindFirstChild('HumanoidRootPart')

        if not aF then
            return
        end

        local aG = aB()

        aC = false
        aD = nil

        local aH = math.huge

        for aI, aJ in ipairs(aG)do
            local aK = aJ:FindFirstChild('HumanoidRootPart')

            if aK then
                local aL = (aK.Position - aF.Position).Magnitude
                local aM = false

                if aq.Mode == 'Around' then
                    if aL <= aq.Range then
                        aM = true
                    end
                elseif aq.Mode == 'Behind' then
                    if aL <= aq.Range then
                        local aN = aF.CFrame.LookVector
                        local aO = aK.Position - aF.Position
                        local aP = aO.Magnitude > 0.05 and aO.Unit or (-aN)
                        local aQ = -aN
                        local aR = aQ:Dot(aP)
                        local aS = math.deg(math.acos(math.clamp(aR, -1, 1)))

                        if aS <= aq.Angle / 2 then
                            aM = true
                        end
                    end
                end
                if aM then
                    aC = true

                    if aL < aH then
                        aH = aL
                        aD = aJ
                    end
                elseif not aD then
                    aD = aJ
                end
            end
        end

        if aq.ShowCone then
            local aI = aD and aD:FindFirstChild('HumanoidRootPart')
            local aJ = aI and aI.Position or nil

            if aq.Mode == 'Around' then
                aw('FrameCenterToLeft').Transparency = 1
                aw('FrameCenterToRight').Transparency = 1
                aw('CP_Center').Transparency = 1
                aw('CP_Left').Transparency = 1
                aw('CP_Right').Transparency = 1
                aw('LineToT_Center').Transparency = 1
                aw('LineToT_Left').Transparency = 1
                aw('LineToT_Right').Transparency = 1

                local aK = aC and Color3.fromRGB(50, 255, 50) or Color3.fromRGB(255, 50, 50)

                az('MainCircle', aF.Position - Vector3.new(0, 0.8, 0), aq.Range, aK)
            elseif aq.Mode == 'Behind' then
                aw('MainCircle', true).Transparency = 1

                local aK = -aF.CFrame.LookVector
                local aL = aF.CFrame.LookVector
                local aM = math.rad(aq.Angle / 2)
                local aN = aF.Position + aK * aq.Range - Vector3.new(0, 0.8, 0)
                local aO = (CFrame.new(Vector3.zero, aL) * CFrame.Angles(0, aM, 0)).LookVector
                local aP = (CFrame.new(Vector3.zero, aL) * CFrame.Angles(0, -aM, 0)).LookVector
                local aQ = aq.Range * (90 / math.max(aq.Angle, 10))
                local aR = aN + aO * aQ
                local aS = aN + aP * aQ
                local aT = Color3.fromRGB(255, 255, 0)

                ay('FrameCenterToLeft', aN, aR, aT)
                ay('FrameCenterToRight', aN, aS, aT)

                local aU = Color3.fromRGB(150, 255, 0)

                aA('CP_Center', aN, aU)
                aA('CP_Left', aR, aU)
                aA('CP_Right', aS, aU)

                if aC and aJ then
                    ay('LineToT_Center', aN, aJ, Color3.fromRGB(255, 0, 0))
                    ay('LineToT_Left', aR, aJ, Color3.fromRGB(255, 0, 0))
                    ay('LineToT_Right', aS, aJ, Color3.fromRGB(255, 0, 0))
                else
                    aw('LineToT_Center').Transparency = 1
                    aw('LineToT_Left').Transparency = 1
                    aw('LineToT_Right').Transparency = 1
                end
            end
        else
            ax()
        end
    end
    local aF = function()
        if aq.Enabled or aq.ShowCone then
            if not au then
                au = f.Heartbeat:Connect(aE)
            end
        else
            if au then
                au:Disconnect()

                au = nil

                ax()
            end
        end
    end
    local aG = function(aG)
        if not aq.Enabled then
            return
        end

        local aH = tostring(aG.SoundId):match('%d+')

        if not aH then
            return
        end
        if ar[aH] then
            if aC and aD then
                local aI = r.Character
                local aJ = aI and aI:FindFirstChild('HumanoidRootPart')
                local aK = aI and aI:FindFirstChild('Humanoid')
                local aL = aD:FindFirstChild('HumanoidRootPart')

                if aJ and aL and aK then
                    aK.AutoRotate = false

                    local aM = aL.Position
                    local aN = CFrame.lookAt(aJ.Position, Vector3.new(aM.X, aJ.Position.Y, aM.Z))
                    local aO = Instance.new('BodyGyro')

                    aO.MaxTorque = Vector3.new(0, math.huge, 0)
                    aO.D = 500
                    aO.P = 50000
                    aO.CFrame = aN
                    aO.Parent = aJ

                    task.delay(0.2, function()
                        if aO then
                            aO:Destroy()
                        end
                        if aK then
                            aK.AutoRotate = true
                        end
                    end)
                end
            end
        end
    end
    local aH

    aH = function(aI)
        if not aI:IsA('Sound') or as[aI] then
            return
        end

        local aJ = aI.Played:Connect(function()
            aG(aI)
        end)
        local aK = aI:GetPropertyChangedSignal('IsPlaying'):Connect(function()
            if aI.IsPlaying then
                aG(aI)
            end
        end)
        local aL

        aL = aI.Destroying:Connect(function()
            aJ:Disconnect()
            aK:Disconnect()
            aL:Disconnect()

            as[aI] = nil
        end)
        as[aI] = true

        if aI.IsPlaying then
            aG(aI)
        end
    end

    local function aI(aJ)
        o.disconnectAll(at)

        if aJ then
            for aK, aL in ipairs(workspace:GetDescendants())do
                if aL:IsA('Sound') then
                    aH(aL)
                end
            end

            table.insert(at, workspace.DescendantAdded:Connect(function(aK)
                if aK:IsA('Sound') then
                    aH(aK)
                end
            end))
        end
    end

    ao:AddToggle({
        Name = 'Anti Backstab',
        Callback = function(aJ)
            aq.Enabled = aJ

            aI(aJ)
            aF()
        end,
    })
    ao:AddToggle({
        Name = 'Show cone checking',
        Callback = function(aJ)
            aq.ShowCone = aJ

            aF()
        end,
    })
    ao:AddDropdown({
        Name = 'Checking Area',
        Options = {
            'Behind',
            'Around',
        },
        Callback = function(aJ)
            aq.Mode = aJ
        end,
    })
    ao:AddSlider({
        Name = 'Cone / Circle Range',
        Min = 5,
        Max = 30,
        Default = 10,
        Callback = function(aJ)
            aq.Range = aJ
        end,
    })
    ao:AddSlider({
        Name = 'Cone Angle',
        Min = 10,
        Max = 180,
        Default = 90,
        Callback = function(aJ)
            aq.Angle = aJ
        end,
    })
end
do
    ao:AddSection('Killers')

    local aq = {
        AutoQTE = false,
        Method = 'Instance',
        Infinite = false,
    }
    local ar = 0.12
    local as = 0.04
    local at = false
    local au
    local av = 0
    local aw = k.TouchEnabled and not k.MouseEnabled

    local function ax()
        if not s then
            return nil
        end

        for ay, az in ipairs({
            'TemporaryUI',
            'MainUI',
        })do
            local aA = s:FindFirstChild(az)

            if aA then
                local aB = aA:FindFirstChild('QTE')

                if aB then
                    return aB
                end
            end
        end

        return s:FindFirstChild('QTE')
    end
    local function ay(az)
        local aA = az:FindFirstChild('ClickArea', true)

        if not aA then
            for aB, aC in ipairs(az:GetDescendants())do
                if (aC:IsA('ImageButton') or aC:IsA('TextButton')) and aC.Visible then
                    aA = aC

                    break
                end
            end
        end
        if not aA and az:IsA('GuiObject') and az.Visible then
            aA = az
        end
        if not aA then
            return
        end

        local aB = aA.AbsolutePosition
        local aC = aA.AbsoluteSize
        local aD = aB.X + aC.X / 2
        local aE = aB.Y + aC.Y / 2

        if aw then
            i:SendTouchEvent(1, 0, aD, aE)
            task.wait(0.01)
            i:SendTouchEvent(1, 2, aD, aE)
        else
            i:SendMouseButtonEvent(aD, aE, 0, true, game, 1)
            task.wait(0.01)
            i:SendMouseButtonEvent(aD, aE, 0, false, game, 1)
        end
    end
    local function az()
        local aA = ax()

        if not aA or not aA.Visible then
            return
        end

        local aB = aA:FindFirstChild('Line', true)

        if not aB then
            return
        end

        local aC = aB.Position.X.Scale

        for aD, aE in ipairs(aA:GetDescendants())do
            if aE.Name:find('Zone') and aE:IsA('GuiObject') and aE.Visible then
                local aF = aE.Position.X.Scale - aE.Size.X.Scale / 2
                local aG = aE.Position.X.Scale + aE.Size.X.Scale / 2

                if aC >= aF and aC <= aG then
                    if os.clock() - av >= as then
                        av = os.clock()

                        ay(aA)
                    end

                    return
                end
            end
        end
    end
    local function aA()
        if au then
            return
        end

        au = f.Heartbeat:Connect(az)
    end
    local function aB()
        if au then
            au:Disconnect()

            au = nil
        end
    end
    local function aC()
        if at then
            return true
        end

        local aD, aE = pcall(function()
            return require(u.Killers['Azure'].Config.cl_WorkaroundModules.cl_ConstructQTE)
        end)

        if not aD or not aE or type(aE.new) ~= 'function' then
            return false
        end

        local aF = aE.new

        aE.new = function(aG, aH)
            local aI = aF(aG, aH)

            if aI then
                if aq.Infinite then
                    aI.FailedAttempts = -math.huge
                end
                if aq.AutoQTE and aq.Method == 'Instance' then
                    task.defer(function()
                        task.wait(ar)

                        if aq.AutoQTE and aq.Method == 'Instance' and aI and type(aI.AddProgress) == 'function' then
                            aI:AddProgress(100)
                        end
                    end)
                end
            end

            return aI
        end
        at = true

        return true
    end

    local aD = ao:AddToggle({
        Name = 'Auto Trap minigame',
        Default = aq.AutoQTE,
        Callback = function(aD)
            aq.AutoQTE = aD

            if aD then
                if aq.Method == 'Manual' then
                    aA()
                elseif not aC() then
                    aq.AutoQTE = false
                end
            else
                aB()
            end
        end,
    })
    local aE = ao:AddDropdown({
        Name = 'QTE Method',
        Options = {
            'Manual',
            'Instance',
        },
        Default = aq.Method,
        Callback = function(aE)
            aq.Method = aE

            if aq.AutoQTE then
                aB()

                if aE == 'Manual' then
                    aA()
                else
                    aC()
                end
            end
        end,
    })
    local aF = ao:AddToggle({
        Name = 'Infinite Attempts',
        Callback = function(aF)
            aq.Infinite = aF

            if aF then
                aC()
            end
        end,
    })
    local aG = {
        Settings = {
            Enabled = false,
            TentaclesEnabled = false,
            SpikesEnabled = false,
            AimSmoothness = 0.15,
            VelocitySmoothFactor = 0.15,
            SearchType = 'World_3D',
            MaxDistance = math.huge,
            FOVRadius = 360,
            AdditionalLeadTime = 0.05,
            MaxPredictTime = 1.25,
            MaxTargetSpeed = 120,
            TargetRefresh = 0.1,
            GrabWallCheck = true,
            SpikesWallCheck = true,
        },
        State = {
            CurrentTarget = nil,
            Actor = nil,
            Mode = nil,
            AimEndTime = 0,
            VelocityTable = {},
            Status = 'Disabled',
        },
    }
    local aH = 'AzureAimV2_BeforeGameAim'
    local aI, aJ, aK
    local aL, aM, aN = 0, 0, 0
    local aO, aP = -math.huge, -math.huge
    local aQ, aR = aG.Settings, aG.State

    local function aS()
        if B and B:IsDescendantOf(b) then
            return B
        end

        local aT = b:FindFirstChild('Players')

        return aT and aT:FindFirstChild('Survivors')
    end
    local function aT(aU, aV)
        return 1 - (1 - math.clamp(aU, 0, 1)) ^ (math.max(aV, 0) * 60)
    end
    local function aU()
        aR.CurrentTarget = nil
        aR.Mode = nil
        aR.AimEndTime = 0
        aR.SpikeTrack = nil
        aN = 0
    end
    local function aV()
        if aK then
            if aK.Entry.Callback == aK.Wrapper then
                aK.Entry.Callback = aK.Original
            end

            aK = nil
        end
    end
    local function aW(aX)
        return type(aX) == 'table' and not aX.Destroyed and typeof(aX.Rig) == 'Instance' and aX.Rig:IsA('Model') and aX.Rig.Parent and (aX.Player == r or aX.Rig == r.Character) and type(aX.Config) == 'table' and type(aX.Config.Grab) == 'table' and type(aX.Config.GolemFissure) == 'table' and type(aX.State) == 'table'
    end
    local function aX()
        if not aJ and os.clock() - aO >= 2 then
            aO = os.clock()

            local aY, aZ = pcall(function()
                return require(d.Modules.Gameplay.Actors)
            end)

            if aY and type(aZ) == 'table' then
                aJ = aZ
            end
        end

        local aY = aJ and aJ.CurrentActors

        if type(aY) ~= 'table' then
            return nil
        end

        local aZ = aY[r]

        if aW(aZ) then
            return aZ
        end

        for a_, a0 in pairs(aY)do
            if aW(a0) then
                return a0
            end
        end

        return nil
    end
    local function aY(aZ)
        local a_ = aZ.Behavior
        local a0 = a_ and a_.Abilities and a_.Abilities.Blossom

        if type(a0) ~= 'table' or type(a0.Callback) ~= 'function' then
            return
        end
        if aK and aK.Entry == a0 and a0.Callback == aK.Wrapper then
            return
        end

        aV()

        local a1 = a0.Callback

        local function a2(a3, a4, ...)
            local a5 = table.pack(a1(a3, a4, ...))

            if a3 == aR.Actor then
                if a4 == 'Plant' then
                    aU()

                    local a6 = a3.Config.Blossom or {}

                    aR.SuppressUntil = os.clock() + (a6.Windup or 0.8) + (a6.Endlag or 0.5)
                elseif a4 == 'Golem' and aQ.Enabled and aQ.SpikesEnabled and aW(a3) then
                    aR.SuppressUntil = nil

                    local a6 = a3.Config.GolemFissure

                    aR.Mode = 'Spikes'
                    aR.AimEndTime = os.clock() + (a6.Windup or 0.8)
                    aR.SpikeTrack = a3.Animations and a3.Animations.GolemFissure
                    aR.CurrentTarget = nil
                    aN = aQ.TargetRefresh
                end
            end

            return table.unpack(a5, 1, a5.n)
        end

        a0.Callback = a2
        aK = {
            Entry = a0,
            Original = a1,
            Wrapper = a2,
        }
    end
    local function aZ(a_)
        local a0 = aS()

        if not a0 then
            table.clear(aR.VelocityTable)

            return
        end

        local a1 = {}

        for a2, a3 in ipairs(a0:GetChildren())do
            local a4 = a3:FindFirstChild('HumanoidRootPart')
            local a5 = a3:FindFirstChildOfClass('Humanoid')

            if a4 and a4:IsA('BasePart') and a5 and a5.Health > 0 then
                a1[a3] = true

                local a6 = a4.Position
                local a7 = aR.VelocityTable[a3]

                if not a7 or a7.Root ~= a4 then
                    aR.VelocityTable[a3] = {
                        Root = a4,
                        Position = a6,
                        Velocity = Vector3.zero,
                    }
                else
                    local a8 = a_ > 0 and (a6 - a7.Position) / a_ or Vector3.zero

                    if a_ > 0.25 or a8.Magnitude > aQ.MaxTargetSpeed then
                        a7.Velocity = Vector3.zero
                    else
                        a7.Velocity = a7.Velocity:Lerp(a8, aT(aQ.VelocitySmoothFactor, a_))
                    end

                    a7.Position = a6
                end
            end
        end
        for a2 in pairs(aR.VelocityTable)do
            if not a1[a2] then
                aR.VelocityTable[a2] = nil
            end
        end
    end
    local function a_(a0, a1, a2, a3)
        local a4, a5 = aS(), b.CurrentCamera

        if not a4 or not a5 then
            return nil
        end

        local a6, a7 = nil, math.huge
        local a8 = (a3 == 'Grab' and aQ.GrabWallCheck) or (a3 == 'Spikes' and aQ.SpikesWallCheck)
        local a9 = a8 and o.killerRayParams(a0.Rig)

        for ba, bb in ipairs(a4:GetChildren())do
            local bc = o.liveTargetRoot(bb, a4, a1, a2, false, a3 == 'Grab')

            if bc then
                local bd = bc.Position - a1
                local be = bd.Magnitude
                local bf = true

                if aQ.SearchType == 'Screen_2D' then
                    local bg, bh = a5:WorldToViewportPoint(bc.Position)

                    be = (Vector2.new(bg.X, bg.Y) - a5.ViewportSize / 2).Magnitude
                    bf = bh and bg.Z > 0 and be <= aQ.FOVRadius
                end
                if bf and be < a7 and (not a9 or bd.Magnitude < 0.001 or not b:Raycast(a1, bd, a9)) then
                    a6, a7 = bb, be
                end
            end
        end

        return a6
    end
    local function a0(a1, a2, a3, a4, a5)
        local a6 = aR.VelocityTable[a1]
        local a7 = a6 and a6.Velocity or a2.AssemblyLinearVelocity

        if a7.Magnitude > aQ.MaxTargetSpeed then
            a7 = Vector3.zero
        end

        local a8, a9

        if a5 == 'Grab' then
            a8 = a4.Config.Grab.HookSpeed or 270
            a9 = aQ.AdditionalLeadTime
        else
            local ba = a4.Config.GolemFissure

            a8 = (ba.StudInterval or 5) / math.max(0.001, ba.TimeInterval or 0.07)
            a9 = math.max(0, aR.AimEndTime - os.clock()) + aQ.AdditionalLeadTime
            a7 = a7 * Vector3.new(1, 0, 1)
        end

        local ba = a2.Position + a7 * a9
        local bb = o.interceptTime(ba - a3, a7, a8)

        return a2.Position + a7 * math.clamp(a9 + bb, 0, aQ.MaxPredictTime)
    end
    local function a1(a2)
        local a3 = aR.Actor

        if not aQ.Enabled or not aW(a3) then
            aU()

            return
        end
        if aR.SuppressUntil and os.clock() < aR.SuppressUntil then
            aU()

            aR.Status = 'Stigmatize: aim suppressed'

            return
        end

        local a4 = a3.Rig.PrimaryPart or a3.Rig:FindFirstChild('HumanoidRootPart')
        local a5 = a3.Rig:FindFirstChildOfClass('Humanoid')
        local a6 = b.CurrentCamera

        if not a4 or not a5 or a5.Health <= 0 or not a6 then
            aU()

            return
        end

        local a7

        if aR.Mode == 'Spikes' and aQ.SpikesEnabled and os.clock() < aR.AimEndTime and (not aR.SpikeTrack or aR.SpikeTrack.IsPlaying) then
            a7 = 'Spikes'
        elseif aQ.TentaclesEnabled and a3.State.GrabAimingSequence == true then
            a7 = 'Grab'
        end
        if not a7 then
            aU()

            aR.Status = 'Waiting for ability'

            return
        end
        if a7 ~= aR.Mode then
            aU()

            aR.Mode = a7
            aN = aQ.TargetRefresh
        end

        local a8 = math.min(aQ.MaxDistance, a7 == 'Grab' and (a3.Config.Grab.HookRange or 60) or (a3.Config.GolemFissure.Distance or 85))

        aN = aN + a2

        if aN >= aQ.TargetRefresh then
            aN = 0
            aR.CurrentTarget = a_(a3, a4.Position, a8, a7)
        end

        local a9 = o.liveTargetRoot(aR.CurrentTarget, aS(), a4.Position, a8, false, a7 == 'Grab')

        if not a9 then
            aR.CurrentTarget = nil
            aR.Status = 'No eligible target'

            return
        end

        local ba = a0(aR.CurrentTarget, a9, a4.Position, a3, a7)

        if (ba - a6.CFrame.Position).Magnitude < 0.001 then
            return
        end

        local bb = aT(aQ.AimSmoothness, a2)

        a6.CFrame = a6.CFrame:Lerp(CFrame.lookAt(a6.CFrame.Position, ba), bb)

        if a7 == 'Spikes' then
            local bc = Vector3.new(ba.X, a4.Position.Y, ba.Z)

            if (bc - a4.Position).Magnitude > 0.001 then
                local bd = CFrame.lookAt(a4.Position, bc)

                a4.CFrame = CFrame.new(a4.Position) * a4.CFrame.Rotation:Lerp(bd.Rotation, bb)
            end
        end

        aR.Status = a7 .. ': ' .. aR.CurrentTarget.Name
    end

    function aG.UpdateState()
        aQ.Enabled = aQ.TentaclesEnabled or aQ.SpikesEnabled

        if not aQ.Enabled then
            if aI then
                aI:Disconnect()

                aI = nil
            end

            f:UnbindFromRenderStep(aH)
            aV()
            aU()

            aR.Actor = nil

            table.clear(aR.VelocityTable)

            aR.Status = 'Disabled'

            return
        end
        if aR.Mode == 'Spikes' and not aQ.SpikesEnabled then
            aU()
        end
        if aR.Mode == 'Grab' and not aQ.TentaclesEnabled then
            aU()
        end
        if aI then
            return
        end

        aL, aM = 0.2, 0
        aI = f.Heartbeat:Connect(function(a2)
            aM = aM + a2

            if aM >= 1 / 30 then
                aZ(aM)

                aM = 0
            end

            aL = aL + a2

            if aL < 0.2 then
                return
            end

            aL = 0

            local a3 = aX()

            if a3 ~= aR.Actor then
                aV()
                aU()

                aR.Actor = a3
            end
            if a3 then
                aY(a3)
            else
                aR.Status = 'Local Azure actor not found'
            end
        end)

        f:BindToRenderStep(aH, Enum.RenderPriority.Camera.Value + 1, a1)
    end
    function aG.Destroy()
        aQ.TentaclesEnabled, aQ.SpikesEnabled = false, false

        aG.UpdateState()
    end

    local a2
    local a3 = math.clamp(tonumber(D.AzureLaunchBoostPercent) or 0, 0, 200)
    local a4 = false
    local a5

    local function a6()
        if a4 then
            return
        end

        local a7 = getNetworkLibrary()

        if type(a7) ~= 'table' or type(a7.FireServerConnection) ~= 'function' then
            return
        end

        a4 = true
        a5 = hookfunction(a7.FireServerConnection, function(a8, a9, ba, ...)
            local bb = {...}

            if a3 > 0 and a9 == r.Name .. 'AzureUpdateMouse' and r.Character and r.Character.Name == 'Azure' and typeof(bb[1]) == 'Vector3' then
                bb[1] = bb[1] * (1 + a3 / 100)
            end

            return a5(a8, a9, ba, unpack(bb))
        end)
    end

    local a7 = ao:AddSlider({
        Name = 'Launch Velocity Boost (%)',
        Min = 0,
        Max = 200,
        Default = a3,
        Decimals = 0,
        Callback = function(a7)
            a3 = math.clamp(math.floor((tonumber(a7) or 0) + 0.5), 0, 200)
            D.AzureLaunchBoostPercent = a3

            if a3 > 0 then
                a6()
            end
        end,
    })
    local a8 = ao:AddToggle({
        Name = 'Aim on Tentacles (Grab)',
        Default = false,
        Callback = function(a8)
            aG.Settings.TentaclesEnabled = a8

            aG.UpdateState()
        end,
    })
    local a9 = ao:AddToggle({
        Name = 'Aim on Unearthing (Golem only)',
        Default = false,
        Callback = function(a9)
            aG.Settings.SpikesEnabled = a9

            aG.UpdateState()
        end,
    })
    local ba = false
    local bb = false
    local bc
    local bd = -math.huge

    local function be()
        if bb then
            return
        end

        local bf = getNetworkLibrary()

        if type(bf) ~= 'table' or type(bf.FireServerConnection) ~= 'function' then
            return
        end

        bb = true
        bc = hookfunction(bf.FireServerConnection, function(bg, bh, bi, ...)
            local bj = {...}
            local bk = r.Character

            if ba and bk and bk.Name == 'Azure' and bh == r.Name .. 'AzureUpdateMouse' then
                local bl = bk:FindFirstChild('HumanoidRootPart')

                if bl and typeof(bj[1]) == 'Vector3' then
                    bl.Anchored = true

                    task.spawn(function()
                        task.wait(2)

                        if tick() - bd >= 1 and bl.Parent then
                            bl.Anchored = false
                        end
                    end)

                    bd = tick()
                    bj[1] = bl.Position - Vector3.new(0, 7000, 0)
                end
            end

            return bc(bg, bh, bi, unpack(bj))
        end)
    end

    local bf = ao:AddToggle({
        Name = 'Azure Exploit kick',
        Description = 'Breaks the grabbed character (rage)',
        Callback = function(bf)
            ba = bf

            if bf then
                be()
            end
        end,
    })

    ao:AddList{
        Name = 'Azure',
        Elems = {
            aE,
            aD,
            aF,
            a8,
            a9,
            a7,
            bf,
        },
    }
end
do
    local aq = nil

    function Auto_Nosferatu_Hook_FUNC()
        if aq then
            aq:Disconnect()

            aq = nil
        end
        if not D.ANosferatuHook then
            return
        end

        local ar = r.PlayerGui:WaitForChild('TemporaryUI', 5)

        if not ar then
            return
        end

        local function as(at)
            local au = at

            task.spawn(function()
                while true do
                    if not D.ANosferatuHook then
                        break
                    end
                    if not au or not au:IsDescendantOf(game) then
                        break
                    end

                    local av = workspace.Players:FindFirstChild('Killers')
                    local aw = av and av:FindFirstChild('Nosferatu')
                    local ax = aw and c:GetPlayerFromCharacter(aw)

                    if ax and y then
                        y:FireServer(ax.Name .. 'NosHookQTE', {
                            buffer.fromstring('\1\1'),
                        })
                    end

                    task.wait(D.ANosferatuHookCoolDown)
                end
            end)
        end

        local at = ar:FindFirstChild('QTE')

        if at and at:IsA('Frame') then
            as(at)
        end

        aq = ar.ChildAdded:Connect(function(au)
            if au.Name == 'QTE' then
                task.wait(1)
                as(au)
            end
        end)
    end

    local ar = ao:AddToggle({
        Name = 'Auto Hook minigame',
        Callback = function(ar)
            D.ANosferatuHook = ar

            Auto_Nosferatu_Hook_FUNC()
        end,
    })
    local as = ao:AddSlider({
        Name = 'Minigame CoolDown',
        Min = 0.1,
        Max = 1,
        Default = D.ANosferatuHookCoolDown,
        Callback = function(as)
            D.ANosferatuHookCoolDown = as
        end,
    })
    local at = {}

    local function au(av)
        local aw, ax = pcall(function()
            return require(u.Killers.Nosferatu.Config)
        end)

        if aw and type(ax) == 'table' then
            av(ax)
        end

        pcall(function()
            for ay, az in pairs(getgc(true))do
                if type(az) == 'table' then
                    if rawget(az, 'AscentFlight') or rawget(az, 'AscentBite') or rawget(az, 'Spire') then
                        av(az)
                    elseif rawget(az, 'Config') and type(az.Config) == 'table' and (az.Config.AscentFlight or az.Config.Spire) then
                        av(az.Config)
                    end
                end
            end
        end)
    end

    local av = ao:AddToggle({
        Name = 'Unlimited fly',
        Callback = function(av)
            au(function(aw)
                if aw.AscentFlight then
                    if at.Duration == nil then
                        at.Duration = aw.AscentFlight.Duration or 10
                    end

                    aw.AscentFlight.Duration = av and 999999 or at.Duration
                end
            end)
        end,
    })
    local aw = ao:AddToggle({
        Name = 'Dive Control',
        Callback = function(aw)
            au(function(ax)
                if ax.AscentBite then
                    if at.TurnSpeed == nil then
                        at.TurnSpeed = ax.AscentBite.TurnSpeed or 4
                    end

                    ax.AscentBite.TurnSpeed = aw and 999999 or at.TurnSpeed
                end
                if ax.Ascent then
                    if at.CanTurn == nil then
                        at.CanTurn = ax.Ascent.CanTurn or false
                    end

                    ax.Ascent.CanTurn = aw and true or at.CanTurn
                end
            end)
        end,
    })
    local ax = ao:AddToggle({
        Name = 'Cataclysm Control',
        Callback = function(ax)
            au(function(ay)
                if ay.Spire then
                    if at.TurnControl == nil then
                        at.TurnControl = ay.Spire.TurnControl or 10
                    end

                    ay.Spire.TurnControl = ax and 999999 or at.TurnControl
                end
            end)
        end,
    })
    local ay = {
        Settings = {
            Enabled = false,
            AimSmoothness = 0.5,
        },
        State = {CurrentTarget = nil},
    }

    local function az(aA)
        if not ay.Settings.Enabled then
            return
        end

        local aB = L()

        if not aB then
            return
        end

        local aC = aB:FindFirstChildWhichIsA('BodyVelocity')
        local aD = aC and aC.MaxForce.X == 10000000 and aC.MaxForce.Y == 10000000

        if not aD then
            ay.State.CurrentTarget = nil

            return
        end

        local aE = ay.State.CurrentTarget
        local aF = aE and aE:FindFirstChildOfClass('Humanoid')
        local aG = aE and aE:FindFirstChild('HumanoidRootPart')

        if not aG or not aF or aF.Health <= 0 or not B or not aE:IsDescendantOf(B) then
            aE = ad({
                Folder = B,
                Screen2D = true,
            })
            ay.State.CurrentTarget = aE
            aG = aE and aE:FindFirstChild('HumanoidRootPart')
        end
        if not aG then
            return
        end

        local aH = aG.AssemblyLinearVelocity

        if aH.Magnitude > 100 then
            aH = Vector3.zero
        end

        local aI = aG.Position + aH * 0.08
        local aJ = aI - aB.Position

        if aJ.Magnitude <= 0.05 then
            return
        end

        local aK = 1 - math.exp(-18 * math.min(tonumber(aA) or 1 / 60, 0.1))

        t.CFrame = t.CFrame:Lerp(CFrame.lookAt(t.CFrame.Position, aI), aK)

        local aL = aC.Velocity
        local aM = math.max(aL.Magnitude, aB.AssemblyLinearVelocity.Magnitude)

        if aM > 5 then
            local aN = aJ.Unit * aM

            aC.Velocity = aL:Lerp(aN, aK)
        end
    end
    local function aA(aB)
        ay.Settings.Enabled = aB

        if aB then
            f:BindToRenderStep('NosDiveAimbot', Enum.RenderPriority.Camera.Value + 1, az)
        else
            f:UnbindFromRenderStep('NosDiveAimbot')

            ay.State.CurrentTarget = nil
        end
    end

    local aB = ao:AddToggle({
        Name = 'Nosferatu Dive Aimbot',
        Callback = aA,
    })
    local aC = {
        Settings = {
            Smoothness = 1,
            AdditionalLead = 0.03,
            MaxLeadTime = 1.25,
            TargetRefresh = 0.1,
            WallCheck = false,
            MaxTargetSpeed = 120,
        },
        State = {
            Actor = nil,
            Target = nil,
            Status = 'Disabled',
        },
    }
    local aD

    do
        local aE = aC.Settings
        local aF = aC.State
        local aG = 'NosferatuBloodhookBodyAim'
        local aH, aI
        local aJ = 0
        local aK, aL = -math.huge, -math.huge
        local aM, aN, aO
        local aP = 0
        local aQ, aR
        local aS = setmetatable({}, {
            __mode = 'k',
        })

        local function aT()
            if aQ and aQ.Parent then
                aQ.AutoRotate = aR
            end

            aQ, aR = nil, nil
        end
        local function aU()
            aT()

            aM, aN, aO = nil, nil, nil
            aF.Target = nil
            aP = aE.TargetRefresh
        end
        local function aV()
            if B and B:IsDescendantOf(b) then
                return B
            end

            local aW = b:FindFirstChild('Players')

            return aW and aW:FindFirstChild('Survivors')
        end
        local function aW()
            if not aI and os.clock() - aK >= 2 then
                aK = os.clock()

                local aX, aY = pcall(function()
                    return require(d.Modules.Gameplay.Actors)
                end)

                if aX and type(aY) == 'table' then
                    aI = aY
                end
            end

            local aX = aI and aI.CurrentActors

            if type(aX) ~= 'table' then
                return nil
            end

            local function aY(aZ)
                return type(aZ) == 'table' and not aZ.Destroyed and (aZ.ActorName == 'Nosferatu') and (aZ.Player == r or aZ.Rig == r.Character) and typeof(aZ.Rig) == 'Instance' and aZ.Rig.Parent and type(aZ.Config) == 'table' and type(aZ.Config.Uppercut) == 'table'
            end

            if aY(aX[r]) then
                return aX[r]
            end
            if r.Character and aY(aX[r.Character]) then
                return aX[r.Character]
            end

            for aZ, a_ in pairs(aX)do
                if aY(a_) then
                    return a_
                end
            end

            return nil
        end
        local function aX(aY, aZ, a_)
            local a0 = aV()

            if not a0 then
                return nil
            end

            local a1, a2 = nil, math.huge
            local a3 = aE.WallCheck and o.killerRayParams(aY)

            for a4, a5 in ipairs(a0:GetChildren())do
                if a5:IsA('Model') then
                    local a6 = o.liveTargetRoot(a5, a0, aZ, a_, true, false)

                    if a6 then
                        local a7 = a6.Position - aZ
                        local a8 = a7.Magnitude

                        if a8 < a2 and (not a3 or a8 < 0.001 or not b:Raycast(aZ, a7, a3)) then
                            a1, a2 = a5, a8
                        end
                    end
                end
            end

            return a1
        end
        local function aY(aZ, a_, a0, a1)
            local a2 = os.clock()
            local a3 = aZ.AssemblyLinearVelocity

            if a3.Magnitude > aE.MaxTargetSpeed then
                a3 = Vector3.zero
            end

            a3 = a3 * Vector3.new(1, 0, 1)

            local a4 = aS[aZ]

            if a4 and a2 - a4.Time < 0.5 then
                a3 = a4.Velocity:Lerp(a3, 1 - math.exp(-14 * math.max(0, a2 - a4.Time)))
            end

            aS[aZ] = {
                Time = a2,
                Velocity = a3,
            }

            local a5 = a1 + aE.AdditionalLead
            local a6 = aZ.Position + a3 * a5 - a_
            local a7 = math.clamp(a5 + o.interceptTime(a6, a3, a0), 0, aE.MaxLeadTime)

            return aZ.Position + a3 * a7
        end
        local function aZ(a_)
            if not D.NosferatuBloodhookAim then
                aU()

                return
            end

            local a0 = aF.Actor

            if not a0 or a0.Destroyed or not a0.Rig or not a0.Rig.Parent or (a0.Player ~= r and a0.Rig ~= r.Character) then
                aU()

                return
            end

            local a1 = a0.Rig
            local a2 = a1.PrimaryPart or a1:FindFirstChild('HumanoidRootPart')
            local a3 = a1:FindFirstChildOfClass('Humanoid')

            if not a2 or not a3 or a3.Health <= 0 or a2.Anchored then
                aU()

                return
            end

            local a4 = a0.Animations and a0.Animations.Uppercut
            local a5 = a0.Animations and a0.Animations.UppercutPullingLoop
            local a6 = a0.Animations and a0.Animations.UppercutWinner

            if not a4 or not a4.IsPlaying or a4.WeightTarget <= 0 or (a5 and a5.IsPlaying and a5.WeightTarget > 0) or (a6 and a6.IsPlaying and a6.WeightTarget > 0) then
                aU()

                aF.Status = 'Waiting for Bloodhook'

                return
            end

            local a7 = os.clock()
            local a8 = a4.TimePosition

            if a4 ~= aM or (aN and a8 < aN - 0.1) then
                aU()

                aM = a4

                local a9 = math.abs(a4.Speed)

                aO = a7 - a8 / (a9 > 0.001 and a9 or 1)
            end

            aN = a8

            local a9 = a0.Config.Uppercut
            local ba = a9.Windup or (5 / 6)
            local bb = ba - (a7 - aO)

            if bb <= 0 then
                aT()

                aF.Target = nil
                aF.Status = 'Released: body aim stopped'

                return
            end

            local bc = a9.ProjectileSpeed or 330
            local bd = a9.ProjectileLifetime or (1 / 3)

            if bc <= 0 or bd <= 0 then
                aU()

                return
            end

            local be = bc * bd

            aP = aP + a_

            if aP >= aE.TargetRefresh then
                aP = 0
                aF.Target = aX(a1, a2.Position, be)
            end

            local bf = o.liveTargetRoot(aF.Target, aV(), a2.Position, be, true, false)

            if not bf then
                aF.Target = nil

                aT()

                aF.Status = 'No target in reach'

                return
            end

            local bg = aY(bf, a2.Position, bc, bb)
            local bh = Vector3.new(bg.X, a2.Position.Y, bg.Z)

            if (bh - a2.Position).Magnitude < 0.001 then
                return
            end
            if aQ ~= a3 then
                aT()

                aQ, aR = a3, a3.AutoRotate
                a3.AutoRotate = false
            end

            local bi = 1 - (1 - math.clamp(aE.Smoothness, 0, 1)) ^ (math.max(0, a_) * 60)
            local bj = CFrame.lookAt(a2.Position, bh)

            a2.CFrame = CFrame.new(a2.Position) * a2.CFrame.Rotation:Lerp(bj.Rotation, bi)
            aF.Status = 'Aiming at ' .. aF.Target.Name
        end

        function aC.SetEnabled(a_)
            D.NosferatuBloodhookAim = a_ == true

            if aH then
                aH:Disconnect()

                aH = nil
            end

            f:UnbindFromRenderStep(aG)
            aU()

            aF.Actor = nil

            if not a_ then
                table.clear(aS)

                aF.Status = 'Disabled'

                return
            end

            aJ = 0.2
            aH = f.Heartbeat:Connect(function(a0)
                aJ = aJ + a0

                if aJ < 0.2 then
                    return
                end

                aJ = 0

                local a1 = aW()

                if a1 ~= aF.Actor then
                    aU()

                    aF.Actor = a1
                end
                if not a1 then
                    aF.Status = 'Local Nosferatu actor unavailable'
                end
            end)

            f:BindToRenderStep(aG, Enum.RenderPriority.Camera.Value + 2, aZ)
        end
    end

    aD = ao:AddToggle({
        Name = 'Bloodhook Aim',
        Callback = function(aE)
            aC.SetEnabled(aE)
        end,
    })

    local aE = ao:AddToggle({
        Name = 'Infinite Dive Hitbox Trail',
        Description = 'Keeps the dive hitbox active',
        Default = D.NosferatuInfiniteDive,
        Callback = function(aE)
            D.NosferatuInfiniteDive = aE

            InstallSixerInfinitePursuitHook()
        end,
    })

    ao:AddList{
        Name = 'Nosferatu',
        Elems = {
            ar,
            as,
            av,
            aw,
            ax,
            aB,
            aD,
            aE,
        },
    }
end
do
    local aq = 'ForsakenNoliRushControl'
    local ar = false
    local as = false
    local at = 0
    local au = false
    local av = false
    local aw = false
    local ax = false
    local ay = nil
    local az = 0
    local aA = {}
    local aB = 1
    local aC = false
    local aD = nil
    local aE = nil
    local aF = nil
    local aG = 60
    local aH = 1
    local aI = 1
    local aJ = 1.5
    local aK = 6.6
    local aL = 4
    local aM = 8
    local aN = 0.4
    local aO = 14
    local aP = 22
    local aQ = 8
    local aR = math.rad(0.25)

    o.NoliCollisionRayParams = RaycastParams.new()
    o.NoliCollisionRayParams.FilterType = Enum.RaycastFilterType.Exclude
    o.NoliCollisionRayParams.IgnoreWater = true

    local function aS(aT)
        local aU = math.clamp((aJ - aT) / aJ, 0, 1)
        local aV = 1 - math.cos(aU * math.pi / 2)

        return aI * (aK * aV + 1)
    end
    local function aT(aU, aV, aW, aX)
        if not aX or aX <= 0 then
            return aU
        end
        if not aV then
            return aU
        end

        local aY, aZ = aV.X, aV.Z

        if aY ~= aY or aZ ~= aZ then
            return aU
        end

        local a_ = math.sqrt(aY * aY + aZ * aZ)

        if a_ < 1e-3 then
            return aU
        end

        aY, aZ = aY / a_, aZ / a_

        if not aU or aU.Magnitude < 1e-3 then
            return Vector3.new(aY, 0, aZ)
        end

        local a0, a1 = aU.X, aU.Z

        if a0 ~= a0 or a1 ~= a1 then
            return Vector3.new(aY, 0, aZ)
        end

        local a2 = math.sqrt(a0 * a0 + a1 * a1)

        if a2 < 1e-3 then
            return Vector3.new(aY, 0, aZ)
        end

        a0, a1 = a0 / a2, a1 / a2

        local a3 = math.clamp(a0 * aY + a1 * aZ, -1, 1)
        local a4 = math.acos(a3)
        local a5 = math.min(aX * aW, 0.5)
        local a6 = 2 * math.asin(math.clamp(a5 / 2, 0, 1))

        if a4 <= a6 then
            return Vector3.new(aY, 0, aZ)
        end

        local a7 = a1 * aY - a0 * aZ
        local a8 = (a7 < -1e-5) and -1 or 1
        local a9 = a6 * a8
        local ba, bb = math.cos(a9), math.sin(a9)

        return Vector3.new(a0 * ba + a1 * bb, 0, -a0 * bb + a1 * ba)
    end
    local function aU(aV)
        local aW = nil
        local aX = aV or math.huge
        local aY = L()

        if not aY then
            return nil
        end

        local aZ = aY.Position

        for a_, a0 in pairs(c:GetPlayers())do
            if a0 ~= r and a0.Character and a0.Character:FindFirstChild('HumanoidRootPart') and a0.Character:FindFirstChild('Humanoid') then
                if a0.Character.Humanoid.Health > 0 then
                    local a1 = a0.Character.HumanoidRootPart.Position
                    local a2 = (a1 - aZ).Magnitude

                    if a2 < aX then
                        aX = a2
                        aW = a0
                    end
                end
            end
        end

        return aW
    end
    local function aV(aW, aX, aY, aZ)
        local a_ = RaycastParams.new()

        a_.FilterType = Enum.RaycastFilterType.Exclude
        a_.FilterDescendantsInstances = {aX, aY}
        a_.IgnoreWater = true

        local a0 = aW.Position + Vector3.new(0, 1.5, 0)

        return workspace:Raycast(a0, aZ - a0, a_) == nil
    end
    local function aW()
        aA = {}
        aB = 1
        aD = nil
        az = 0
    end
    local function aX(aY, aZ)
        if aC then
            return
        end

        local a_ = os.clock()
        local a0 = aD and (Vector2.new(aZ.X - aD.X, aZ.Z - aD.Z).Magnitude > 8)

        if not a0 and (a_ - az) < aN then
            return
        end

        aC = true

        task.spawn(function()
            local a1 = h:CreatePath({
                AgentRadius = 2,
                AgentHeight = 5,
                AgentCanJump = false,
                WaypointSpacing = 3,
            })
            local a2 = pcall(function()
                a1:ComputeAsync(aY.Position, aZ)
            end)

            if a2 and a1.Status == Enum.PathStatus.Success then
                local a3 = a1:GetWaypoints()

                if #a3 > 0 then
                    local a4 = 1

                    for a5 = 1, #a3 do
                        local a6 = a3[a5].Position
                        local a7 = Vector2.new(a6.X - aY.Position.X, a6.Z - aY.Position.Z).Magnitude

                        if a7 > 4 then
                            a4 = a5

                            break
                        end
                    end

                    aA = a3
                    aB = math.min(a4, #a3)
                    aD = a3[#a3].Position
                end
            else
                aW()
            end

            az = os.clock()
            aC = false
        end)
    end
    local function aY(aZ, a_)
        local a0 = Vector3.new(a_.X - aZ.Position.X, 0, a_.Z - aZ.Position.Z)

        if a0.Magnitude < 0.5 then
            return nil
        end

        return a0.Unit
    end
    local function aZ(a_, a0, a1)
        local a2 = a1 and a1.Character
        local a3 = a2 and a2:FindFirstChild('HumanoidRootPart')

        if not a3 then
            return nil
        end

        local a4 = a3.Position
        local a5 = a_.Position
        local a6 = Vector2.new(a4.X - a5.X, a4.Z - a5.Z).Magnitude

        if a6 <= aP or aV(a_, a0, a2, a4 + Vector3.new(0, 1.5, 0)) then
            aW()

            return aY(a_, a4)
        end

        aX(a_, a4)

        local a7 = aA

        if not a7 or #a7 == 0 then
            return aY(a_, a4)
        end

        local a8, a9 = a5.X, a5.Z

        local function ba(bb, bc)
            return math.sqrt((bb - a8) * (bb - a8) + (bc - a9) * (bc - a9))
        end

        while aB < #a7 and ba(a7[aB].Position.X, a7[aB].Position.Z) < 5 do
            aB = aB + 1
        end

        local bb = aB
        local bc, bd = a8, a9
        local be = aO
        local bf, bg

        for bh = bb, #a7 do
            local bi = a7[bh].Position
            local bj = math.sqrt((bi.X - bc) ^ 2 + (bi.Z - bd) ^ 2)

            if bj >= be then
                local bk = be / bj

                bf = bc + (bi.X - bc) * bk
                bg = bd + (bi.Z - bd) * bk

                break
            end

            be = be - bj
            bc, bd = bi.X, bi.Z
        end

        if bf == nil then
            return aY(a_, a7[#a7].Position)
        end

        local bh = Vector3.new(bf, a5.Y + 1.5, bg)

        if not aV(a_, a0, a2, bh) then
            local bi = a7[bb]

            if not bi then
                return aY(a_, a4)
            end

            local bj = Vector3.new(bi.Position.X - a8, 0, bi.Position.Z - a9)

            if bj.Magnitude < 0.5 then
                return nil
            end

            return bj.Unit
        end

        local bi = Vector3.new(bf - a8, 0, bg - a9)

        if bi.Magnitude < 0.5 then
            return nil
        end

        return bi.Unit
    end
    local function a_()
        if as then
            as = false

            local a0 = r.Character
            local a1 = a0 and a0:FindFirstChildOfClass('Humanoid')

            if a1 then
                a1.WalkSpeed = 16
                a1.AutoRotate = true

                a1:Move(Vector3.new(0, 0, 0))
            end
        end

        aA = {}
        aB = 1
        aD = nil
        aE = nil
        aF = nil
        at = 0
        au = false
        av = false
        aw = false
    end
    local function a0()
        a_()

        if ar then
            pcall(function()
                f:UnbindFromRenderStep(aq)
            end)

            ar = false
        end
    end
    local function a1(a2)
        local a3 = r.Character

        if not a3 or a3.Name ~= 'Noli' then
            if aw or au then
                a_()
            end

            return
        end

        local a4 = a3:FindFirstChild('Humanoid')
        local a5 = a3:FindFirstChild('HumanoidRootPart')

        if not a4 or not a5 or a4.Health <= 0 then
            if aw or au then
                a_()
            end

            return
        end

        local a6 = a3:GetAttribute('VoidRushState')

        if a6 ~= 'Charging' and a6 ~= 'Dashing' then
            if aw or au then
                a_()
            end

            return
        end

        local a7 = workspace.CurrentCamera
        local a8 = aU(200)

        local function a9()
            local ba = a7.CFrame.LookVector
            local bb = Vector3.new(ba.X, 0, ba.Z)

            return bb.Magnitude > 1e-3 and bb.Unit or nil
        end
        local function ba(bb)
            local bc = a5.CFrame.LookVector
            local bd = Vector3.new(bc.X, 0, bc.Z)

            if bd.Magnitude < 1e-3 then
                return math.pi
            end

            return math.acos(math.clamp(bd.Unit:Dot(bb), -1, 1))
        end
        local function bb(bc)
            local bd = a7.CFrame.LookVector
            local be = math.clamp(bd.X * bc.X + bd.Z * bc.Z, -1, 1)

            if math.acos(be) > aR then
                a7.CFrame = CFrame.lookAt(a7.CFrame.Position, a7.CFrame.Position + bc)
            end
        end

        if a6 == 'Charging' then
            if not aw then
                aw = true
                au = false
                av = false
                aE = nil
                aF = nil

                aW()
            end
            if D.NoliAutoTarget then
                local bc = aZ(a5, a3, a8)

                if bc then
                    aF = aT(aF, bc, a2 or 1 / 60, aQ)

                    bb(aF)
                    a4:Move(aF)
                end
            end
        elseif a6 == 'Dashing' then
            if not au then
                au = true
                as = true
                a4.AutoRotate = false

                if D.NoliRushControl then
                    a4.WalkSpeed = aG
                end

                at = os.clock()

                local bc = a5.CFrame.LookVector

                bc = Vector3.new(bc.X, 0, bc.Z)
                aE = bc.Magnitude > 1e-3 and bc.Unit or nil
            end

            local bc

            if D.NoliAutoTarget then
                bc = aZ(a5, a3, a8)
            end
            if not bc and D.NoliRushControl then
                bc = a9()
            end
            if not av then
                av = true

                if not bc and D.NoliAutoTarget and a8 and a8.Character and a8.Character:FindFirstChild('HumanoidRootPart') then
                    bc = aY(a5, a8.Character.HumanoidRootPart.Position)
                end
                if bc then
                    aE = bc
                end
            elseif bc then
                local bd = at > 0 and (os.clock() - at) or 0
                local be

                if D.NoliAutoTarget then
                    be = math.max(aS(bd), aL)
                else
                    be = aM * aH
                end

                aE = aT(aE, bc, a2 or 1 / 60, be)
            end

            local bd = aE

            if bd and bd.Magnitude > 0 then
                if ba(bd) > aR then
                    a5.CFrame = CFrame.new(a5.Position, a5.Position + bd)
                end

                local be = ax or D.NoliAutoTarget

                if be and D.NoliAutoTarget and not ax then
                    o.NoliCollisionRayParams.FilterDescendantsInstances = {a3}

                    local bf = math.max(3, aG * math.min(a2 or 1 / 60, 0.05) + 1.5)

                    if workspace:Raycast(a5.Position, bd * bf, o.NoliCollisionRayParams) then
                        be = false
                    end
                end
                if be then
                    local bf = Vector3.new(bd.X * aG, a5.AssemblyLinearVelocity.Y, bd.Z * aG)

                    a5.AssemblyLinearVelocity = bf

                    for bg, bh in ipairs(a5:GetChildren())do
                        if bh:IsA('BodyVelocity') then
                            bh.Velocity = bf
                        elseif bh:IsA('LinearVelocity') then
                            bh.VectorVelocity = bf
                        end
                    end
                end
                if D.NoliRushControl or D.NoliAutoTarget then
                    a4:Move(bd)
                end
                if D.NoliAutoTarget then
                    bb(bd)
                end
            end
        end
    end

    function NoliLogicManager_FUNC()
        a0()

        if not D.NoliRushControl and not D.NoliAutoTarget then
            return
        end

        pcall(function()
            f:UnbindFromRenderStep(aq)
            f:BindToRenderStep(aq, Enum.RenderPriority.Camera.Value + 2, a1)
        end)

        ar = true
    end

    local a2 = getNetworkLibrary()
    local a3 = false
    local a4

    local function a5()
        if a3 then
            return
        end

        a2 = a2 or getNetworkLibrary()

        if type(a2) ~= 'table' or type(a2.FireServerConnection) ~= 'function' then
            return
        end

        a3 = true
        a4 = hookfunction(a2.FireServerConnection, function(a6, a7, a8, ...)
            if ax and a7 == r.Name .. 'VoidRushCollision' and a8 == 'REMOTE_EVENT' then
                local a9 = select(1, ...)

                if a9 ~= nil then
                    return nil
                end
            end

            return a4(a6, a7, a8, ...)
        end)
    end
    local function a6()
        local a7 = r.Character

        if not a7 or a7.Name ~= 'Noli' then
            return
        end

        local a8 = a7:GetAttribute('VoidRushState')

        if a8 == 'Charging' then
            a2:FireServerConnection(r.Name .. 'VoidRushCancel', 'REMOTE_EVENT')
        elseif a8 == 'Dashing' then
            local a9

            pcall(function()
                local ba = require(d.Modules.Gameplay.Actors)
                local bb = ba.CurrentActors and ba.CurrentActors[r]

                a9 = bb and bb.HeldAbilities and bb.HeldAbilities.VoidRush
            end)
            a2:FireServerConnection(r.Name .. 'VoidRushCollision', 'REMOTE_EVENT', a9)
        end
    end
    local function a7()
        a5()

        ax = true
    end
    local function a8()
        local a9 = ax

        ax = false

        if a9 then
            pcall(a6)
        end
    end

    local a9 = ao:AddToggle({
        Name = 'Noli Rush Control',
        Callback = function(a9)
            D.NoliRushControl = a9

            NoliLogicManager_FUNC()
        end,
    })
    local ba = ao:AddToggle({
        Name = 'Noli Rush Anti Crash',
        Callback = function(ba)
            if ba then
                a7()
            else
                a8()
            end
        end,
    })
    local bb = ao:AddToggle({
        Name = 'Noli Rush Auto Target',
        Callback = function(bb)
            D.NoliAutoTarget = bb

            NoliLogicManager_FUNC()
        end,
    })
    local bc = ao:AddSlider({
        Name = 'Dash Speed',
        Min = 50,
        Max = 200,
        Default = aG,
        Callback = function(bc)
            aG = bc
        end,
    })
    local bd = ao:AddSlider({
        Name = 'Rush Control Strength (%)',
        Min = 0,
        Max = 100,
        Default = 100,
        Callback = function(bd)
            aH = math.clamp((tonumber(bd) or 100) / 100, 0, 1)
        end,
    })
    local be = nil
    local bf = {}
    local bg = 10

    local function bh()
        if be then
            be:Disconnect()

            be = nil
        end

        table.clear(bf)
    end

    local bi = ao:AddToggle({
        Name = 'Auto Detonate Nova',
        Callback = function(bi)
            if bi then
                bh()

                local bj = require(game.ReplicatedStorage.Systems.Player.Game.ProjectileReplication)
                local bk = 0

                be = f.Heartbeat:Connect(function()
                    local bl = bj.Projectiles

                    if not bl then
                        return
                    end

                    for bm in pairs(bf)do
                        if not bl[bm] then
                            bf[bm] = nil
                        end
                    end
                    for bm, bn in pairs(bl)do
                        if (bn.Running ~= false or bn.State == 'Running') and not bf[bm] then
                            local bo = bn.Model and bn.Model.Parent and bn.Model:GetPivot().Position or typeof(bn.PreviousCFrame) == 'CFrame' and bn.PreviousCFrame.Position or typeof(bn.CFrame) == 'CFrame' and bn.CFrame.Position

                            if bo then
                                local bp = false

                                if bn.Model then
                                    local bq = string.lower(bn.Model.Name)

                                    bp = string.find(bq, 'nova') or string.find(bq, 'star') or string.find(bq, 'void')
                                else
                                    for bq, br in pairs(bn)do
                                        if type(br) == 'string' then
                                            local bs = string.lower(br)

                                            if string.find(bs, 'nova') or string.find(bs, 'star') or string.find(bs, 'void') then
                                                bp = true

                                                break
                                            end
                                        end
                                    end
                                end
                                if bp then
                                    if not B then
                                        return
                                    end

                                    for bq, br in ipairs(B:GetChildren())do
                                        local bs = br:FindFirstChild('HumanoidRootPart') or br.PrimaryPart

                                        if bs then
                                            if (bo - bs.Position).Magnitude <= bg then
                                                if os.clock() - bk > 0.1 then
                                                    bf[bm] = true
                                                    bk = os.clock()

                                                    O('Nova')
                                                end

                                                break
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
            else
                bh()
            end
        end,
    })

    ao:AddList{
        Name = 'Noli',
        Elems = {
            a9,
            ba,
            bb,
            bc,
            bd,
            bi,
        },
    }
end
do
    local function aq(ar, as, at, au, av)
        if at then
            local aw = at.Position
            local ax = ar[as]

            if not ax then
                ar[as] = {
                    LastPos = aw,
                    SmoothedVel = Vector3.zero,
                }
            else
                local ay = (aw - ax.LastPos) / au

                ax.SmoothedVel = ax.SmoothedVel:Lerp(ay, av)
                ax.LastPos = aw
            end
        else
            ar[as] = nil
        end
    end
    local function ar(as)
        if as.Connections.AimLoop then
            as.Connections.AimLoop:Disconnect()

            as.Connections.AimLoop = nil
        end

        as.State.CurrentTarget = nil
        as.State.CurrentAbility = nil
    end
    local function as(at, au, av, aw, ax)
        if not at.Settings.Enabled then
            return
        end

        at.State.CurrentTarget = au
        at.State.CurrentAbility = av
        at.State.AimEndTime = tick() + aw

        if not at.Connections.AimLoop then
            at.Connections.AimLoop = f.RenderStepped:Connect(ax)
        end
    end
    local function at(au, av, aw, ax)
        au.Settings.Enabled = av

        if av then
            if not au.Connections.VelocityLoop then
                au.Connections.VelocityLoop = f.Heartbeat:Connect(aw)
            end

            task.spawn(ax)
        else
            if au.Connections.VelocityLoop then
                au.Connections.VelocityLoop:Disconnect()

                au.Connections.VelocityLoop = nil
            end

            ar(au)

            au.State.VelocityTable = {}
        end
    end
    local function au(av, aw, ax, ay, az)
        if not aw or not aw.Abilities then
            return
        end

        local aA = {}

        for aB, aC in pairs(ax)do
            if aw.Abilities[aB] and aw.Abilities[aB].Callback then
                local aD = aw.Abilities[aB].Callback

                aA[aB] = hookfunction(aD, function(...)
                    task.spawn(function()
                        if av.Settings.Enabled then
                            local aE = az(aB)

                            if aE then
                                as(av, aE, aB, aC.BaseWindup + aC.GetPostWindup(), ay)
                            end
                        end
                    end)

                    local aE = aA[aB]

                    if type(aE) == 'function' then
                        return aE(...)
                    end
                end)
            end
        end
    end

    local av = {
        Settings = {
            Enabled = false,
            WallCheck = false,
            FOVRadius = 150,
            SmoothFactor = 0.15,
            MassLeadTime = 0.5,
            MassPostWindup = 1,
            EntLeadTime = 0.3,
            EntPostWindup = 0.3,
        },
        State = {
            HooksInstalled = false,
            CurrentTarget = nil,
            CurrentAbility = nil,
            AimEndTime = 0,
            VelocityTable = {},
        },
        Connections = {
            VelocityLoop = nil,
            AimLoop = nil,
        },
    }

    local function aw(ax)
        for ay, az in pairs(c:GetPlayers())do
            if az ~= r and az.Character then
                aq(av.State.VelocityTable, az, az.Character:FindFirstChild('HumanoidRootPart'), ax, av.Settings.SmoothFactor)
            end
        end
    end
    local function ax(ay)
        local az = av.State.VelocityTable[ay]

        if az then
            return az.SmoothedVel
        end

        local aA = ay.Character and ay.Character:FindFirstChild('HumanoidRootPart')

        return aA and aA.AssemblyLinearVelocity or Vector3.zero
    end
    local function ay(az)
        if not az or az == r then
            return false
        end

        local aA = az.Character

        if not aA then
            return false
        end

        local aB = aA:FindFirstChild('HumanoidRootPart')
        local aC = aA:FindFirstChild('Humanoid')

        return aB and aC and aC.Health > 0
    end
    local function az(aA)
        if not aA then
            return false
        end

        local aB = t.CFrame.Position
        local aC = aA.Position - aB

        if aC.Magnitude < 0.05 then
            return false
        end

        local aD = aC.Unit * aC.Magnitude
        local aE = RaycastParams.new()

        aE.FilterType = Enum.RaycastFilterType.Exclude
        aE.FilterDescendantsInstances = {
            r.Character,
            t,
        }

        local aF = b:Raycast(aB, aD, aE)

        return not aF or (aF.Instance and aF.Instance:IsDescendantOf(aA.Parent))
    end
    local function aA()
        local aB = nil
        local aC = math.huge
        local aD = Vector2.new(t.ViewportSize.X / 2, t.ViewportSize.Y / 2)

        for aE, aF in pairs(c:GetPlayers())do
            if ay(aF) then
                local aG = aF.Character.HumanoidRootPart

                if av.Settings.WallCheck and not az(aG) then
                    continue
                end

                local aH, aI = t:WorldToViewportPoint(aG.Position)

                if aI then
                    local aJ = (Vector2.new(aH.X, aH.Y) - aD).Magnitude

                    if aJ <= av.Settings.FOVRadius and aJ < aC then
                        aC = aJ
                        aB = aF
                    end
                end
            end
        end

        return aB
    end
    local function aB(aC, aD)
        if not aC or not aC.Character then
            return Vector3.zero
        end

        local aE = aC.Character:FindFirstChild('HumanoidRootPart')

        if not aE then
            return Vector3.zero
        end

        local aF = ax(aC)

        if aF.Magnitude < 2 then
            return aE.Position
        end

        local aG = (aD == 'MassInfection') and av.Settings.MassLeadTime or av.Settings.EntLeadTime
        local aH = (aG > 1) and 0.65 or 1

        return aE.Position + (aF * aG * aH)
    end

    local aC = function()
        if not av.Settings.Enabled or not av.State.CurrentTarget or not ay(av.State.CurrentTarget) or tick() > av.State.AimEndTime then
            ar(av)

            return
        end

        local aC = aB(av.State.CurrentTarget, av.State.CurrentAbility)

        if aC == Vector3.zero then
            return
        end

        local aD = L()

        N(aD, aC, 0.2, 'HumanoidRoot Lock + Camera Lock')
    end

    local function aD()
        if av.State.HooksInstalled then
            return
        end

        local aE, aF = pcall(function()
            local aE = u and u:FindFirstChild('Killers') and u.Killers:FindFirstChild('1x1x1x1')

            return aE and require(aE.Behavior)
        end)

        if not aE or not aF then
            return
        end

        au(av, aF, {
            MassInfection = {
                BaseWindup = 0.6,
                GetPostWindup = function()
                    return av.Settings.MassPostWindup
                end,
            },
            Entanglement = {
                BaseWindup = 0.45,
                GetPostWindup = function()
                    return av.Settings.EntPostWindup
                end,
            },
        }, aC, aA)

        av.State.HooksInstalled = true
    end
    local function aE(aF)
        at(av, aF, aw, aD)
    end

    local aF = {
        Settings = {
            Enabled = false,
            VelocitySmoothFactor = 0.15,
            AimSmoothness = 0.15,
            CorruptLeadTime = 0.5,
            CorruptPostWindup = 2.5,
            SpinAim = false,
            SpinSpeed = 20,
            DoubleStrike = false,
            DoubleStrikeSpeed = 25,
            DoubleStrikeWidth = 20,
        },
        State = {
            HooksInstalled = false,
            CurrentTarget = nil,
            CurrentAbility = nil,
            AimEndTime = 0,
            VelocityTable = {},
        },
        Connections = {
            VelocityLoop = nil,
            AimLoop = nil,
        },
    }

    local function aG(aH)
        for aI, aJ in ipairs(B:GetChildren())do
            aq(aF.State.VelocityTable, aJ, aJ:FindFirstChild('HumanoidRootPart'), aH, aF.Settings.VelocitySmoothFactor)
        end
    end
    local function aH(aI)
        local aJ = aI:FindFirstChild('HumanoidRootPart')

        if not aJ then
            return Vector3.zero
        end

        local aK = aF.State.VelocityTable[aI]
        local aL = aK and aK.SmoothedVel or aJ.AssemblyLinearVelocity

        if aL.Magnitude < 2 then
            return aJ.Position
        end

        return aJ.Position + (aL * aF.Settings.CorruptLeadTime)
    end
    local function aI()
        if not aF.Settings.Enabled or not aF.State.CurrentTarget or not aF.State.CurrentTarget:FindFirstChild('HumanoidRootPart') or tick() > aF.State.AimEndTime then
            ar(aF)

            return
        end

        local aJ = aH(aF.State.CurrentTarget)

        if aJ == Vector3.zero then
            return
        end

        local aK = r.Character and r.Character:FindFirstChild('HumanoidRootPart')

        if not aK then
            return
        end

        local aL = aJ
        local aM = Vector3.new(aJ.X - aK.Position.X, 0, aJ.Z - aK.Position.Z)

        if aM.Magnitude < 0.05 then
            return
        end
        if aF.Settings.DoubleStrike then
            local aN = (aJ - aK.Position).Unit
            local aO = CFrame.lookAt(Vector3.zero, aN).RightVector
            local aP = math.sin(tick() * aF.Settings.DoubleStrikeSpeed) * aF.Settings.DoubleStrikeWidth

            aL = aJ + (aO * aP)
        end

        local aN = aF.State.AimEndTime - tick()
        local aO = CFrame.lookAt(aK.Position, Vector3.new(aL.X, aK.Position.Y, aL.Z))

        if aF.Settings.SpinAim then
            if aN > 0.15 then
                aK.CFrame = aK.CFrame * CFrame.Angles(0, math.rad(aF.Settings.SpinSpeed), 0)
            else
                aK.CFrame = aK.CFrame:Lerp(aO, aF.Settings.AimSmoothness * 2)
            end
        else
            t.CFrame = t.CFrame:Lerp(CFrame.new(t.CFrame.Position, aJ), 0.2)
            aK.CFrame = aK.CFrame:Lerp(aO, aF.Settings.AimSmoothness)
        end
    end
    local function aJ()
        if aF.State.HooksInstalled then
            return
        end

        local aK, aL = pcall(function()
            return require(d.Assets.Killers.JohnDoe.Behavior)
        end)

        if not aK or not aL then
            return
        end

        au(aF, aL, {
            CorruptEnergy = {
                BaseWindup = 0.7,
                GetPostWindup = function()
                    return aF.Settings.CorruptPostWindup
                end,
            },
        }, aI, function()
            local aM = r.Character and r.Character:FindFirstChild('HumanoidRootPart')

            return aM and ac({
                OriginPos = aM.Position,
                SearchType = 'World_3D',
                TargetFolder = B,
                MaxDistance = math.huge,
                IgnoreList = r.Character and {
                    r.Character,
                } or {},
            })
        end)

        aF.State.HooksInstalled = true
    end
    local function aK(aL)
        at(aF, aL, aG, aJ)
    end

    local aL = ao:AddToggle({
        Name = 'Enable 1x4 Aimbot',
        Callback = aE,
    })
    local aM = ao:AddToggle({
        Name = 'Wall Check',
        Callback = function(aM)
            av.Settings.WallCheck = aM
        end,
    })
    local aN = ao:AddSlider({
        Name = 'FOV Radius',
        Min = 50,
        Max = 800,
        Default = av.Settings.FOVRadius,
        Callback = function(aN)
            av.Settings.FOVRadius = aN
        end,
    })
    local aO = ao:AddSlider({
        Name = 'MassInfection prediction',
        Min = 0,
        Max = 2.5,
        Default = av.Settings.MassLeadTime,
        Callback = function(aO)
            av.Settings.MassLeadTime = aO
        end,
    })
    local aP = ao:AddSlider({
        Name = 'Entanglement prediction',
        Min = 0,
        Max = 2.5,
        Default = av.Settings.EntLeadTime,
        Callback = function(aP)
            av.Settings.EntLeadTime = aP
        end,
    })

    ao:AddList{
        Name = '1x1x1x1',
        Elems = {
            aL,
            aM,
            aN,
            aO,
            aP,
        },
    }

    local aQ = ao:AddToggle({
        Name = 'Enable John Doe Aimbot',
        Callback = aK,
    })
    local aR = ao:AddToggle({
        Name = 'Spin Aim Mode',
        Callback = function(aR)
            aF.Settings.SpinAim = aR
        end,
    })
    local aS = ao:AddToggle({
        Name = 'Double Strike Mode',
        Callback = function(aS)
            aF.Settings.DoubleStrike = aS
        end,
    })
    local aT = ao:AddSlider({
        Name = 'Spin Speed',
        Min = 10,
        Max = 100,
        Default = 20,
        Callback = function(aT)
            aF.Settings.SpinSpeed = aT
        end,
    })
    local aU = ao:AddSlider({
        Name = 'Prediction Time',
        Min = 0,
        Max = 2,
        Default = 0.5,
        Callback = function(aU)
            aF.Settings.CorruptLeadTime = aU
        end,
    })

    ao:AddList{
        Name = 'John Doe',
        Elems = {
            aQ,
            aR,
            aS,
            aT,
            aU,
        },
    }
end
do
    local aq = nil
    local ar = nil
    local as = false
    local at = 90
    local au = false

    local function av()
        return (hookmetamethod ~= nil and getnamecallmethod ~= nil)
    end

    local aw = false

    local function ax(ay)
        if not av() then
            return
        end

        as = ay

        if not aw then
            aw = true

            o.namecall.add(function(az, aA, aB)
                if as and aA == 'FireServer' and az.ClassName == 'RemoteEvent' then
                    if type(aB[1]) == 'string' and string.find(aB[1], 'C00lkiddCollision') then
                        return false
                    end
                end

                return true
            end)
        end
    end
    local function ay(az)
        if az then
            if aq then
                aq:Disconnect()
            end

            aq = f.Stepped:Connect(function()
                local aA = r.Character
                local aB = aA and aA:FindFirstChild('HumanoidRootPart')

                if aB then
                    local aC = aB:FindFirstChildWhichIsA('LinearVelocity')

                    if aC then
                        aC.LineDirection = workspace.CurrentCamera.CFrame.LookVector

                        local aD = workspace.CurrentCamera.CFrame.LookVector
                        local aE = Vector3.new(aD.X, 0, aD.Z)

                        if aE.Magnitude > 0 then
                            aB.CFrame = CFrame.lookAt(aB.Position, aB.Position + aE.Unit)
                        end
                    end
                end
            end)
        else
            if aq then
                aq:Disconnect()

                aq = nil
            end
        end
    end
    local function az(aA)
        if aA then
            if ar then
                ar:Disconnect()
            end

            ar = f.Stepped:Connect(function()
                local aB = r.Character

                if aB and aB.Name ~= 'c00lkidd' then
                    return
                end

                local aC = aB and aB:FindFirstChild('HumanoidRootPart')

                if aC then
                    local aD = aC:FindFirstChildWhichIsA('LinearVelocity')

                    if aD and aD:IsDescendantOf(aB) and not au then
                        au = true

                        task.delay(1.34, function()
                            aD:Destroy()

                            au = false
                        end)
                    end
                    if au and aD then
                        aD.LineVelocity = at
                    end
                end
            end)
        else
            if ar then
                ar:Disconnect()

                ar = nil
            end

            au = false
        end
    end

    local aA = ao:AddToggle({
        Name = 'OverRide Anti collision (rage)',
        Callback = ax,
    })
    local aB = ao:AddToggle({
        Name = 'OverRide Control (rage)',
        Callback = ay,
    })
    local aC = ao:AddToggle({
        Name = 'Custom Walk Speed',
        Callback = az,
    })
    local aD = ao:AddSlider({
        Name = 'Override Speed',
        Min = 30,
        Max = 150,
        Default = 90,
        Callback = function(aD)
            at = aD
        end,
    })
    local aE = {
        aA,
        aB,
        aC,
        aD,
    }

    for aF, aG in ipairs(o.buildOverrideHitControls(ao))do
        aE[#aE + 1] = aG
    end

    ao:AddList{
        Name = 'C00lKidd',
        Elems = aE,
    }
end
do
    local aq = nil
    local ar = nil

    local function as(at)
        if at then
            if not aq then
                local au, av = pcall(function()
                    return require(d.Assets.Killers.Slasher.Behavior)
                end)

                if au and av then
                    aq = av
                end
            end
            if aq and aq.Abilities and aq.Abilities.RagingPace and aq.Abilities.RagingPace.Callback then
                if not ar then
                    ar = hookfunction(aq.Abilities.RagingPace.Callback, function(au, av)
                        if D.CustomRagingPaceSpeed and au.Config and au.Config.Speed then
                            au.Config.EnragedSpeed = au.Config.Speed * D.RagingPaceSpeedValue
                        end
                        if type(ar) == 'function' then
                            return ar(au, av)
                        end
                    end)
                end
            end
        end
    end

    local at = ao:AddToggle({
        Name = 'Custom Raging Pace Speed',
        Callback = function(at)
            D.CustomRagingPaceSpeed = at

            as(true)
        end,
    })
    local au = ao:AddSlider({
        Name = 'Raging Pace Speed Multiplier',
        Min = 1,
        Max = 3,
        Default = D.RagingPaceSpeedValue,
        Callback = function(au)
            D.RagingPaceSpeedValue = au
        end,
    })

    ao:AddList{
        Name = 'Slasher',
        Elems = {at, au},
    }

    local av = {
        State = {HooksInstalled = false},
    }

    function InstallSixerHooks()
        if av.State.HooksInstalled then
            return
        end

        local aw, ax = pcall(function()
            return require(d.Assets.Killers.Sixer.Behavior)
        end)

        if not aw or not ax then
            return
        end

        local ay = {}

        local function az(aA, aB)
            if ax.Abilities and ax.Abilities[aA] then
                local aC = ax.Abilities[aA].Callback

                if aC then
                    ay[aA] = hookfunction(aC, function(aD, ...)
                        local aE = {...}

                        task.spawn(function()
                            if not D.DemonicPursuitAim then
                                return
                            end

                            local aF = workspace.CurrentCamera
                            local aG = r.Character
                            local aH = aG and aG:FindFirstChild('HumanoidRootPart')
                            local aI = tick() + aB

                            while tick() < aI and D.DemonicPursuitAim do
                                local aJ = nil
                                local aK = math.huge

                                for aL, aM in ipairs(B:GetChildren())do
                                    local aN = aM:FindFirstChild('HumanoidRootPart')

                                    if aN and aM ~= aG then
                                        local aO = (aN.Position - aH.Position).Magnitude

                                        if aO < aK then
                                            aK = aO
                                            aJ = aN
                                        end
                                    end
                                end

                                if aH and aF and aJ then
                                    local aL = aJ.Position
                                    local aM = (aL - aF.CFrame.Position)

                                    if aM.Magnitude >= 0.1 then
                                        N(nil, aL, 0.4, 'Camera Lock')
                                    end
                                end

                                task.wait()
                            end
                        end)

                        local aF = ay[aA]

                        if type(aF) == 'function' then
                            return aF(aD, unpack(aE))
                        end
                    end)
                end
            end
        end

        az('DemonicPursuit', 1.5)

        av.State.HooksInstalled = true
    end

    local aw = ao:AddToggle({
        Name = 'Demonic Pursuit Auto Aim',
        Callback = function(aw)
            D.DemonicPursuitAim = aw

            if aw then
                InstallSixerHooks()
            end
        end,
    })
    local ax = getNetworkLibrary()
    local ay = false
    local az

    InstallSixerInfinitePursuitHook = function()
        if ay then
            return
        end

        ax = ax or getNetworkLibrary()

        if type(ax) ~= 'table' or type(ax.FireServerConnection) ~= 'function' then
            return
        end

        ay = true
        az = hookfunction(ax.FireServerConnection, function(aA, aB, aC, ...)
            local aD = r.Character

            if D.SixerInfinitePursuit and aB == r.Name .. '666Crashed' and aD and aD.Name == 'Sixer' and aD:GetAttribute('PursuitState') ~= nil then
                local aE = select(1, ...)

                if aE == 'Landed' or aE == 'Slide' or aE == 'Crashed' then
                    return nil
                end
            end
            if D.NosferatuInfiniteDive and aB == r.Name .. 'NosAirDiveLand' and aD and aD.Name == 'Nosferatu' then
                return nil
            end

            return az(aA, aB, aC, ...)
        end)
    end

    local aA = ao:AddToggle({
        Name = 'Infinite Pursuit Hitbox Trail',
        Description = 'Keeps Demonic Pursuit active until it hits a survivor',
        Default = D.SixerInfinitePursuit,
        Callback = function(aA)
            D.SixerInfinitePursuit = aA

            InstallSixerInfinitePursuitHook()

            if not aA then
                local aB = r.Character

                if aB and aB.Name == 'Sixer' and aB:GetAttribute('PursuitState') ~= nil then
                    pcall(function()
                        ax:FireServerConnection(r.Name .. '666Crashed', 'REMOTE_EVENT', 'Slide')
                    end)
                end
            end
        end,
    })

    ao:AddList{
        Name = 'Sixer',
        Elems = {aw, aA},
    }
end
do
    local aq = nil

    local function ar(as)
        D.OverrideTPHit = as

        if aq then
            aq:Disconnect()

            aq = nil
        end
        if not as then
            return
        end

        local at = 0
        local au = 0

        aq = f.Heartbeat:Connect(function()
            if not D.OverrideTPHit then
                return
            end

            local av = os.clock()

            if av < at then
                return
            end

            at = av + 0.1

            local aw = r.Character
            local ax = aw and aw:FindFirstChildOfClass('Humanoid')
            local ay = aw and aw:FindFirstChild('HumanoidRootPart')

            if not ay or not ax or ax.Health <= 0 then
                return
            end
            if T(aw) ~= 'Killers' then
                return
            end
            if av - au < 0.35 then
                return
            end

            local az = D.OverrideTP_MinSpeed or 45

            if ax.WalkSpeed < az then
                return
            end

            local aA = D.OverrideTP_Range or 30
            local aB, aC = nil, aA
            local aD = workspace:FindFirstChild('Players') and workspace.Players:FindFirstChild('Survivors')

            for aE, aF in ipairs(aD and aD:GetChildren() or {})do
                local aG = aF:FindFirstChild('HumanoidRootPart')
                local aH = aF:FindFirstChildOfClass('Humanoid')

                if aG and aH and aH.Health > 0 then
                    local aI = (ay.Position - aG.Position).Magnitude

                    if aI < aC then
                        aB, aC = aG, aI
                    end
                end
            end

            if not aB then
                return
            end

            au = av

            local aE = aB.Position - aB.CFrame.LookVector * 3

            ay.CFrame = CFrame.lookAt(Vector3.new(aE.X, ay.Position.Y, aE.Z), aB.Position)
        end)
    end

    local as, at = nil, nil

    local function au(av)
        D.M1Visualizer = av

        if at then
            at:Disconnect()

            at = nil
        end
        if as then
            as:Destroy()

            as = nil
        end
        if not av then
            return
        end

        local aw = Instance.new('Part')

        aw.Name = 'CursedsakenM1Hitbox'
        aw.Anchored = true
        aw.CanCollide = false
        aw.CanQuery = false
        aw.CanTouch = false
        aw.CastShadow = false
        aw.Material = Enum.Material.ForceField
        aw.Color = Color3.fromRGB(255, 60, 60)
        aw.Transparency = D.M1VisualizerTransparency or 0.7
        aw.Size = Vector3.new(4.5, 6, 7.5)
        aw.Parent = workspace
        as = aw
        at = f.RenderStepped:Connect(function()
            if not D.M1Visualizer then
                return
            end

            local ax = as

            if not ax or not ax.Parent then
                return
            end

            local ay = r.Character
            local az = ay and ay:FindFirstChildOfClass('Humanoid')
            local aA = ay and ay:FindFirstChild('HumanoidRootPart')

            if not aA or not az or az.Health <= 0 or T(ay) ~= 'Killers' then
                if ax.Transparency ~= 1 then
                    ax.Transparency = 1
                end

                return
            end

            local aB = o.KillerHitboxSizes or {}
            local aC = o.HitboxZOffsets or {}
            local aD = aB[ay.Name] or Vector3.new(4.5, 6, 7.5)
            local aE = aC[ay.Name] or -2

            ax.Size = aD
            ax.CFrame = aA.CFrame * CFrame.new(0, 0, aE)
            ax.Transparency = D.M1VisualizerTransparency or 0.7

            if D.M1VisualizerMaterial then
                ax.Material = D.M1VisualizerMaterial
            end
        end)
    end

    o.RefreshSlashEffects = setupSlashEffects
    o.SetOverrideTPHit = ar
    o.SetM1Visualizer = au

    ao:AddSection('Visuals')
    o.buildM1VisualizerControls(ao)
end

local aq = ag:AddTab('Aimbot', 'Aim')

do
    aq:AddSection('Silent Aim')

    q = {
        Enabled = false,
        SelectedTarget = {},
        GeneralLeadTime = 0.15,
    }

    aq:AddDropdown({
        Name = 'Aim Target',
        Options = {
            'Void Star',
            'Corrupt Nature',
            'Infernal Cry',
            "Hunter's Feast",
            'Crystal Pitch',
            'Plasma Beam',
            'Tentacles (Grab)',
        },
        Multi = true,
        Callback = function(ar)
            q.SelectedTarget = ar
        end,
    })
    aq:AddToggle({
        Name = 'Enable Silent Aim',
        Callback = function(ar)
            q.Enabled = ar

            if ar then
                an()
            end
        end,
    })
    aq:AddSlider({
        Name = 'Silent Aim Lead (ms)',
        Min = 0,
        Max = 500,
        Default = 150,
        Callback = function(ar)
            q.GeneralLeadTime = ar / 1000
        end,
    })
    aq:AddSection('Manual Aim')

    local ar = {
        HeartbeatConn = nil,
        CharAddedConn = nil,
        CharRemovingConn = nil,
        isAimBotActive = false,
        mobileButtonCreated = false,
        MobileAimButton = nil,
        MobileAimClose = nil,
        screenGui = nil,
        aimPauseUntil = 0,
    }

    local function as(at)
        ar.aimPauseUntil = tick() + at
    end
    local function at()
        if ar.HeartbeatConn then
            ar.HeartbeatConn:Disconnect()

            ar.HeartbeatConn = nil
        end
        if ar.CharAddedConn then
            ar.CharAddedConn:Disconnect()

            ar.CharAddedConn = nil
        end
        if ar.CharRemovingConn then
            ar.CharRemovingConn:Disconnect()

            ar.CharRemovingConn = nil
        end

        ar.isAimBotActive = false
        D.CurrentTarget = nil
    end

    local au = {}

    local function av(aw)
        local ax = aw:FindFirstChild('HumanoidRootPart')

        if not ax then
            return Vector3.zero
        end

        local ay = os.clock()
        local az = ax.AssemblyLinearVelocity

        if az.Magnitude > 120 then
            az = Vector3.zero
        end

        local aA = au[aw]

        if not aA then
            aA = {
                t = ay,
                v = az,
            }
            au[aw] = aA
        else
            local aB = math.max(ay - aA.t, 1e-3)
            local aC = 1 - math.exp(-aB * 10)

            aA.v = aA.v:Lerp(az, math.clamp(aC, 0, 1))
            aA.t = ay
        end

        return aA.v
    end
    local function aw(ax)
        local ay = D.AimBotPart
        local az

        if ay == 'Head' then
            az = ax:FindFirstChild('Head')
        elseif ay == 'Torso' then
            az = ax:FindFirstChild('UpperTorso') or ax:FindFirstChild('Torso')
        end
        if not az then
            az = ax:FindFirstChild('HumanoidRootPart') or ax.PrimaryPart
        end

        return az
    end
    local function ax(ay, az, aA, aB)
        local aC = o.rayParams({az})
        local aD = ay.CFrame.Position
        local aE = workspace:Raycast(aD, (aB.Position + Vector3.new(0, 1, 0)) - aD, aC)

        if aE and not aE.Instance:IsDescendantOf(aA) then
            return false
        end

        return true
    end
    local function ay()
        at()

        if not D.AimBot then
            return
        end

        ar.isAimBotActive = true

        local az = r

        ar.CharAddedConn = az.CharacterAdded:Connect(function()
            task.wait(1)

            D.CurrentTarget = nil

            table.clear(au)
        end)
        ar.CharRemovingConn = az.CharacterRemoving:Connect(function()
            D.CurrentTarget = nil
        end)
        ar.HeartbeatConn = f.Heartbeat:Connect(function(aA)
            if tick() < ar.aimPauseUntil then
                return
            end

            local aB = az.Character

            if not aB then
                return
            end

            local aC = aB:FindFirstChild('HumanoidRootPart')
            local aD = aB:FindFirstChild('Humanoid')
            local aE = workspace.CurrentCamera

            if not aC or not aD or aD.Health <= 0 or not aE then
                return
            end

            local aF = T()
            local aG

            if D.AimTargetType == 'Auto' then
                aG = (aF == 'Killers') and B or A
            else
                aG = workspace.Players:FindFirstChild(D.AimTargetType)
            end
            if not aG then
                return
            end

            local aH = D.AimBotDistance

            local function aI()
                local aJ, aK = ac({
                    OriginPos = aC.Position,
                    SearchType = 'World_3D',
                    TargetFolder = aG,
                    MaxDistance = aH,
                    WallCheck = D.WallCheck,
                    IgnoreList = {aB, aE},
                })

                return aJ, aK
            end

            local aJ, aK

            if D.SingleTargetMode then
                local aL = D.CurrentTarget
                local aM = aL and aL.Parent
                local aN = aM and aM:FindFirstChildOfClass('Humanoid')
                local aO = aL and aN and aN.Health > 0 and aL:IsDescendantOf(workspace) and (aL.Position - aC.Position).Magnitude <= aH

                if aO and D.WallCheck then
                    aO = ax(aE, aB, aM, aL)
                end
                if not aO then
                    D.CurrentTarget = nil

                    as(0.25)

                    local aP, aQ = aI()

                    D.CurrentTarget = aQ
                    aL = aQ
                    aM = aQ and aQ.Parent
                end

                aK = aL
                aJ = aM
            else
                aJ, aK = aI()
            end
            if not aJ or not aK then
                return
            end

            local aL = aJ:FindFirstChildOfClass('Humanoid')

            if not aL or aL.Health <= 0 then
                return
            end

            local aM = aw(aJ) or aK
            local aN = av(aJ)
            local aO = D.AimBotPrediction or 0

            if D.AimBotPingComp then
                pcall(function()
                    aO = aO + az:GetNetworkPing() * 0.5
                end)
            end

            local aP = aM.Position + aN * aO
            local aQ = math.clamp((D.AimBotSmoothness or 35) / 100, 0.02, 1) * 0.6
            local aR = 1 - math.exp(-math.max(aA or 1 / 60, 1 / 240) / aQ)
            local aS = D.AimBotMethod

            if aS:find('Camera') then
                aE.CFrame = aE.CFrame:Lerp(CFrame.lookAt(aE.CFrame.Position, aP), aR)
            end
            if aS:find('HumanoidRoot') then
                local aT = Vector3.new(aP.X - aC.Position.X, 0, aP.Z - aC.Position.Z)

                if aT.Magnitude > 0.01 then
                    aC.CFrame = aC.CFrame:Lerp(CFrame.lookAt(aC.Position, aC.Position + aT.Unit), aR)
                end
            end
        end)
    end
    local function az()
        if ar.mobileButtonCreated then
            return
        end

        local aA = Q({
            name = 'MobileAim',
            text = D.AimBot and 'AIM ON' or 'AIM OFF',
            position = UDim2.new(0.8, 0, 0.7, 0),
            backgroundColor3 = Color3.fromRGB(30, 30, 30),
            borderColor3 = Color3.fromRGB(0, 120, 215),
            onClick = function(aA)
                D.AimBot = not D.AimBot

                ay()

                aA.Text = D.AimBot and 'AIM ON' or 'AIM OFF'

                if AimBotToggle then
                    AimBotToggle:SetState(D.AimBot)
                end
            end,
            onClose = function()
                ar.mobileButtonCreated = false
                ar.MobileAimButton = nil
                ar.MobileAimClose = nil
            end,
        })

        if aA then
            ar.screenGui = aA.gui
            ar.MobileAimButton = aA.button
            ar.MobileAimClose = aA.closeButton
            ar.mobileButtonCreated = true
        end
    end

    local aA = aq:AddToggle({
        Name = 'Enable Aim Bot',
        Description = 'Automatically aim at players',
        Callback = function(aA)
            D.AimBot = aA

            ay()

            if k.TouchEnabled then
                if D.AimBot and not ar.mobileButtonCreated then
                    az()
                elseif ar.mobileButtonCreated and ar.MobileAimButton then
                    ar.MobileAimButton.Text = D.AimBot and 'AIM ON' or 'AIM OFF'
                end
            end
        end,
    })

    aq:AddDropdown({
        Name = 'Aim Method',
        Description = 'Choose aim method',
        Options = {
            'Camera Lock',
            'HumanoidRoot Lock',
            'HumanoidRoot Lock + Camera Lock',
        },
        Default = D.AimBotMethod,
        Callback = function(aB)
            D.AimBotMethod = aB
        end,
    })
    aq:AddDropdown({
        Name = 'Target Type',
        Description = 'Choose who to aim at',
        Options = {
            'Auto',
            'Survivors',
            'Killers',
        },
        Default = D.AimTargetType,
        Callback = function(aB)
            D.AimTargetType = aB
            D.CurrentTarget = nil
        end,
    })
    aq:AddToggle({
        Name = 'Wall Check',
        Description = 'Aim only at visible players',
        Default = D.WallCheck or false,
        Callback = function(aB)
            D.WallCheck = aB
            D.CurrentTarget = nil
        end,
    })
    aq:AddToggle({
        Name = 'Single Target Mode',
        Description = 'Lock onto the target and dont let go',
        Default = D.SingleTargetMode,
        Callback = function(aB)
            D.SingleTargetMode = aB

            if not aB then
                D.CurrentTarget = nil
            end
        end,
    })
    aq:AddKeybind({
        Name = 'Enable Aim Bot',
        Callback = function()
            D.AimBot = not D.AimBot

            aA:SetState(D.AimBot)
        end,
    })
    aq:AddSlider({
        Name = 'Aim Distance (studs)',
        Description = 'Maximum distance to aim',
        Min = 5,
        Max = 500,
        Default = D.AimBotDistance,
        Callback = function(aB)
            D.AimBotDistance = aB
        end,
    })
    aq:AddSlider({
        Name = 'Prediction',
        Description = 'Aim prediction for moving targets',
        Min = 0,
        Max = 2,
        Default = D.AimBotPrediction,
        Callback = function(aB)
            D.AimBotPrediction = aB
        end,
    })
    aq:AddSlider({
        Name = 'Aim Smoothness',
        Description = 'Higher = slower, more human-like',
        Min = 1,
        Max = 100,
        Default = D.AimBotSmoothness,
        Callback = function(aB)
            D.AimBotSmoothness = aB
        end,
    })
    aq:AddDropdown({
        Name = 'Aim Part',
        Options = {
            'Head',
            'Torso',
            'HumanoidRootPart',
        },
        Default = D.AimBotPart,
        Callback = function(aB)
            D.AimBotPart = aB
        end,
    })
    aq:AddToggle({
        Name = 'Ping Prediction',
        Description = 'Adds half of your ping as lead time',
        Default = D.AimBotPingComp,
        Callback = function(aB)
            D.AimBotPingComp = aB
        end,
    })
end

local ar = ag:AddTab('Antis', 'Block')

do
    local as

    pcall(function()
        as = v.Schematics.StatusEffects
    end)

    local at = {}
    local au = {}

    local function av(aw)
        if as:FindFirstChild(aw) then
            return as[aw]
        end

        local ax = {
            'KillerExclusive',
            'SurvivorExclusive',
            'EventExclusive',
        }

        for ay, az in pairs(ax)do
            local aA = as:FindFirstChild(az)

            if aA and aA:FindFirstChild(aw) then
                return aA[aw]
            end
        end

        return nil
    end
    local function aw(ax)
        local ay = av(ax)

        if not ay or au[ay] then
            return
        end

        local az, aA = pcall(require, ay)

        if az and type(aA) == 'table' then
            for aB, aC in pairs(aA)do
                if type(aC) == 'function' then
                    aA[aB] = function(...)
                        if at[ax] then
                            return
                        end

                        return aC(...)
                    end
                end
            end

            au[ay] = true
        end
    end
    local function ax()
        if D.AntiFallSlowness then
            task.spawn(function()
                while D.AntiFallSlowness do
                    local ay = r.Character

                    if ay then
                        if ay:GetAttribute('NoFallSlow') ~= true then
                            ay:SetAttribute('NoFallSlow', true)
                        end
                    end

                    task.wait(1)
                end
            end)
        else
            local ay = r.Character

            if ay then
                ay:SetAttribute('NoFallSlow', false)
            end
        end
    end

    local ay = o.tryRequire(d:FindFirstChild('DirectionalSpeed', true))

    local function az()
        if D.DisableDirectionalMovement then
            task.spawn(function()
                while D.DisableDirectionalMovement do
                    local aA = r.Character

                    if aA then
                        aA:SetAttribute('DirectionalMovementDisabled', true)
                    end

                    task.wait(0.2)
                end
            end)
        else
            local aA = r.Character

            if aA then
                aA:SetAttribute('DirectionalMovementDisabled', false)
            end
        end
    end

    local aA = {}

    local function aB()
        for aC, aD in ipairs(aA)do
            aD:Disconnect()
        end

        table.clear(aA)
    end
    local function aC(aD)
        if not aD or aD:GetAttribute('InvisibilityTransparency') == nil then
            return
        end

        for aE, aF in ipairs(aD:GetDescendants())do
            if aF:IsA('BasePart') then
                if aF.Name ~= 'HumanoidRootPart' and aF.Transparency < 1 then
                    aF.Transparency = 0
                    aF.CastShadow = true
                end
            elseif (aF:IsA('Decal') or aF:IsA('Texture')) and aF.Transparency < 1 then
                aF.Transparency = 0
            end
        end
    end
    local function aD(aE)
        if aE == r then
            return
        end

        local function aF(aG)
            aA[#aA + 1] = aG:GetAttributeChangedSignal('InvisibilityTransparency'):Connect(function()
                if D.AntiInvisiblePlayers then
                    aC(aG)
                end
            end)

            if D.AntiInvisiblePlayers then
                aC(aG)
            end
        end

        if aE.Character then
            aF(aE.Character)
        end

        aA[#aA + 1] = aE.CharacterAdded:Connect(aF)
    end
    local function aE(aF)
        D.AntiInvisiblePlayers = aF

        aB()

        if not aF then
            return
        end

        for aG, aH in ipairs(c:GetPlayers())do
            aD(aH)
        end

        aA[#aA + 1] = c.PlayerAdded:Connect(aD)
    end

    local aF = ar:AddToggle({
        Name = 'Anti Invisible Players',
        Default = D.AntiInvisiblePlayers,
        Callback = aE,
    })
    local aG = {
        {
            Id = 'Bleeding',
            Name = 'Bleeding (Low HP)',
        },
        {
            Id = 'Nausea',
            Name = 'Nausea (Low HP)',
        },
        {
            Id = 'Blindness',
            Name = 'Blindness (Guest 666,1x1x1x1)',
        },
        {
            Id = 'Confusion',
            Name = 'Confusion',
        },
        {
            Id = 'Hacked',
            Name = 'Hacked (1x1x1x1)',
        },
        {
            Id = 'Glitched',
            Name = 'Glitched (1x1x1x1)',
        },
        {
            Id = 'Corrupted',
            Name = 'Corrupted (John Doe)',
        },
        {
            Id = 'Hallucination',
            Name = 'Hallucination (noli)',
        },
        {
            Id = 'Oblivious',
            Name = 'Oblivious (Nosferatu)',
        },
        {
            Id = 'Subspaced',
            Name = 'Subspaced (Taph)',
        },
        {
            Id = 'Exhausted',
            Name = 'Exhausted',
        },
        {
            Id = 'Fatigue',
            Name = 'Fatigue',
        },
        {
            Id = 'Slateskin',
            Name = 'Slateskin (slow/FOV)',
        },
        {
            Id = 'Burning',
            Name = 'Burning (Infernal Cry)',
        },
    }
    local aH = {}
    local aI = {}

    for aJ, aK in ipairs(aG)do
        aH[#aH + 1] = aK.Name
        aI[aK.Name] = aK.Id
        at[aK.Id] = false
    end

    local function aJ(aK, aL)
        local aM = aI[aK]

        if not aM then
            return
        end

        at[aM] = aL

        if aL then
            aw(aM)
        end
    end

    ar:AddDropdown({
        Name = 'Anti Debuffs',
        Description = 'Bleeding, Blindness and others',
        Options = aH,
        Multi = true,
        Default = {},
        Callback = function(aK)
            aK = type(aK) == 'table' and aK or {}

            for aL, aM in ipairs(aH)do
                aJ(aM, aK[aM] == true)
            end
            for aL, aM in ipairs(aK)do
                if type(aM) == 'string' then
                    aJ(aM, true)
                end
            end
        end,
    })

    local aK = {}

    table.insert(aK, ar:AddToggle({
        Name = 'Anti fall slowness',
        Callback = function(aL)
            D.AntiFallSlowness = aL

            ax()
        end,
    }))

    local aL = {
        'Slowness',
        'Stunned',
    }

    for aM, aN in pairs(aL)do
        at[aN] = false

        table.insert(aK, ar:AddToggle({
            Name = 'Anti ' .. aN,
            Callback = function(aO)
                at[aN] = aO

                aw(aN)
            end,
        }))
    end

    local aM = {
        'Confusion',
        'Upsidedown',
        'Babification',
    }
    local aN

    local function aO(aP)
        D.AntiTrickCandyEffects = aP

        for aQ, aR in ipairs(aM)do
            at[aR] = aP

            aw(aR)
        end

        if aN then
            aN:Disconnect()

            aN = nil
        end
        if aP then
            local aQ

            pcall(function()
                aQ = require(r:WaitForChild('PlayerScripts'):WaitForChild('PlayerModule')):GetControls()
            end)

            aN = f.RenderStepped:Connect(function()
                if aQ and aQ.moveFunction ~= r.Move then
                    aQ.moveFunction = r.Move
                end

                local aR = s:FindFirstChild('C00lCandyJumpscare')

                if aR then
                    aR:Destroy()
                end
            end)
        end
    end

    table.insert(aK, 1, ar:AddToggle({
        Name = 'Anti Trick Candy Effects',
        Description = 'Blocks candy tricks',
        Default = D.AntiTrickCandyEffects,
        Callback = aO,
    }))
    table.insert(aK, ar:AddToggle({
        Name = 'Disable directional speed',
        Callback = function(aP)
            D.DisableDirectionalSpeed = aP

            if ay then
                if aP then
                    pcall(function()
                        ay:Destroy()
                    end)
                else
                    pcall(function()
                        ay:Start()
                    end)
                end
            end
        end,
    }))
    table.insert(aK, ar:AddToggle({
        Name = 'Disable directional movement',
        Callback = function(aP)
            D.DisableDirectionalMovement = aP

            az()
        end,
    }))
    ar:AddList({
        Name = 'Movement',
        Elems = aK,
    })

    local aP, aQ

    local function aR(aS)
        D.AntiKnockback = aS

        if aP then
            aP:Disconnect()

            aP = nil
        end
        if aQ then
            aQ:Disconnect()

            aQ = nil
        end
        if not aS then
            return
        end

        local function aT(aU)
            if aU.Name == 'CursedsakenLunge' then
                return false
            end

            return aU:IsA('BodyVelocity') or aU:IsA('BodyAngularVelocity') or aU:IsA('BodyPosition')
        end
        local function aU(aV)
            for aW, aX in ipairs(aV:GetChildren())do
                if aT(aX) then
                    aX:Destroy()
                end
            end
        end
        local function aV(aW)
            if not aW then
                return
            end

            local aX = aW:WaitForChild('HumanoidRootPart', 5)

            if not aX then
                return
            end

            aP = aX.ChildAdded:Connect(function(aY)
                if not D.AntiKnockback then
                    return
                end

                task.wait()

                if aY.Parent and aT(aY) then
                    aY:Destroy()
                end
            end)
        end

        aV(r.Character)

        aQ = r.CharacterAdded:Connect(aV)
    end

    local aS
    local aT
    local aU
    local aV
    local aW
    local aX
    local aY
    local aZ

    function o.watchAndDestroy(a_, a0, a1, a2, a3)
        if not a0 or not a_ then
            return nil
        end

        local a4 = a1 and a_:GetDescendants() or a_:GetChildren()

        for a5, a6 in ipairs(a4)do
            if a2(a6) then
                a6:Destroy()
            end
        end

        local a5 = a1 and a_.DescendantAdded or a_.ChildAdded

        return a5:Connect(function(a6)
            if a2(a6) then
                task.wait()

                if (not a3 or a3()) and a6 and a6.Parent then
                    a6:Destroy()
                end
            end
        end)
    end

    local a_ = function()
        if aS then
            aS:Disconnect()

            aS = nil
        end

        aS = o.watchAndDestroy(C, D.DeleteTrail, false, function(a_)
            return string.sub(a_.Name, -12) == 'JohnDoeTrail'
        end)
    end
    local a0 = function()
        if aT then
            aT:Disconnect()

            aT = nil
        end

        local a0 = not D.WalkablePuddle

        local function a1(a2)
            return a2:IsA('BasePart') and (a2.Name == 'Shadow' or string.sub(a2.Name, -6) == 'Puddle')
        end

        for a2, a3 in ipairs(C:GetDescendants())do
            if a1(a3) then
                a3.CanTouch = a0
            end
        end

        if D.WalkablePuddle then
            aT = C.DescendantAdded:Connect(function(a2)
                if a1(a2) then
                    task.wait()

                    if D.WalkablePuddle and a2.Parent then
                        a2.CanTouch = false
                    end
                end
            end)
        end
    end
    local a1 = function()
        if aU then
            aU:Disconnect()

            aU = nil
        end

        aU = o.watchAndDestroy(C, D.DeleteSpikes, false, function(a1)
            return a1.Name == 'Spike' or a1.Name == 'SpikeCollision'
        end, function()
            return D.DeleteSpikes
        end)
    end
    local a2 = function()
        if aV then
            aV:Disconnect()

            aV = nil
        end

        aV = o.watchAndDestroy(C, D.AntiFakeGenerators, true, function(a2)
            return a2.Name == 'FakeGenerator' or a2.Name == 'Fake Generator'
        end, function()
            return D.AntiFakeGenerators
        end)
    end
    local a3 = function()
        if aW then
            aW:Disconnect()

            aW = nil
        end

        aW = o.watchAndDestroy(C, D.AntiFakeNoli, true, function(a3)
            return a3.Name == 'Fake Noli' or a3.Name == 'FakeNoli'
        end, function()
            return D.AntiFakeNoli
        end)
    end
    local a4 = function()
        if aX then
            aX:Disconnect()

            aX = nil
        end

        aX = o.watchAndDestroy(C, D.AntiClone007n7, false, function(a4)
            return a4.Name == '007n7'
        end, function()
            return D.AntiClone007n7
        end)
    end
    local a5 = function()
        if aY then
            aY:Disconnect()

            aY = nil
        end
        if aZ then
            aZ:Disconnect()

            aZ = nil
        end
        if D.AntiPull then
            local a5 = function(a5)
                if not a5 then
                    return
                end

                local a6 = a5:WaitForChild('HumanoidRootPart', 5)

                if a6 then
                    local function a7(a8)
                        if T(a5) == 'Killers' or not a8:IsA('BodyPosition') then
                            return
                        end

                        local a9 = a8.MaxForce == Vector3.new(10000, 7000, 10000)
                        local ba = a8.D == 1250

                        if a9 or ba then
                            a8:Destroy()
                        end
                    end

                    for a8, a9 in ipairs(a6:GetChildren())do
                        a7(a9)
                    end

                    aY = a6.ChildAdded:Connect(function(a8)
                        task.wait()

                        if D.AntiPull and a8 and a8.Parent then
                            a7(a8)
                        end
                    end)
                end
            end

            a5(r.Character)

            aZ = r.CharacterAdded:Connect(a5)
        end
    end
    local a6
    local a7

    local function a8(a9)
        if a6 then
            a6:Disconnect()

            a6 = nil
        end
        if a7 then
            a7:Disconnect()

            a7 = nil
        end

        local function ba(bb)
            if not bb then
                return
            end

            local bc = bb:FindFirstChild('MapBoundaries')

            if not bc then
                return
            end

            local function bd(be)
                if not be then
                    return
                end

                for bf, bg in ipairs(be:GetDescendants())do
                    if bg:IsA('BasePart') then
                        bg.CanCollide = not a9
                    end
                end
            end

            local be = bc:FindFirstChild('KillerDoors')
            local bf = bc:FindFirstChild('KillerOnly')

            if not a9 then
                bd(be)
                bd(bf)

                return
            end

            bd(be)
            bd(bf)

            a6 = bc.DescendantAdded:Connect(function(bg)
                if bg:IsA('BasePart') and (bg:IsDescendantOf(be or bg) or bg:IsDescendantOf(bf or bg)) then
                    bg.CanCollide = false
                end
            end)
        end

        local bb = C:FindFirstChild('Map')

        if bb then
            ba(bb)
        end

        a7 = C.ChildAdded:Connect(function(bc)
            if bc.Name == 'Map' then
                ba(bc)
            end
        end)
    end

    local a9 = nil

    local function ba(bb)
        D.NoAbilitySlowdown = bb

        if a9 then
            a9:Disconnect()

            a9 = nil
        end
        if not bb then
            return
        end

        local function bc(bd)
            if not bd or not D.NoAbilitySlowdown then
                return
            end

            for be, bf in ipairs({
                bd:FindFirstChild('SpeedMultipliers'),
                bd:FindFirstChild('SpeedCapMultipliers'),
            })do
                for bg, bh in ipairs(bf and bf:GetChildren() or {})do
                    if bh:IsA('NumberValue') and bh.Name ~= SPEED_MULTIPLIER_NAME and bh.Value < 1 then
                        bh.Value = 1
                    end
                end
            end
        end

        local bd = 0

        a9 = f.Heartbeat:Connect(function(be)
            bd += be

            if bd < 0.2 then
                return
            end

            bd = 0

            bc(r.Character)
        end)

        bc(r.Character)
    end

    local bb = {
        aF,
        ar:AddToggle({
            Name = 'No Slowdown From Abilities',
            Description = 'Neutralizes ability SpeedMultipliers below 1x',
            Callback = ba,
        }),
        ar:AddToggle({
            Name = 'Anti Knockback',
            Description = 'Removes knockback',
            Callback = aR,
        }),
        ar:AddToggle({
            Name = 'Disable killer Door Collision',
            Callback = a8,
        }),
        ar:AddToggle({
            Name = 'Delete Trail',
            Callback = function(bb)
                D.DeleteTrail = bb

                a_()
            end,
        }),
        ar:AddToggle({
            Name = 'Delete Spikes',
            Callback = function(bb)
                D.DeleteSpikes = bb

                a1()
            end,
        }),
        ar:AddToggle({
            Name = 'Walkable John Doe & Nos puddle',
            Callback = function(bb)
                D.WalkablePuddle = bb

                a0()
            end,
        }),
        ar:AddToggle({
            Name = 'Anti Fake Generators',
            Callback = function(bb)
                D.AntiFakeGenerators = bb

                a2()
            end,
        }),
        ar:AddToggle({
            Name = 'Anti Fake Noli',
            Callback = function(bb)
                D.AntiFakeNoli = bb

                a3()
            end,
        }),
        ar:AddToggle({
            Name = 'Anti Clone 007n7',
            Callback = function(bb)
                D.AntiClone007n7 = bb

                a4()
            end,
        }),
        ar:AddToggle({
            Name = 'Anti Pull',
            Description = 'Bloodhook, Void Star & Azure tentacles',
            Callback = function(bb)
                D.AntiPull = bb

                a5()
            end,
        }),
    }

    ar:AddList({
        Name = 'Utilities',
        Elems = bb,
    })
end

local as = ag:AddTab('Misc', 'Misc')

do
    local at = nil

    (function()
        local au, av = pcall(function()
            return require(d.Systems.Player.Frontend.GameBinders.YoricksGhostClientBinder)
        end)

        if not au or type(av) ~= 'table' then
            return
        end

        local function aw(ax)
            return tostring(ax or ''):lower():gsub('[^%w%s]', ''):gsub('%s+', ' '):match('^%s*(.-)%s*$')
        end

        local ax = {
            [ [[who amongst these poor souls have lost their mind to the bloodshed]]] = {
                ['c00lkidd'] = true,
                ['stalker'] = true,
                ['guest 666'] = true,
            },
            [ [[who amongst these poor souls entered willingly without the star]]] = {
                ['noli'] = true,
                ['c00lkidd'] = true,
            },
            [ [[who amongst these poor souls hold a contempt towards another]]] = {
                ['1x1x1x1'] = true,
                ['guest 666'] = true,
                ['azure'] = true,
            },
            ['who amongst these poor souls follow the morning star'] = {
                ['nosferatu'] = true,
                ['azure'] = true,
                ['itrapped'] = true,
            },
            ['who amongst these poor souls found solace in this realm'] = {
                ['c00lkidd'] = true,
                ['noli'] = true,
                ['nosferatu'] = true,
            },
            [ [[who amongst these poor souls have exploited in the world extensively]]] = {
                ['noli'] = true,
                ['c00lkidd'] = true,
                ['itrapped'] = true,
            },
            ['who amongst these poor souls had an ill fated end'] = {
                ['azure'] = true,
                ['slasher'] = true,
                ['john doe'] = true,
            },
            [ [[who amongst these poor souls have interacted with the admins]]] = {
                ['john doe'] = true,
                ['itrapped'] = true,
                ['1x1x1x1'] = true,
            },
            ['who amongst these poor souls has a blade from the heights'] = {
                ['c00lkidd'] = true,
                ['1x1x1x1'] = true,
                ['itrapped'] = true,
            },
            ['who amongst these poor souls play alone in their stories'] = {
                ['noli'] = true,
                ['nosferatu'] = true,
                ['stalker'] = true,
            },
        }
        local ay, az = nil, 0
        local aA

        aA = hookfunction(av.__talk, function(aB, aC, ...)
            if type(aC) == 'string' and aC:find('Who amongst these poor souls', 1, true) then
                ay, az = aC, os.clock()
            end

            return aA(aB, aC, ...)
        end)

        local aB

        aB = hookfunction(av.__displayResponseUI, function(aC, aD, aE, ...)
            local aF = aB(aC, aD, aE, ...)

            if D.AutoGhostRiddles and type(aE) == 'table' then
                local aG = os.clock()
                local aH = table.clone(aE)

                task.spawn(function()
                    while os.clock() - aG < 1.25 and az < aG - 0.1 do
                        task.wait(0.02)
                    end

                    local aI = az >= aG - 0.1 and ay or nil
                    local aJ = aI and ax[aw(aI)] or nil
                    local aK, aL = nil, 0

                    if aJ then
                        for aM, aN in ipairs(aH)do
                            if aJ[aw(aN)] then
                                aL = aL + 1
                                aK = aM
                            end
                        end
                    end
                    if aL ~= 1 then
                        aK = nil
                    end
                    if aK and D.AutoGhostRiddles and aC.__activeChannel and aC.__activeChannel.Generation == aD then
                        aC:__giveAnswer(aK)
                    end
                end)
            end

            return aF
        end)

        as:AddSection('Map Objectives')

        D.AutoGhostRiddles = false

        as:AddToggle({
            Name = 'Auto Ghost Riddles',
            Default = false,
            Callback = function(aC)
                D.AutoGhostRiddles = aC
            end,
        })
    end)()

    local au = {}
    local av
    local aw = {}
    local ax = {}

    o.SpectateTimerGeneration = 0

    local function ay()
        for az, aA in ipairs(aw)do
            aA:Disconnect()
        end

        table.clear(aw)

        if av then
            av:Destroy()

            av = nil
        end
    end
    local function az()
        local aA = {}

        for aB in pairs(ax)do
            if aB.Parent == c then
                aA[#aA + 1] = aB
            else
                ax[aB] = nil
            end
        end

        table.sort(aA, function(aB, aC)
            return aB.DisplayName:lower() < aC.DisplayName:lower()
        end)

        if not D.SpectateDetector then
            ay()

            return
        end
        if #aA == 0 then
            if av and av:FindFirstChild('Panel') then
                av.Panel.Visible = false
            end

            return
        end
        if not av then
            local aB = Instance.new('ScreenGui')

            aB.Name = 'CursedsakenSpectators'
            aB.ResetOnSpawn = false
            aB.IgnoreGuiInset = false
            aB.DisplayOrder = 90
            aB.Parent = gethui and gethui() or game:GetService('CoreGui')

            local aC = Instance.new('Frame')

            aC.Name = 'Panel'
            aC.AnchorPoint = Vector2.new(1, 0)
            aC.Position = UDim2.new(1, -10, 0, 38)
            aC.Size = UDim2.fromOffset(190, 42)
            aC.AutomaticSize = Enum.AutomaticSize.Y
            aC.BackgroundColor3 = Color3.fromRGB(17, 20, 25)
            aC.BackgroundTransparency = 0.08
            aC.BorderSizePixel = 0
            aC.Active = true
            aC.Parent = aB

            local aD = game:GetService('UserInputService')
            local aE, aF, aG, aH = false, nil, nil, nil

            table.insert(aw, aC.InputBegan:Connect(function(aI)
                if aI.UserInputType ~= Enum.UserInputType.MouseButton1 and aI.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                aE = true
                aG = aI.Position
                aH = aC.Position

                local aJ

                aJ = aI.Changed:Connect(function()
                    if aI.UserInputState == Enum.UserInputState.End then
                        aE = false

                        if aJ then
                            aJ:Disconnect()
                        end
                    end
                end)
            end))
            table.insert(aw, aC.InputChanged:Connect(function(aI)
                if aI.UserInputType == Enum.UserInputType.MouseMovement or aI.UserInputType == Enum.UserInputType.Touch then
                    aF = aI
                end
            end))
            table.insert(aw, aD.InputChanged:Connect(function(aI)
                if not aE or aI ~= aF or not aG or not aH then
                    return
                end

                local aJ = aI.Position - aG

                aC.Position = UDim2.new(aH.X.Scale, aH.X.Offset + aJ.X, aH.Y.Scale, aH.Y.Offset + aJ.Y)
            end))

            Instance.new('UICorner', aC).CornerRadius = UDim.new(0, 8)

            local aI = Instance.new('UIStroke', aC)

            aI.Color = Color3.fromRGB(205, 76, 84)
            aI.Transparency = 0.2
            aI.Thickness = 1

            local aJ = Instance.new('UIPadding', aC)

            aJ.PaddingTop, aJ.PaddingBottom = UDim.new(0, 7), UDim.new(0, 7)
            aJ.PaddingLeft, aJ.PaddingRight = UDim.new(0, 8), UDim.new(0, 8)

            local aK = Instance.new('UIListLayout', aC)

            aK.Padding = UDim.new(0, 4)
            aK.SortOrder = Enum.SortOrder.LayoutOrder

            local aL = Instance.new('TextLabel')

            aL.Name = 'Title'
            aL.LayoutOrder = 0
            aL.Size = UDim2.new(1, 0, 0, 18)
            aL.BackgroundTransparency = 1
            aL.Font = Enum.Font.GothamBold
            aL.TextSize = 13
            aL.TextColor3 = Color3.fromRGB(255, 112, 119)
            aL.TextXAlignment = Enum.TextXAlignment.Left
            aL.Parent = aC
            av = aB
        end

        local aB = av.Panel

        aB.Visible = true
        aB.Title.Text = 'WATCHING YOU  \u{2022}  ' .. #aA

        for aC, aD in ipairs(aB:GetChildren())do
            if aD:GetAttribute('SpectatorRow') then
                aD:Destroy()
            end
        end
        for aC, aD in ipairs(aA)do
            local aE = Instance.new('TextLabel')

            aE.Name = 'Spectator_' .. aD.UserId

            aE:SetAttribute('SpectatorRow', true)

            aE.LayoutOrder = aC
            aE.Size = UDim2.new(1, 0, 0, 17)
            aE.BackgroundColor3 = Color3.fromRGB(28, 33, 40)
            aE.BackgroundTransparency = 0.2
            aE.BorderSizePixel = 0
            aE.Font = Enum.Font.Gotham
            aE.TextSize = 11
            aE.TextColor3 = Color3.fromRGB(232, 236, 241)
            aE.TextXAlignment = Enum.TextXAlignment.Left

            local aF = math.max(0, math.floor(os.clock() - (ax[aD] or os.clock())))

            aE.Text = '   \u{1f441}  ' .. aD.DisplayName .. (aD.DisplayName ~= aD.Name and ('  @' .. aD.Name) or '') .. '  \u{2022}  ' .. aF .. 's'
            aE.Parent = aB
            Instance.new('UICorner', aE).CornerRadius = UDim.new(0, 5)
        end
    end
    local function aA()
        for aB, aC in ipairs(au)do
            aC:Disconnect()
        end

        table.clear(au)
    end
    local function aB(aC)
        D.SpectateDetector = aC

        o.SpectateTimerGeneration += 1

        aA()
        table.clear(ax)
        ay()

        if not aC then
            return
        end

        local function aD(aE)
            if aE == r then
                return
            end

            local aF = aE:GetAttribute('SpectateTargetUserId') == r.UserId

            if aF and not ax[aE] then
                ax[aE] = os.clock()

                az()
            elseif not aF and ax[aE] then
                ax[aE] = nil

                az()
            end
        end
        local function aE(aF)
            if aF == r then
                return
            end

            aD(aF)
            table.insert(au, aF:GetAttributeChangedSignal('SpectateTargetUserId'):Connect(function()
                aD(aF)
            end))
        end

        for aF, aG in ipairs(c:GetPlayers())do
            aE(aG)
        end

        table.insert(au, c.PlayerAdded:Connect(aE))
        table.insert(au, c.PlayerRemoving:Connect(function(aF)
            if ax[aF] then
                ax[aF] = nil

                az()
            end
        end))

        o.SpectateTimerGeneration += 1

        local aF = o.SpectateTimerGeneration

        task.spawn(function()
            while D.SpectateDetector and aF == o.SpectateTimerGeneration do
                if next(ax) then
                    az()
                end

                task.wait(1)
            end
        end)
        az()
    end

    local aC = false
    local aD

    local function aE()
        if aC then
            return true
        end
        if type(hookfunction) ~= 'function' then
            return false
        end

        local aF = getNetworkLibrary()

        if type(aF) ~= 'table' or type(aF.FireServerConnection) ~= 'function' then
            return false
        end

        aD = hookfunction(aF.FireServerConnection, function(aG, aH, aI, ...)
            if D.AntiDetectSpectate and aH == 'SetSpectateTarget' and select(1, ...) ~= nil then
                return nil
            end

            return aD(aG, aH, aI, ...)
        end)
        aC = true

        return true
    end
    local function aF(aG)
        D.AntiDetectSpectate = aG

        if not aG or not aE() then
            return
        end

        local aH = getNetworkLibrary()

        pcall(function()
            aH:FireServerConnection('SetSpectateTarget', 'REMOTE_EVENT')
        end)
    end

    as:AddSection('Awareness')
    as:AddToggle({
        Name = 'Spectate Detector',
        Description = 'Shows spectators',
        Default = D.SpectateDetector,
        Callback = aB,
    })
    as:AddToggle({
        Name = 'Anti Detect Spectate',
        Description = 'Hides who you spectate',
        Default = D.AntiDetectSpectate,
        Callback = aF,
    })
    as:AddSection('Gameplay')

    local aG = nil
    local aH

    local function aI()
        if aH then
            return aH
        end

        local aJ, aK = pcall(function()
            return require(d.Modules.Utilities.PlayerList)
        end)

        if aJ and type(aK) == 'table' then
            aH = aK
        end

        return aH
    end
    local function aJ(aK)
        D.AlwaysShowPlayerList = aK

        if aG then
            aG:Disconnect()

            aG = nil
        end

        local aL = aI()

        if not aL then
            return
        end
        if not aK then
            pcall(function()
                if aL.ListEnabled then
                    aL:TogglePlayerList(false, true)
                end
            end)

            return
        end

        aG = f.Heartbeat:Connect(function()
            if not D.AlwaysShowPlayerList then
                return
            end

            local aM = os.clock()

            if aM < (o.PlayerListNextCheck or 0) then
                return
            end

            o.PlayerListNextCheck = aM + 0.5

            pcall(function()
                if not aL.ListEnabled then
                    aL:TogglePlayerList(true, true)
                end
            end)
        end)
    end

    as:AddToggle({
        Name = 'Always Show Player List',
        Description = 'Keeps the player list visible',
        Callback = aJ,
    })

    local aK = false

    as:AddButton({
        Name = 'Change Mobile UI',
        Callback = function()
            if aK then
                F:Notification({
                    Name = 'Mobile UI',
                    Description = 'Editor already loaded - use the small UI button on the left',
                    Duration = 4,
                })

                return
            end

            aK = true

            K([[https://raw.githubusercontent.com/zxcursedsocute/Fish-It/refs/heads/main/nighier]], nil, function()
                aK = false

                F:Notification({
                    Name = 'Mobile UI',
                    Description = 'Failed to load editor',
                    Duration = 4,
                })
            end)
        end,
    })

    local function aL(aM)
        local aN = aM:FindFirstChild('Return', true)

        if aN then
            firesignal(aN.MouseButton1Click)
        end
    end
    local function aM()
        for aN, aO in pairs(s:GetChildren())do
            if aO.Name == 'EndScreen' then
                task.wait(0.1)
                aL(aO)
            end
        end

        at = s.ChildAdded:Connect(function(aN)
            if aN.Name == 'EndScreen' then
                task.wait(0.2)
                aL(aN)
            end
        end)
    end

    as:AddToggle({
        Name = 'Auto Close End Game Screen',
        Callback = function(aN)
            D.AutoCloseEndGameScreen = aN

            if aN then
                aM()
            else
                if at then
                    at:Disconnect()

                    at = nil
                end
            end
        end,
    })

    local aN = 0

    as:AddToggle({
        Name = 'Anti AFK Kill',
        Description = 'Prevents the in-round 60 second AFK death',
        Callback = function(aO)
            D.DisableAFKInsanity = aO

            aN += 1

            local aP = aN

            if not aO then
                return
            end

            task.spawn(function()
                local aQ, aR = nil, os.clock()

                while D.DisableAFKInsanity and aP == aN do
                    local aS = r.Character
                    local aT = aS and aS:FindFirstChildOfClass('Humanoid')
                    local aU = aS and aS:FindFirstChild('HumanoidRootPart')

                    if aU and aT and aT.Health > 0 and aS.Parent and aS.Parent.Name ~= 'Spectating' then
                        if not aQ or (aU.Position - aQ).Magnitude > 0.05 then
                            aQ, aR = aU.Position, os.clock()
                        elseif os.clock() - aR >= 55 then
                            aT:MoveTo(aU.Position + Vector3.new(0, 0, 0.1))

                            aR = os.clock()
                        end
                    else
                        aQ, aR = nil, os.clock()
                    end

                    task.wait(1)
                end
            end)
        end,
    })
    as:AddSection('Lighting')

    local aO = Color3.fromRGB(128, 128, 128)
    local aP = Color3.fromRGB(220, 220, 220)
    local aQ
    local aR

    local function aS()
        if l.FogEnd ~= 9999 then
            l.FogEnd = 9999
        end
        if l.GlobalShadows ~= false then
            l.GlobalShadows = false
        end
        if l.OutdoorAmbient ~= aO then
            l.OutdoorAmbient = aO
        end
        if l.Ambient ~= aP then
            l.Ambient = aP
        end

        local aT = l:FindFirstChildOfClass('Atmosphere')

        if aT then
            aT:Destroy()
        end
    end

    as:AddToggle({
        Name = 'Full Bright + No Fog',
        Callback = function(aT)
            if aT then
                aS()

                aQ = l.Changed:Connect(aS)
                aR = l.ChildAdded:Connect(aS)
            else
                if aQ then
                    aQ:Disconnect()

                    aQ = nil
                end
                if aR then
                    aR:Disconnect()

                    aR = nil
                end
            end
        end,
    })
    as:AddSection('Chat')

    local aT
    local aU
    local aV

    local function aW()
        if not aT then
            aT = j:FindFirstChildOfClass('ChatWindowConfiguration')
        end
        if aT and aT.Enabled ~= true then
            aT.Enabled = true
        end
    end

    as:AddToggle({
        Name = 'Turn on chat',
        Callback = function(aX)
            if aX then
                aW()

                if aT then
                    aU = aT:GetPropertyChangedSignal('Enabled'):Connect(aW)
                end

                aV = j.ChildAdded:Connect(function(aY)
                    if aY:IsA('ChatWindowConfiguration') then
                        aT = aY

                        aW()

                        if aU then
                            aU:Disconnect()
                        end

                        aU = aT:GetPropertyChangedSignal('Enabled'):Connect(aW)
                    end
                end)
            else
                if aU then
                    aU:Disconnect()

                    aU = nil
                end
                if aV then
                    aV:Disconnect()

                    aV = nil
                end
            end
        end,
    })

    local aX = false

    local function aY()
        aX = D.SidebarVisibility

        local aZ = d:FindFirstChild('Systems') and d.Systems:FindFirstChild('Player') and d.Systems.Player:FindFirstChild('UI') and d.Systems.Player.UI:FindFirstChild('SidebarHandler')
        local a_

        if aZ then
            local a0, a1 = pcall(require, aZ)

            if a0 and type(a1) == 'table' then
                a_ = a1
            end
        end
        if not aX then
            if a_ then
                pcall(function()
                    a_:ToggleSidebarButtons(false)
                end)
            end

            local a0 = s:FindFirstChild('MainUI')
            local a1 = a0 and a0:FindFirstChild('Sidebar')

            if a1 then
                a1.Visible = false
            end

            return
        end

        task.spawn(function()
            while aX and D.SidebarVisibility do
                if a_ then
                    pcall(function()
                        a_:ToggleSidebarButtons(true)
                    end)
                end

                local a0 = s:FindFirstChild('MainUI')
                local a1 = a0 and a0:FindFirstChild('Sidebar')

                if a1 and a1.Visible ~= true then
                    a1.Visible = true
                end

                task.wait(0.2)
            end
        end)
    end

    as:AddToggle({
        Name = 'Enable Sidebar Visibility',
        Callback = function(aZ)
            D.SidebarVisibility = aZ

            aY()
        end,
    })
    as:AddSection('Camera')
    as:AddToggle({
        Name = 'Infinite Zoom + Noclip',
        Callback = function(aZ)
            if aZ then
                r.CameraMaxZoomDistance = 10000
            else
                r.CameraMaxZoomDistance = 12
            end

            local a_ = (debug and debug.setconstant) or setconstant
            local a0 = (debug and debug.getconstants) or getconstants
            local a1 = r.PlayerScripts.PlayerModule.CameraModule.ZoomController.Popper

            for a2, a3 in pairs(getgc())do
                if type(a3) == 'function' and getfenv(a3).script == a1 then
                    for a4, a5 in pairs(a0(a3))do
                        local a6 = tonumber(a5)

                        if aZ and a6 == 0.25 then
                            a_(a3, a4, 0)
                        elseif not aZ and a6 == 0 then
                            a_(a3, a4, 0.25)
                        end
                    end
                end
            end
        end,
    })
    as:AddSection('Performance')
    as:AddButton({
        Name = 'Anti Lags',
        Callback = function()
            loadstring(game:HttpGet(
[[https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/test]]))()
        end,
    })
    as:AddSection('Spoof Device')

    local aZ = r:GetAttribute('Device') or (k.TouchEnabled and not k.KeyboardEnabled and 'Mobile') or (k.GamepadEnabled and not k.KeyboardEnabled and 'Console') or 'PC'
    local a_ = aZ
    local a0 = false
    local a1

    local function a2(a3)
        a1 = a1 or getNetworkLibrary()

        if type(a1) == 'table' and type(a1.FireServerConnection) == 'function' then
            a1:FireServerConnection('SetDevice', 'REMOTE_EVENT', a3)
        end
    end

    as:AddDropdown({
        Name = 'Server Device',
        Description = 'Device shown to the server',
        Options = {
            'PC',
            'Mobile',
            'Console',
            'Unknown',
        },
        Default = {a_},
        Callback = function(a3)
            a_ = type(a3) == 'table' and (a3[1] or next(a3)) or a3

            if a0 then
                a2(a_)
            end
        end,
    })
    as:AddToggle({
        Name = 'Device Spoofer',
        Description = 'Changes the device visible to the server',
        Callback = function(a3)
            a0 = a3

            a2(a3 and a_ or aZ)
        end,
    })
    as:AddSection('Players & Spectate')

    local a3 = setmetatable({}, {
        __mode = 'k',
    })

    local function a4(a5)
        local a6 = a3[a5]

        if not a6 then
            a6 = {
                Conns = {},
                Transparency = a5.Transparency,
            }

            for a7, a8 in ipairs({
                a5:GetPropertyChangedSignal('Transparency'),
                a5.Changed,
            })do
                for a9, ba in ipairs(getconnections(a8))do
                    ba:Disable()

                    a6.Conns[#a6.Conns + 1] = ba
                end
            end

            a3[a5] = a6
        end

        a5.Transparency = 0.2
    end
    local function a5(a6)
        local a7 = a3[a6]

        if not a7 then
            return
        end

        for a8, a9 in ipairs(a7.Conns)do
            a9:Enable()
        end

        if a6.Parent then
            a6.Transparency = a7.Transparency
        end

        a3[a6] = nil
    end
    local function a6()
        if not D.SeeGhost then
            return
        end

        local a7 = b.Players.Spectating
        local a8 = {}

        for a9, ba in ipairs(a7:GetChildren())do
            local bb = ba:FindFirstChild('Head')
            local bc = bb and #getconnections(bb:GetPropertyChangedSignal('Transparency')) > 0

            for bd, be in ipairs(ba:GetDescendants())do
                if be:IsA('BasePart') and be.Name ~= 'HumanoidRootPart' and be.Name ~= 'NoclipDetector' and (a3[be] or (bc and be.Transparency > 0.9)) then
                    a8[be] = true

                    a4(be)
                end
            end
        end
        for a9 in pairs(a3)do
            if not a8[a9] then
                a5(a9)
            end
        end
    end

    as:AddToggle({
        Name = 'See Ghost',
        Description = 'Shows killed players walking as ghosts',
        Callback = function(a7)
            D.SeeGhost = a7

            if a7 then
                a6()
            else
                for a8 in pairs(a3)do
                    a5(a8)
                end
            end
        end,
    })

    o.GhostScan = f.Heartbeat:Connect(function()
        if not D.SeeGhost then
            return
        end

        local a7 = os.clock()

        if a7 < (o.GhostScanNext or 0) then
            return
        end

        o.GhostScanNext = a7 + 1

        a6()
    end)

    local a7 = {
        {
            Label = 'Killer Wins',
            Id = 'Stat:KillerWins',
        },
        {
            Label = 'Survivor Wins',
            Id = 'Stat:SurvivorWins',
        },
        {
            Label = 'Kills',
            Id = 'Stat:Kills',
        },
        {
            Label = 'Objectives',
            Id = 'Stat:ObjectivesCompleted',
        },
        {
            Label = 'Time Played',
            Id = 'Stat:TimePlayed',
        },
    }
    local a8 = {}
    local a9 = false

    local function ba()
        if a9 then
            return
        end

        local bb = d:FindFirstChild('Modules')
        local bc = bb and bb:FindFirstChild('Utilities')
        local bd = bc and bc:FindFirstChild('PlayerList')
        local be = bd and bd:FindFirstChild('Profile')
        local bf = be and o.tryRequire(be:FindFirstChild('Showcase'))

        if not bf then
            return
        end

        local bg = bf.GetSaved

        bf.GetSaved = function(bh)
            local bi = bg(bh) or {}
            local bj = bf.Slots
            local bk = {}

            for bl, bm in ipairs(a8)do
                if #bk < bj then
                    bk[#bk + 1] = bm
                end
            end
            for bl, bm in ipairs(bi)do
                if #bk < bj and bm ~= '' and not table.find(bk, bm) then
                    bk[#bk + 1] = bm
                end
            end

            while#bk < bj do
                bk[#bk + 1] = ''
            end

            return bk
        end
        a9 = true
    end

    as:AddDropdown({
        Name = 'Showcase Stats',
        Description = 'Your stats inside every profile card',
        Multi = true,
        Default = {},
        Options = {
            'Killer Wins',
            'Survivor Wins',
            'Kills',
            'Objectives',
            'Time Played',
        },
        Callback = function(bb)
            ba()

            local bc = {}

            for bd, be in ipairs(a7)do
                if bb[be.Label] then
                    bc[#bc + 1] = be.Id
                end
            end

            a8 = bc
        end,
    })
    ba()

    local bb = {}
    local bc = {}
    local bd = {}
    local be = {}
    local bf = {}

    local function bg()
        bd = c:GetPlayers()

        table.clear(bb)
        table.clear(bc)

        for bh, bi in ipairs(bd)do
            bb[bi.Name] = true

            local bj = bi.DisplayName

            if bj ~= bi.Name then
                bc[bj] = true
            end
        end
    end

    local bh = {
        TextLabel = true,
        TextButton = true,
        TextBox = true,
    }

    local function bi(bj)
        if bj.Name == 'Username' or bj.Name == 'ActorName' then
            local bk = bj.Parent

            if bk and bk.Name == 'Spectate' then
                return true
            end
        end

        return false
    end
    local function bj(bk)
        if not getconnections then
            return
        end

        for bl, bm in pairs(getconnections(bk.Changed))do
            bm:Disable()
        end
        for bl, bm in pairs(getconnections(bk:GetPropertyChangedSignal('Text')))do
            bm:Disable()
        end
    end
    local function bk()
        local bl = r.PlayerGui:FindFirstChild('MainUI')
        local bm = bl and bl:FindFirstChild('Spectate')

        if bm then
            local bn = bm:FindFirstChild('Username')
            local bo = bm:FindFirstChild('ActorName')

            if bn then
                bj(bn)
            end
            if bo then
                bj(bo)
            end
        end
    end
    local function bl(bm)
        if not D.NicknameReplacerEnabled then
            return false
        end

        local bn = bm.Text

        if bn and bn ~= '' then
            local bo = 'CursedSaken Protection'
            local bp = bn
            local bq = false

            if not be[bm] then
                be[bm] = bp
            end
            if bb[bn] or bc[bn] then
                bn = bo
                bq = true
            else
                for br in pairs(bb)do
                    if bn:find(br, 1, true) then
                        bn = bn:gsub(br, bo)
                        bq = true
                    end
                end
                for br in pairs(bc)do
                    if bn:find(br, 1, true) then
                        bn = bn:gsub(br, bo)
                        bq = true
                    end
                end
            end
            if bq then
                bm.Text = bn

                return true
            end
        end

        return false
    end
    local function bm(bn)
        if be[bn] then
            bn.Text = be[bn]
            be[bn] = nil

            return true
        end

        return false
    end
    local function bn(bo)
        local bp = s:GetDescendants()
        local bq = {}
        local br, bs = 0, 0

        for bt = 1, #bp do
            local bu = bp[bt]

            if bh[bu.ClassName] then
                br = br + 1
                bq[br] = bu
            end
        end

        local bt = 25
        local bu = math.ceil(br / bt)

        for bv = 1, bu do
            local bw = (bv - 1) * bt + 1
            local bx = math.min(bv * bt, br)

            for by = bw, bx do
                if bo then
                    if bm(bq[by]) then
                        bs = bs + 1
                    end
                else
                    if bl(bq[by]) then
                        bs = bs + 1
                    end
                end
            end

            if bv < bu then
                task.wait()
            end
        end

        return br, bs
    end
    local function bo()
        o.disconnectAll(bf)
        bk()

        local function bp(bq)
            if bh[bq.ClassName] then
                local br = bq:GetPropertyChangedSignal('Text'):Connect(function()
                    bl(bq)
                end)

                table.insert(bf, br)

                local bs

                bs = bq.AncestryChanged:Connect(function()
                    if not bq.Parent then
                        be[bq] = nil

                        if bs then
                            bs:Disconnect()
                        end
                    end
                end)

                table.insert(bf, bs)
            end
        end

        for bq, br in ipairs(s:GetDescendants())do
            bp(br)
        end

        local bq = s.DescendantAdded:Connect(function(bq)
            if bi(bq) then
                bj(bq)
            end

            bp(bq)

            if bh[bq.ClassName] then
                bl(bq)
            end
        end)

        table.insert(bf, bq)
    end
    local function bp()
        if not D.NicknameReplacerEnabled then
            return
        end

        bg()
        task.spawn(function()
            bn(false)
        end)
        bo()

        local bq = function()
            task.wait(0.5)
            bg()
            task.delay(1, function()
                bn(false)
            end)
        end

        table.insert(bf, c.PlayerAdded:Connect(bq))
        table.insert(bf, c.PlayerRemoving:Connect(bq))

        for br, bs in ipairs(bd)do
            table.insert(bf, bs:GetPropertyChangedSignal('DisplayName'):Connect(bq))
        end
    end
    local function bq()
        bn(true)
        table.clear(be)
        o.disconnectAll(bf)
    end
    local function br(bs)
        local bt = r.PlayerGui:FindFirstChild('MainUI')

        if not bt then
            return
        end

        local bu = bt:FindFirstChild('Spectate')

        if not bu then
            return
        end

        local bv = bu:FindFirstChild('Username')
        local bw = bu:FindFirstChild('ActorName')

        if not (bv and bw) then
            return
        end

        bj(bv)

        bv.Text = bs
    end

    as:AddToggle({
        Name = 'Hide Name',
        Callback = function(bs)
            D.NicknameReplacerEnabled = bs

            if bs then
                bp()
            else
                bq()
            end
        end,
    })
    as:AddInput({
        Name = 'Custom Spectate Username',
        Default = 'Roblox',
        SaveUserText = true,
        Callback = function(bs)
            br(bs)
        end,
    })

    local bs = nil

    local function bt(bu)
        local bv = require(x)

        if not bs then
            bs = bv.FireServerConnection
            bv.FireServerConnection = function(bw, bx, ...)
                if bx == 'FootSP' and bv.__AntiFootstepsActive then
                    return
                end

                return bs(bw, bx, ...)
            end
        end

        bv.__AntiFootstepsActive = bu
    end

    as:AddSection('Movement')
    as:AddToggle({
        Name = 'Anti Footsteps',
        Description = 'Silently walk/run',
        Callback = function(bu)
            bt(bu)
        end,
    })

    local bu

    local function bv(bw)
        if not bu then
            bu = require(game.ReplicatedStorage.Modules.Gameplay.Actors)
        end

        local bx = bu.CurrentActors[r]

        if bx then
            bx.AnimationType = bw and 'Injured' or nil

            if r.Character and r.Character:FindFirstChild('Humanoid') then
                r.Character.Humanoid.Health = r.Character.Humanoid.Health
            end
        end
    end

    as:AddToggle({
        Name = 'Fake Injured',
        Callback = function(bw)
            bv(bw)
        end,
    })

    local bw = nil
    local bx = nil

    local function by()
        if bx then
            pcall(function()
                bx:Stop()
            end)
            pcall(function()
                bx:Destroy()
            end)

            bx = nil
        end
    end
    local function bz()
        if bw then
            task.cancel(bw)

            bw = nil
        end

        by()

        if not D.FakeClone then
            return
        end

        bw = task.spawn(function()
            while task.wait(0.25) do
                if not D.FakeClone then
                    break
                end

                local bA = r.Character
                local bB = bA and bA:FindFirstChildOfClass('Humanoid')
                local bC = bB and bB:FindFirstChildOfClass('Animator')
                local bD = false

                if bx then
                    pcall(function()
                        bD = bx.IsPlaying
                    end)
                end
                if not bD then
                    bx = nil
                end
                if bC then
                    if bB.MoveDirection.Magnitude > 0.1 and not bx then
                        local bF, bG = pcall(function()
                            local bF = Instance.new('Animation')

                            bF.AnimationId = 'rbxassetid://136252471123500'

                            local bG = bC:LoadAnimation(bF)

                            bG.Priority = Enum.AnimationPriority.Action4
                            bG.Looped = true

                            bG:Play(0.1)
                            bG:AdjustSpeed(1)

                            return bG
                        end)

                        if bF and bG then
                            bx = bG
                        end
                    elseif bB.MoveDirection.Magnitude <= 0.1 and bx then
                        by()
                    end
                end
            end

            by()
        end)
    end

    as:AddToggle({
        Name = 'Fake Clone',
        Callback = function(bA)
            D.FakeClone = bA

            bz()
        end,
    })
    as:AddSection('Round Timer')
    as:AddDropdown({
        Name = 'Timer Type',
        Default = 'Select...',
        Options = {
            'Right',
            'Middle',
            'Left',
        },
        Callback = function(bA)
            if not s:FindFirstChild('RoundTimer') then
                return
            end

            s.RoundTimer.Main.Position = UDim2.new(0.5, 0, -0.018, 0)

            if bA == 'Right' then
                s.RoundTimer.Main.Position = UDim2.new(0.9, 0, -0.018, 0)
            elseif bA == 'Left' then
                s.RoundTimer.Main.Position = UDim2.new(0.1, 0, -0.018, 0)
            end
        end,
    })
    as:AddSection('FOV')

    local bA = 1
    local bB = nil
    local bC = function()
        local bC = r.Character

        if bC then
            pcall(function()
                bC.FOVMultipliers.FOVSetting.Value = bA
            end)
        end
    end

    as:AddToggle({
        Name = 'Enable Custom FOV',
        Callback = function(bD)
            if bB then
                bB:Disconnect()

                bB = nil
            end
            if bD then
                bB = f.RenderStepped:Connect(bC)
            else
                pcall(function()
                    r.Character.FOVMultipliers.FOVSetting.Value = 1
                end)
            end
        end,
    })
    as:AddSlider({
        Name = 'FOV Multiplier',
        Min = 0.5,
        Max = 3,
        Default = bA,
        Precision = 0.1,
        Callback = function(bD)
            bA = bD

            if bB then
                bC()
            end
        end,
    })
    as:AddSection('Character & Servers')
    as:AddButton({
        Name = 'Turn on Jump',
        Callback = function()
            r.Character.Humanoid.JumpPower = 50
        end,
    })

    local bD

    local function bF(bG)
        D.AllowReset = bG

        if bD then
            bD:Disconnect()

            bD = nil
        end
        if not bG then
            return
        end

        local bH = game:GetService('StarterGui')

        local function bI()
            pcall(function()
                bH:SetCore('ResetButtonCallback', true)
            end)
        end

        bI()

        bD = f.Heartbeat:Connect(function()
            local bJ = os.clock()

            if bJ < (o.AllowResetNext or 0) then
                return
            end

            o.AllowResetNext = bJ + 1

            bI()
        end)
    end

    as:AddToggle({
        Name = 'Allow reset Character',
        Description = 'Keeps the reset button enabled',
        Default = D.AllowReset,
        Callback = bF,
    })
    as:AddButton({
        Name = 'Rejoin',
        Callback = function()
            game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
        end,
    })
    as:AddButton({
        Name = 'Server Hop',
        Callback = function()
            loadstring(game:HttpGet(
[[https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/ServerHop]]))()
        end,
    })
end

local at = ag:AddTab('Items', 'Items')

do
    at:AddSection('Auto Pickup')

    local au = false
    local av = {}

    local function aw()
        o.disconnectAll(av)
    end

    function o.holdsItem(ax)
        local ay = r.Character
        local az = r:FindFirstChild('Backpack')
        local aA = az and az:FindFirstChild(ax)

        if aA then
            return true
        end
        if ay and ay:FindFirstChild(ax) then
            return true
        end

        return false
    end
    function o.inventoryCount(ax)
        local ay = 0
        local az = r:FindFirstChild('Backpack')

        if az then
            for aA, aB in ipairs(az:GetChildren())do
                if aB.Name == ax then
                    ay += 1
                end
            end
        end

        local aA = r.Character

        if aA then
            for aB, aC in ipairs(aA:GetChildren())do
                if aC.Name == ax then
                    ay += 1
                end
            end
        end

        return ay
    end
    function o.dropItemRemote(ax)
        local ay, az = pcall(function()
            return require(d.Modules.Network.Network)
        end)

        if not ay or not az then
            return false
        end

        local aA = pcall(function()
            az:FireServerConnection('DropItem', 'REMOTE_EVENT', ax)
        end)

        return aA
    end
    function o.dupeConsumable(ax)
        local ay = os.clock()

        if ay - (o.LastDupeAt or 0) < 1.2 then
            return
        end

        o.LastDupeAt = ay
        o.DupeBlocked = o.DupeBlocked or {}

        if (o.DupeBlocked[ax] or 0) > ay then
            return
        end

        task.spawn(function()
            local az = r.Character
            local aA = r:FindFirstChild('Backpack')

            if not az or not aA then
                return
            end

            local aB = {}

            for aC, aD in ipairs(aA:GetChildren())do
                if aD.Name == ax then
                    aB[#aB + 1] = aD
                end
            end

            if #aB == 0 then
                return
            end

            local aC = #aB

            for aD, aE in ipairs(aB)do
                o.dropItemRemote(aE)
            end

            task.wait(0.1)

            local aD = workspace:FindFirstChild('Map')
            local aE = aD and aD:FindFirstChild('Ingame')
            local aF = az:FindFirstChild('HumanoidRootPart')

            if not aE or not aF then
                return
            end

            for aG, aH in ipairs(aE:GetChildren())do
                if aH.Name == ax and aH:IsA('Tool') then
                    local aI = aH:FindFirstChildWhichIsA('ProximityPrompt', true)
                    local aJ = aH:FindFirstChild('ItemRoot') or aH:FindFirstChildWhichIsA('BasePart', true)

                    if aI and aJ and aJ.Parent then
                        local aK = aI.MaxActivationDistance or 12

                        if (aF.Position - aJ.Position).Magnitude <= aK then
                            pcall(fireproximityprompt, aI, 1)
                        end
                    end
                end
            end

            task.wait(0.25)

            if o.inventoryCount(ax) <= aC then
                o.DupeBlocked[ax] = os.clock() + 10
            end
        end)
    end

    local function ax()
        au = true

        aw()

        local ay = setmetatable({}, {
            __mode = 'k',
        })
        local az = setmetatable({}, {
            __mode = 'k',
        })

        local function aA(aB, aC)
            if not aB or not aB.Parent then
                return nil
            end
            if aB:IsA('Tool') and (aB.Name == 'BloxyCola' or aB.Name == 'Medkit' or (aB.Name == 'Fruit' and aB:GetAttribute('Fruit'))) then
                local aD = aB:FindFirstChild('ItemRoot')
                local aE = aD and aD:FindFirstChildOfClass('ProximityPrompt')

                if aD and aE then
                    return aD, aE
                end
            elseif aB:IsA('Model') and aB.Name == 'Gear' then
                local aD = aB:FindFirstAncestor('GearsTest')

                if aD then
                    local aE = aB:FindFirstChild('Root') or aB.PrimaryPart or aB:FindFirstChildWhichIsA('BasePart', true)
                    local aF = aB:FindFirstChildOfClass('ProximityPrompt')

                    if aE and aF then
                        return aE, aF
                    end
                end
            end
        end
        local function aB(aC, aD)
            local aE = aC

            for aF = 1, 5 do
                if not aE or aE == aD then
                    break
                end
                if aE:IsA('Tool') or aE:IsA('Model') then
                    local aG, aH = aA(aE, aD)

                    if aG then
                        return aE, aG, aH
                    end
                end

                aE = aE.Parent
            end
        end
        local function aC(aD)
            table.clear(ay)

            if not aD then
                return
            end

            local function aE(aF)
                local aG, aH, aI = aB(aF, aD)

                if aG and not ay[aG] then
                    ay[aG] = {
                        Root = aH,
                        Prompt = aI,
                    }
                end
            end

            aE(aD)

            for aF, aG in ipairs(aD:GetDescendants())do
                aE(aG)
            end

            av[#av + 1] = aD.DescendantAdded:Connect(aE)
            av[#av + 1] = aD.DescendantRemoving:Connect(function(aF)
                ay[aF] = nil
            end)
        end

        aC(C)

        av[#av + 1] = C.ChildAdded:Connect(function(aD)
            if aD.Name == 'Map' then
                task.defer(function()
                    if au and aD.Parent then
                        aC(aD)
                    end
                end)
            end
        end)

        local aD = 0

        av[#av + 1] = f.Heartbeat:Connect(function(aE)
            aD += aE

            if not au or aD < 0.1 then
                return
            end

            aD = 0

            local aF = r.Character
            local aG = aF and aF:FindFirstChildOfClass('Humanoid')
            local aH = aF and aF:FindFirstChild('HumanoidRootPart')

            if not aH or not aG or aG.Health <= 0 or not aF.Parent or aF.Parent.Name ~= 'Survivors' then
                return
            end

            local aI, aJ = os.clock(), aH.Position
            local aK = D.InfiniteBackpack == true

            for aL, aM in pairs(ay)do
                if not aL.Parent or not aM.Root.Parent or not aM.Prompt.Parent then
                    ay[aL] = nil
                else
                    local aN = aM.Prompt.MaxActivationDistance or 12

                    if (aJ - aM.Root.Position).Magnitude <= aN then
                        local aO = aL.Name
                        local aP = aO == 'BloxyCola' or aO == 'Medkit' or aO == 'Fruit'

                        if aK and aP then
                            if o.holdsItem(aO) then
                                o.dupeConsumable(aO)
                            end
                            if aI - (az[aM.Prompt] or 0) >= 0.3 then
                                az[aM.Prompt] = aI

                                for aQ = 1, 5 do
                                    pcall(fireproximityprompt, aM.Prompt, 1)
                                end
                            end
                        elseif aI - (az[aM.Prompt] or 0) >= 0.75 then
                            az[aM.Prompt] = aI

                            pcall(fireproximityprompt, aM.Prompt, 1)
                        end
                    end
                end
            end
        end)
    end
    local function ay()
        au = false

        aw()
    end

    at:AddToggle({
        Name = 'Auto Pickup',
        Description = 'Picks up items automatically',
        Callback = function(az)
            D.AutoPickup = az

            if az then
                ax()
            else
                ay()
            end
        end,
    })
    at:AddToggle({
        Name = 'Infinite Backpack',
        Description = 'Drops and repicks to stack items',
        Callback = function(az)
            D.InfiniteBackpack = az

            if az and not D.AutoPickup then
                ax()
            elseif not az and not D.AutoPickup then
                ay()
            end
        end,
    })

    local az = {}
    local aA = setmetatable({}, {
        __mode = 'k',
    })

    local function aB(aC)
        local aD = aC and aC.Parent

        for aE = 1, 7 do
            if not aD or aD == C then
                break
            end
            if aD:IsA('Tool') and (aD.Name == 'BloxyCola' or aD.Name == 'Medkit' or aD.Name == 'Fruit' or aD:FindFirstChild('ItemRoot')) then
                return true
            end
            if aD:IsA('Model') and aD.Name == 'Gear' then
                local aF = aD:FindFirstAncestor('GearsTest')

                if aF then
                    return true
                end
            end

            aD = aD.Parent
        end

        return false
    end
    local function aC(aD)
        D.PickupReachExtender = aD

        o.disconnectAll(az)

        if not aD then
            for aE, aF in pairs(aA)do
                if aE and aE.Parent then
                    aE.MaxActivationDistance = aF
                end

                aA[aE] = nil
            end

            return
        end

        local function aE(aF)
            local aG

            if aF:IsA('ProximityPrompt') then
                aG = aF
            elseif aF:IsA('Tool') or aF:IsA('Model') then
                aG = aF:FindFirstChildWhichIsA('ProximityPrompt', true)
            end
            if not aG or aA[aG] or not aB(aG) then
                return
            end

            aA[aG] = aG.MaxActivationDistance
            aG.MaxActivationDistance = aG.MaxActivationDistance * 2
        end

        if C then
            for aF, aG in ipairs(C:GetDescendants())do
                aE(aG)
            end

            az[#az + 1] = C.DescendantAdded:Connect(function(aF)
                task.defer(function()
                    if D.PickupReachExtender and aF.Parent then
                        aE(aF)
                    end
                end)
            end)
        end
    end

    at:AddToggle({
        Name = 'Pickup Reach Extender',
        Description = 'Doubles pickup range',
        Default = D.PickupReachExtender,
        Callback = aC,
    })

    function o.findWorldItem(aD)
        local aE = C and C:FindFirstChild('Map')

        for aF, aG in ipairs({aE, C, b})do
            if aG then
                local aH = aG:FindFirstChild(aD, true)

                if aH and aH:FindFirstChild('ItemRoot') then
                    return aH
                end
            end
        end
    end
    function o.teleportCollectItem(aD)
        local aE = r.Character
        local aF = aE and aE:FindFirstChildOfClass('Humanoid')
        local aG = aE and aE:FindFirstChild('HumanoidRootPart')
        local aH = o.findWorldItem(aD)
        local aI = aH and aH:FindFirstChild('ItemRoot')
        local aJ = aI and aI:FindFirstChildOfClass('ProximityPrompt')

        if not aG or not aF or aF.Health <= 0 or not aJ then
            return
        end

        local aK = aG.CFrame

        aG.CFrame = aI.CFrame + Vector3.new(0, 2, 0)

        task.wait(0.15)
        pcall(fireproximityprompt, aJ, 1)
        task.wait(math.max(0.15, aJ.HoldDuration + 0.05))

        if aG.Parent and aF.Health > 0 then
            aG.CFrame = aK
        end
    end
    function o.processWorldItems(aD)
        local aE = r.Character
        local aF = aE and aE:FindFirstChildOfClass('Humanoid')
        local aG = aE and aE:FindFirstChild('HumanoidRootPart')
        local aH = C and C:FindFirstChild('Map')

        if not aG or not aF or aF.Health <= 0 or not aH then
            return
        end

        local aI = aG.CFrame
        local aJ = {}

        for aK, aL in ipairs(aH:GetDescendants())do
            local aM = aL:IsA('BasePart') and aL.Name == 'ItemRoot' and aL.Parent

            if aM and not aJ[aM] then
                aJ[aM] = true
                aG.CFrame = aL.CFrame + Vector3.new(0, 2, 0)

                task.wait(0.12)

                if aD == 'bring' then
                    aL.CFrame = aI
                elseif aD == 'delete' then
                    aL.CFrame = CFrame.new(0, 0, 0)
                end

                task.wait(0.08)
            end
        end

        if aG.Parent and aF.Health > 0 then
            aG.CFrame = aI
        end
    end

    local aD

    function o.flingItemParts()
        local aE = C and C:FindFirstChild('Map')

        if not aE then
            return
        end

        for aF, aG in ipairs(aE:GetDescendants())do
            local aH = aG.Parent

            if aG:IsA('BasePart') and aG.Name == 'ItemRoot' and aH and (aH.Name == 'BloxyCola' or aH.Name == 'Medkit') then
                aG.AssemblyLinearVelocity = Vector3.new(99999, 99999, 99999)
                aG.AssemblyAngularVelocity = Vector3.new(99999, 99999, 99999)
            end
        end
    end

    local function aE(aF)
        D.FlingItems = aF

        if aD then
            aD:Disconnect()

            aD = nil
        end
        if not aF then
            return
        end

        aD = f.Heartbeat:Connect(function()
            local aG = os.clock()

            if aG < (o.FlingNext or 0) then
                return
            end

            o.FlingNext = aG + 0.1

            o.flingItemParts()
        end)
    end

    at:AddSection('Items management')
    at:AddButton({
        Name = 'Get Bloxy Cola (rage)',
        Callback = function()
            o.teleportCollectItem('BloxyCola')
        end,
    })
    at:AddButton({
        Name = 'Get Medkit (rage)',
        Callback = function()
            o.teleportCollectItem('Medkit')
        end,
    })
    at:AddButton({
        Name = 'Bring Items (rage)',
        Callback = function()
            o.processWorldItems('bring')
        end,
    })
    at:AddButton({
        Name = 'Delete Items (rage)',
        Callback = function()
            o.processWorldItems('delete')
        end,
    })
    at:AddToggle({
        Name = 'Break Match',
        Description = 'Flings Bloxy Cola and Medkit (rage)',
        Default = D.FlingItems,
        Callback = aE,
    })
end

q = q or {}
q.Enabled = q.Enabled == true
q.SelectedTarget = q.SelectedTarget or {}
q.GrabExtraLead = q.GrabExtraLead or 0.03
q.GrabMaxLead = q.GrabMaxLead or 0.4
q.GrabFOV = q.GrabFOV or math.huge
q.GrabWallCheck = false
q.GeneralLeadTime = q.GeneralLeadTime or 0.15

local au = nil
local av = nil
local aw = nil
local ax = nil
local ay = {
    Actor = nil,
    Target = nil,
    NextActorScan = 0,
    NextTargetScan = 0,
}
local az = setmetatable({}, {
    __mode = 'k',
})
local aA = -math.huge

local function aB(aC)
    return nil
end
local function aC(aD)
    local aE = q

    return aE and aE.Enabled and type(aE.SelectedTarget) == 'table' and aE.SelectedTarget[aD] == true
end
local function aD()
    local aE = r.Character

    return aE and (aE:GetAttribute('CharacterName') or aE.Name)
end
local function aE(aF)
    if typeof(aF) ~= 'Instance' then
        return nil
    end
    if aF:IsA('BasePart') then
        return aF
    end
    if aF:IsA('Model') then
        return aF:FindFirstChild('HumanoidRootPart') or aF.PrimaryPart
    end

    return nil
end

local aF = setmetatable({}, {
    __mode = 'k',
})

local function aG(aH)
    local aI = os.clock()
    local aJ = aH.AssemblyLinearVelocity

    if aJ.Magnitude > 120 then
        aJ = Vector3.zero
    end

    local aK = aF[aH]

    if not aK then
        aK = {
            t = aI,
            v = aJ,
        }
        aF[aH] = aK

        return aJ
    end

    local aL = math.max(aI - aK.t, 1e-3)
    local aM = 1 - math.exp(-aL * 12)

    aK.v = aK.v:Lerp(aJ, math.clamp(aM, 0, 1))
    aK.t = aI

    return aK.v
end

function predictTargetPosition(aH)
    local aI = aE(aH)

    if not aI then
        return nil
    end

    local aJ = q
    local aK = aJ.GeneralLeadTime or 0.15

    pcall(function()
        aK = aK + r:GetNetworkPing() * 0.5
    end)

    return aI.Position + aG(aI) * aK
end

local function aH()
    local aI = os.clock()

    if aI < ay.NextActorScan then
        return ay.Actor
    end

    ay.NextActorScan = aI + 0.2
    ay.Actor = nil

    local aJ = ax and ax.CurrentActors

    if type(aJ) ~= 'table' then
        return nil
    end

    local function aK(aL)
        return type(aL) == 'table' and not aL.Destroyed and aL.Player == r and typeof(aL.Rig) == 'Instance' and aL.Rig.Parent and type(aL.State) == 'table' and type(aL.Config) == 'table' and type(aL.Config.Grab) == 'table'
    end

    if aK(aJ[r]) then
        ay.Actor = aJ[r]
    end
    if not ay.Actor then
        for aL, aM in pairs(aJ)do
            if aK(aM) then
                ay.Actor = aM

                break
            end
        end
    end

    return ay.Actor
end
local function aI(aJ, aK, aL)
    if not B or not B.Parent then
        return nil
    end

    local aM, aN = nil, math.huge
    local aO = q
    local aP = aO.GrabWallCheck == true and o.killerRayParams(aJ.Rig)

    for aQ, aR in ipairs(B:GetChildren())do
        local aS = o.liveTargetRoot(aR, B, aK, aL, true, false)

        if aS then
            local aT = aS.Position - aK
            local aU = aT.Magnitude

            if aU < aN and (not aP or aU < 0.001 or not b:Raycast(aK, aT, aP)) then
                aM, aN = aR, aU
            end
        end
    end

    return aM
end
local function aJ(aK, aL)
    local aM = os.clock()
    local aN = aL.AssemblyLinearVelocity

    if aN.Magnitude > 120 then
        aN = Vector3.zero
    end

    local aO = az[aK]

    if not aO or aO.Root ~= aL or aM - aO.Time > 0.5 then
        aO = {
            Root = aL,
            Time = aM,
            Velocity = aN,
        }
        az[aK] = aO
    else
        local aP = math.max(0, aM - aO.Time)

        aO.Velocity = aO.Velocity:Lerp(aN, 1 - math.exp(-14 * aP))
        aO.Time = aM
    end

    return aO.Velocity
end
local function aK()
    if not aC('Tentacles (Grab)') then
        return aB('Grab option disabled')
    end

    local aL = aH()
    local aM = aL and aL.Rig or r.Character

    if not aM or not aM.Parent then
        return aB('Local rig unavailable')
    end

    local aN = aL and aL.State

    if aN and aN.GrabbedRoot then
        return aB('Holding victim: throw unchanged')
    end
    if aN and aN.ControllingGolem then
        return aB('Controlling Golem')
    end

    local aO = aM.PrimaryPart or aE(aM)
    local aP = aM:FindFirstChildOfClass('Humanoid')

    if not aO or not aP or aP.Health <= 0 then
        return aB('Local character not alive')
    end

    local aQ = aL and aL.Config and aL.Config.Grab or {}
    local aR = aQ.HookRange or 60
    local aS = aQ.HookSpeed or 270

    if aS <= 0 then
        return aB('Invalid HookSpeed')
    end

    local aT = os.clock()

    if aT >= ay.NextTargetScan then
        ay.NextTargetScan = aT + 0.1
        ay.Target = aI(aL or {Rig = aM}, aO.Position, aR)
    end

    local aU = o.liveTargetRoot(ay.Target, B, aO.Position, aR, true, false)

    if not aU then
        return aB('No living target within HookRange')
    end

    local aV = q
    local aW = aJ(ay.Target, aU)
    local aX = math.max(0, aV.GrabExtraLead or 0.03)
    local aY = aU.Position + aW * aX - aO.Position
    local aZ = math.clamp(o.interceptTime(aY, aW, aS) + aX, 0, math.max(0, aV.GrabMaxLead or 0.4))
    local a_ = aU.Position + aW * aZ
    local a0 = a_ - aO.Position

    if a0.Magnitude > aR then
        a_ = aO.Position + a0.Unit * aR
    end
    if aV.GrabWallCheck == true and a0.Magnitude > 0.001 and b:Raycast(aO.Position, a_ - aO.Position, grabRayParams(aL or {Rig = aM})) then
        return aB('Optional wall check blocked target')
    end
    if aN then
        aN.CameraLookPosition = a_
    end

    return a_
end
local function aL()
    if av then
        return true
    end
    if type(hookfunction) ~= 'function' then
        return false
    end

    local aM, aN = pcall(function()
        return require(d.Systems.Player.Miscellaneous.GetPlayerMousePosition).GetMousePos
    end)

    if not aM or type(aN) ~= 'function' then
        return false
    end

    au = aN

    local function aO(...)
        local aP = aD()
        local aQ = p

        if aQ and aQ.Enabled and aP == '007n7' then
            local aR = getTarget()

            if aR then
                local aS = calculateBehaviorPosition(aR)

                if aS then
                    return aS
                end
            end
        end
        if aP == 'JaneDoe' and (D.JaneCrystalAim or D.JaneAxeAim) then
            local aR, aS = ad({
                Folder = A,
                MaxDist = 150,
            })
            local aT = aE(aS)

            if aT then
                return aT.Position
            end
        end
        if (aP == 'JaneDoe' and aC('Crystal Pitch')) or (aP == 'Dusekkar' and aC('Plasma Beam')) then
            local aR, aS = ad({Folder = A})
            local aT = predictTargetPosition(aS)

            if aT then
                return aT
            end

            local aU = aE(aS)

            if aU then
                return aU.Position
            end
        end

        local aR = aP == 'Noli' and aC('Void Star')
        local aS = aP == 'c00lkidd' and aC('Corrupt Nature')
        local aT = aP == 'Sixer' and aC('Infernal Cry')
        local aU = aP == 'Nosferatu' and aC("Hunter's Feast")

        if aR or aS or aT or aU then
            local aV = r:GetMouse()
            local aW = ac({
                OriginPos = Vector2.new(aV.X, aV.Y),
                SearchType = 'Screen_2D',
                TargetFolder = B,
                FOVRadius = math.huge,
                IgnoreList = r.Character and {
                    r.Character,
                } or {},
            })

            if aW then
                if aR then
                    local aX = aW:FindFirstChild('Left Leg') or aW:FindFirstChild('LeftFoot')

                    if aX and aX:IsA('BasePart') then
                        return aX.Position
                    end
                end

                local aX = predictTargetPosition(aW)

                if aX then
                    return aX
                end
            end
        end

        return av(...)
    end

    av = hookfunction(au, aO)

    return true
end
local function aM()
    if aw then
        return true
    end
    if type(hookfunction) ~= 'function' then
        return false
    end

    local aN = getNetworkLibrary()

    if type(aN) ~= 'table' or type(aN.FireServerConnection) ~= 'function' then
        return false
    end

    local aO, aP = pcall(function()
        return require(d.Modules.Gameplay.Actors)
    end)

    ax = aO and type(aP) == 'table' and aP or nil

    local aQ = aN.FireServerConnection

    aw = hookfunction(aQ, function(aR, aS, aT, ...)
        if aC('Tentacles (Grab)') then
        end
        if aS == r.Name .. 'AzureUpdateCameraLookVector' and aT == 'UREMOTE_EVENT' and aC('Tentacles (Grab)') then
            local aU = table.pack(...)

            if typeof(aU[1]) == 'Vector3' then
                local aV, aW = pcall(aK)

                if aV and aW then
                    aU[1] = aW

                    if type(aw) == 'function' then
                        return aw(aR, aS, aT, table.unpack(aU, 1, aU.n))
                    end
                elseif not aV and os.clock() - aA > 5 then
                    aA = os.clock()
                end
            else
            end
        end
        if type(aw) == 'function' then
            return aw(aR, aS, aT, ...)
        end
    end)

    return true
end

an = function()
    local aN = p
    local aO = q

    if D.JaneCrystalAim or D.JaneAxeAim or (aN and aN.Enabled) or (aO and aO.Enabled) then
        aL()
    end
    if aO and aO.Enabled then
        aM()
    end
end

local aN = F:AddCategory('Misc')
local aO = aN:AddTab('Fun', 'Fun')

do
    aO:AddButton{
        Name = 'Stupid ai',
        Description = 'Loads the current autopilot macro',
        Callback = function()
            loadstring(game:HttpGet('https://pastebin.com/raw/7VapddzZ'))()
        end,
    }

    o.HitboxPusher = o.HitboxPusher or {
        Enabled = false,
        MaxOffset = 4,
        PingDivisor = 1400,
        HookInstalled = false,
    }

    local function aP()
        local aQ = o.HitboxPusher

        if aQ.HookInstalled then
            return
        end

        local aR, aS = pcall(function()
            return require(d.Systems.Player.Game.CharacterReplication)
        end)

        if not aR or type(aS) ~= 'table' or type(aS.Serialize) ~= 'function' then
            return
        end

        aQ.HookInstalled = true
        aQ.OriginalSerialize = hookfunction(aS.Serialize, function(aT, aU)
            if aQ.Enabled and typeof(aT) == 'CFrame' and typeof(aU) == 'Vector3' then
                local aV = r.Character
                local aW = aV and aV.PrimaryPart
                local aX = aV and aV:FindFirstChildOfClass('Humanoid')

                if aW and aX and aX.MoveDirection.Magnitude > 0.1 and (aT.Position - aW.Position).Magnitude < 15 then
                    local aY = math.max(aW.AssemblyLinearVelocity.Magnitude, aX.WalkSpeed)
                    local aZ = math.min(aY * (r:GetNetworkPing() * 1000) / aQ.PingDivisor, aQ.MaxOffset)
                    local a_ = Vector3.new(aX.MoveDirection.X, 0, aX.MoveDirection.Z)

                    if a_.Magnitude > 0 then
                        aT += a_.Unit * aZ
                    end
                end
            end

            return aQ.OriginalSerialize(aT, aU)
        end)
    end

    aO:AddToggle({
        Name = 'Hitbox Pusher',
        Description = 'Forward hitbox offset by ping',
        Default = false,
        Callback = function(aQ)
            aP()

            o.HitboxPusher.Enabled = aQ
        end,
    })
    aO:AddSection('Staff Detector')

    local aQ = nil

    local function aR(aS)
        local aT = aS:GetRoleInGroup(33548380)

        if D.Staff and D.Staff[aT] then
            r:Kick('Staff Detected: ' .. aS.Name .. ' | Role: ' .. aT)
        end
    end
    local function aS()
        if aQ then
            aQ:Disconnect()

            aQ = nil
        end
        if not D.StaffState then
            return
        end

        for aT, aU in ipairs(c:GetPlayers())do
            if aU ~= r then
                task.spawn(aR, aU)
            end
        end

        aQ = c.PlayerAdded:Connect(function(aT)
            task.wait(0.5)
            aR(aT)
        end)
    end

    aO:AddDropdown({
        Name = 'Staff',
        Description = 'Choose roles to detect',
        Multi = true,
        Options = {
            'Forsaken Developer',
            'Forsaken Head Moderator',
            'Forsaken Moderator',
            'Forsaken Contributor',
            'Forsaken Tester',
            'Member',
        },
        Callback = function(aT)
            D.Staff = aT
        end,
    })
    aO:AddToggle({
        Name = 'Leave if staff detected',
        Callback = function(aT)
            D.StaffState = aT

            aS()
        end,
    })

    local aT = false
    local aU = nil

    local function aV(aW, aX, aY)
        local aZ = D.HitboxTargetMode
        local a_ = D.HitboxExpanderDistance
        local a0 = nil
        local a1 = (aZ == 'Lowest HP') and math.huge or a_

        for a2, a3 in ipairs(aW)do
            if a3 ~= aX and a3:FindFirstChild('HumanoidRootPart') and a3:FindFirstChild('Humanoid') then
                local a4 = a3.Humanoid

                if a4.Health > 0 then
                    local a5 = (a3.HumanoidRootPart.Position - aY.Position).Magnitude

                    if a5 < a_ then
                        if aZ == 'Distance' then
                            if a5 < a1 then
                                a1 = a5
                                a0 = a3
                            end
                        elseif aZ == 'Lowest HP' then
                            local a6 = a4.Health

                            if a6 < a1 then
                                a1 = a6
                                a0 = a3
                            elseif a6 == a1 and a0 then
                                local a7 = (a0.HumanoidRootPart.Position - aY.Position).Magnitude

                                if a5 < a7 then
                                    a0 = a3
                                end
                            end
                        end
                    end
                end
            end
        end

        return a0
    end
    local function aW(aX, aY)
        local aZ = {}
        local a_ = workspace:FindFirstChild('Players')

        if a_ then
            for a0, a1 in ipairs(a_:GetDescendants())do
                table.insert(aZ, a1)
            end
        end

        local a0 = workspace:FindFirstChild('Map', true)
        local a1 = a0 and a0:FindFirstChild('NPCs', true)

        if a1 then
            for a2, a3 in ipairs(a1:GetChildren())do
                table.insert(aZ, a3)
            end
        end

        return aV(aZ, aX, aY)
    end
    local function aX(aY)
        local aZ = workspace:FindFirstChild('Players')
        local a_ = aZ and aZ:FindFirstChild('Killers')

        if not a_ then
            return nil
        end

        return aV(a_:GetChildren(), r.Character, aY)
    end
    local function aY()
        if aT then
            return
        end

        aT = true

        task.spawn(function()
            while D.HitboxExpander do
                task.wait()

                local aZ = r.Character
                local a_ = (typeof(M) == 'function' and M()) or (aZ and aZ:FindFirstChild('Humanoid'))
                local a0 = (typeof(L) == 'function' and L()) or (aZ and aZ:FindFirstChild('HumanoidRootPart'))

                if not a_ or not a0 then
                    continue
                end

                local a1
                local a2

                for a3, a4 in ipairs(a_:GetPlayingAnimationTracks())do
                    local a5 = a4.Animation and a4.Animation.AnimationId:match('%d+')

                    if a5 and a4.Length > 0 and (a4.TimePosition / a4.Length) < 0.75 then
                        if J.KillerAnimations[a5] then
                            a1 = 'killer'
                            a2 = a4

                            break
                        elseif J.SurvivorAnimations[a5] then
                            a1 = 'survivor'
                            a2 = a4

                            break
                        end
                    end
                end

                if not a1 then
                    aU = nil

                    continue
                end
                if a2 ~= aU then
                    aU = a2

                    task.wait(0.1)

                    if not D.HitboxExpander or not a0 or not a2.IsPlaying then
                        continue
                    end
                end

                local a3 = (a1 == 'killer') and aW(aZ, a0) or aX(a0)

                if not a3 then
                    continue
                end

                local a4 = a3:FindFirstChild('HumanoidRootPart')

                if not a4 then
                    continue
                end

                local a5 = tonumber(m.PerformanceStats.Ping:GetValue()) or 50

                a5 = math.max(a5 / 1000, 0.05)

                local a6 = a4.Position + a4.AssemblyLinearVelocity * (a5 * 1.25)
                local a7 = (a6 - a0.Position) / (a5 * 2)
                local a8 = a0.AssemblyLinearVelocity

                a0.AssemblyLinearVelocity = a7

                f.RenderStepped:Wait()

                if a0 and a0.Parent then
                    a0.AssemblyLinearVelocity = a8
                end
            end

            aT = false
        end)
    end

    aO:AddSection('Hitbox Expander (rage)')
    aO:AddToggle({
        Name = 'Enable Hitbox Expander',
        Callback = function(aZ)
            D.HitboxExpander = aZ

            if aZ then
                aY()
            end
        end,
    })
    aO:AddDropdown({
        Name = 'Target Priority',
        Options = {
            'Distance',
            'Lowest HP',
        },
        Callback = function(aZ)
            D.HitboxTargetMode = aZ
        end,
    })
    aO:AddSlider({
        Name = 'Hitbox Distance (studs)',
        Min = 1,
        Max = 200,
        Callback = function(aZ)
            D.HitboxExpanderDistance = aZ
        end,
    })
    aO:AddSection('invisibility')
    aO:AddToggle({
        Name = 'Enable invisibility',
        Callback = function(aZ)
            D.Invisibility = aZ

            ab()
        end,
    })
    aO:AddKeybind({
        Name = 'Enable invisibility',
        Callback = function()
            D.Invisibility = not D.Invisibility

            ab()
        end,
    })
    aO:AddSection('Noclip')

    local function aZ()
        pcall(function()
            r.Character.Torso.CanCollide = false
            r.Character.HumanoidRootPart.CanCollide = false
            r.Character.Head.CanCollide = false
            r.Character.CollisionHitbox.CanCollide = false

            while wait(1) do
                if not D.Noclip then
                    r.Character.Torso.CanCollide = true
                    r.Character.HumanoidRootPart.CanCollide = true
                    r.Character.Head.CanCollide = true
                    r.Character.CollisionHitbox.CanCollide = true

                    break
                end

                r.Character.Torso.CanCollide = false
                r.Character.HumanoidRootPart.CanCollide = false
                r.Character.Head.CanCollide = false
                r.Character.CollisionHitbox.CanCollide = false
            end
        end)
    end

    local a_ = aO:AddToggle({
        Name = 'Enable Noclip',
        Callback = function(a_)
            D.Noclip = a_

            aZ()
        end,
    })

    aO:AddKeybind({
        Name = 'Enable Noclip',
        Callback = function()
            a_:Toggle()
        end,
    })
    aO:AddSection('TrollBox')

    local a0 = {
        Level = buffer.fromstring(string.pack('<Bd', 2, 2)),
        Duration = buffer.fromstring(string.pack('<Bd', 2, 10)),
        MaxLevel = buffer.fromstring(string.pack('<Bd', 2, 10)),
        SpeedName = buffer.fromstring(string.pack('<Bs4', 3, 'Speed')),
        ColaName = buffer.fromstring(string.pack('<Bs4', 3, 'BloxyCola')),
        Desc = buffer.fromstring(string.pack('<Bs4', 3, 
[[Increases your movement speed.
Every level of this status increases speed by 10%.]])),
        Stackable = buffer.fromstring('\1\0'),
        Applied = buffer.fromstring('\0'),
        TimePast = buffer.fromstring('\2\0\0\0\0\0\0\0\0'),
    }
    local a1 = false

    local function a2()
        if a1 then
            return
        end

        local a3, a4 = pcall(function()
            return require(u.Items.BloxyCola.Behavior)
        end)

        if not a3 then
            local a5 = u.Items:FindFirstChild('BloxyCola')
            local a6 = a5 and a5:FindFirstChild('Behavior')

            if a6 then
                a3, a4 = pcall(require, a6)
            end
        end
        if not (a3 and type(a4) == 'table' and type(a4.Activated) == 'function') then
            return
        end

        local a5 = a4.Activated

        a4.Activated = function(a6, ...)
            if f:IsServer() or not D.InfiniteCola then
                return a5(a6, ...)
            end

            a5(a6, ...)

            local a7 = (a6.Config and a6.Config.DrinkTime) or 1.5

            task.spawn(function()
                task.wait(a7 - 0.5)

                if not D.InfiniteCola then
                    return
                end
                if firesignal then
                    firesignal(y.OnClientEvent, 3, {
                        a0.SpeedName,
                        {
                            Removed = a0.Applied,
                            Data = {
                                MaxLevel = a0.MaxLevel,
                                Description = a0.Desc,
                                Duration = a0.Duration,
                                Level = a0.Level,
                                AppliedFrom = a0.ColaName,
                                Stackable = a0.Stackable,
                            },
                            Character = r.Character,
                            Player = r,
                            TimePast = a0.TimePast,
                            Applied = a0.Applied,
                            Level = a0.Level,
                            AppliedFrom = a0.ColaName,
                            TimeRequired = a0.Duration,
                        },
                        {
                            MaxLevel = a0.MaxLevel,
                            Description = a0.Desc,
                            Duration = a0.Duration,
                            Level = a0.Level,
                            AppliedFrom = a0.ColaName,
                            Stackable = a0.Stackable,
                        },
                    })
                end

                local a8 = r.Character
                local a9 = a8 and a8:FindFirstChildOfClass('Humanoid')

                if a9 then
                    a9:UnequipTools()
                end
            end)
        end
        a1 = true
    end

    aO:AddToggle{
        Name = 'Inf Bloxy Cola',
        Callback = function(a3)
            D.InfiniteCola = a3

            if a3 then
                a2()
            end
        end,
    }

    local a3, a4

    do
        local function a5()
            local a6 = o.Modules or d:FindFirstChild('Modules')
            local a7 = a6 and a6:FindFirstChild('Rendering')
            local a8 = a6 and a6:FindFirstChild('Utilities')

            return a7 and o.tryRequire(a7:FindFirstChild('Ragdolls')), a8 and o.tryRequire(a8:FindFirstChild('Icon'))
        end

        a3, a4 = a5()

        if not (a3 and a4) then
            task.spawn(function()
                for a6 = 1, 20 do
                    task.wait(0.5)

                    a3, a4 = a5()

                    if a3 and a4 then
                        return
                    end
                end
            end)
        end
    end

    local a5 = nil

    local function a6()
        local a7 = r.Character and r.Character:FindFirstChild('Humanoid')

        if not a7 then
            return
        end

        a7.PlatformStand = true

        a3.EnableRagdoll(r.Character)
    end
    local function a7()
        local a8 = r.Character and r.Character:FindFirstChild('Humanoid')

        if not a8 then
            return
        end

        a8.PlatformStand = false

        a3.DisableRagdoll(r.Character)
    end

    aO:AddToggle({
        Name = 'Ragdoll (Not 100% FE)',
        Callback = function(a8)
            if a8 then
                a5 = a4.new():setImage(88371433550733):setLeft():setOrder(-10):setImageScale(0.75):bindEvent('selected', a6):bindEvent('deselected', a7):setEnabled(true)
            else
                if a5 then
                    a7()
                    a5:destroy()

                    a5 = nil
                end
            end
        end,
    })

    local a8 = {
        Enabled = false,
        Height = 15,
        Distance = 30,
        Duration = 0.6,
    }
    local a9 = nil

    local function ba()
        if not a8.Enabled then
            return
        end
        if not r.Character then
            return
        end

        local bb = r.Character
        local bc = bb:FindFirstChildOfClass('Humanoid')
        local bd = bb:FindFirstChild('HumanoidRootPart')

        if not bc or not bd or bc.Health <= 0 then
            return
        end
        if bb:FindFirstChild('IsFlipping') then
            return
        end

        local be = Instance.new('BoolValue')

        be.Name = 'IsFlipping'
        be.Parent = bb

        local bf = bc.MoveDirection

        if bf.Magnitude < 0.1 then
            bf = bd.CFrame.LookVector
        end

        bc.PlatformStand = true

        local bg = Instance.new('Attachment')

        bg.Name = 'FlipAttachment'
        bg.Parent = bd

        local bh = Instance.new('LinearVelocity')

        bh.MaxForce = math.huge
        bh.VectorVelocity = bf * a8.Distance + Vector3.new(0, a8.Height, 0)
        bh.Attachment0 = bg
        bh.Parent = bd

        local bi = Instance.new('AngularVelocity')

        bi.MaxTorque = math.huge

        local bj = (2 * math.pi) / a8.Duration

        bi.AngularVelocity = bd.CFrame.RightVector * bj
        bi.Attachment0 = bg
        bi.Parent = bd

        local bk = os.clock()
        local bl

        bl = f.Heartbeat:Connect(function()
            local bm = os.clock() - bk

            if bi and bd then
                bi.AngularVelocity = bd.CFrame.RightVector * bj
            end
            if bm >= a8.Duration then
                bl:Disconnect()

                if bg then
                    bg:Destroy()
                end
                if bh then
                    bh:Destroy()
                end
                if bi then
                    bi:Destroy()
                end
                if be then
                    be:Destroy()
                end
                if bc then
                    bc.PlatformStand = false
                end
                if a9 then
                    a9:deselect()
                end
            end
        end)
    end
    local function bb()
        if a9 or not a4 then
            return
        end

        a9 = a4.new():setImage(131523679474566):setLeft():setOrder(-9):setImageScale(0.75):bindEvent('selected', function(
        )
            ba()
        end):setEnabled(true)
    end
    local function bc()
        if a9 then
            a9:destroy()

            a9 = nil
        end
    end

    aO:AddToggle({
        Name = 'Enable Frontflip',
        Callback = function(bd)
            a8.Enabled = bd

            if bd then
                bb()
            else
                bc()
            end
        end,
    })

    local bd = {
        interval = 0.4,
        lastSendTime = 0,
        originalFireServer = nil,
    }
    local be = false

    local function bf(bg)
        local bh = (bg == nil) and not be or bg

        if bh == be then
            return be
        end

        local bi, bj = pcall(function()
            return require(x)
        end)

        if not bi then
            return be
        end
        if bh then
            if not bd.originalFireServer then
                bd.originalFireServer = bj.FireServerConnection
            end

            bj.FireServerConnection = function(bk, bl, bm, ...)
                if bm ~= 'UREMOTE_EVENT' then
                    return bd.originalFireServer(bk, bl, bm, ...)
                end

                local bn = tick()

                if bn - bd.lastSendTime >= bd.interval then
                    bd.lastSendTime = bn

                    return bd.originalFireServer(bk, bl, bm, ...)
                else
                    return nil
                end
            end
            be = true
        else
            if bd.originalFireServer then
                bj.FireServerConnection = bd.originalFireServer
            end

            be = false
        end
    end

    aO:AddToggle({
        Name = 'Fake Lags (rage)',
        Callback = function(bg)
            bf(bg)
        end,
    })
end

local aP = aN:AddTab('Edit', 'Edit')

do
    local aQ = 'zxcursedsocute/Editor'
    local aR = {
        Sixer = {
            'PursuitMaxSpeed',
            'PursuitLength',
            'PursuitBaseSpeed',
        },
        Nosferatu = {
            'AscentFlight.Duration',
        },
        Noli = {
            'VoidRushChargeLength',
            'VoidRushTurnSpeed',
            'VoidRushInitialTurnMult',
            'VoidRushChargingSpeed',
            'VoidRushDashSpeed',
            'VoidRushInitialTurnDuration',
        },
        JaneDoe = {
            'Crystal.MaxChargeTime',
            'Crystal.ChargeSpeedMult',
            'Crystal.MinChargeTime',
            'Crystal.MaximumHoldTime',
            'Axe.DashSpeed',
        },
        TwoTime = {
            'CrouchRunSpeed',
            'CrouchSpeed',
            'DaggerUncrouchedLungeForce',
            'DaggerLungeForce',
        },
        Guest1337 = {
            'ChargingSpeed',
            'ChargingTurnSpeed',
        },
        Veeronica = {
            'Sk8BumpPower',
            'Sk8TurnControl',
            'Sk8TrickStamina',
            'Sk8TrickCooldown',
            'Sk8TrickTurnControl',
            'Sk8TrickPower',
            'Sk8Speed',
            'Sk8TrickGravity',
            'Sk8TrickJump',
        },
    }

    local function aS()
        local aT = {}

        for aU in pairs(aR)do
            local aV = false

            for aW, aX in ipairs({
                'Survivors',
                'Killers',
            })do
                local aY = u:FindFirstChild(aX)
                local aZ = aY and aY:FindFirstChild(aU)

                if aZ and aZ:FindFirstChild('Config') then
                    aV = true

                    break
                end
            end

            if aV then
                aT[#aT + 1] = aU
            end
        end

        table.sort(aT)

        return aT
    end
    local function aT(aU)
        for aV, aW in ipairs({
            'Survivors',
            'Killers',
        })do
            local aX = u:FindFirstChild(aW)
            local aY = aX and aX:FindFirstChild(aU)
            local aZ = aY and aY:FindFirstChild('Config')

            if aZ then
                return o.tryRequire(aZ)
            end
        end

        return nil
    end
    local function aU(aV, aW)
        local aX = aV

        for aY in string.gmatch(aW, '[^%.]+')do
            if type(aX) ~= 'table' then
                return nil
            end

            aX = rawget(aX, aY)

            if aX == nil then
                return nil
            end
        end

        return aX
    end
    local function aV(aW, aX)
        local aY = aR[aW]

        if not aY then
            return nil
        end

        local aZ = {}

        for a_, a0 in ipairs(aY)do
            if aU(aX, a0) ~= nil then
                aZ[#aZ + 1] = a0
            end
        end

        return aZ
    end
    local function aW(aX, aY, aZ)
        local a_ = {}

        for a0 in string.gmatch(aY, '[^%.]+')do
            a_[#a_ + 1] = a0
        end

        if #a_ == 0 then
            return false
        end

        local a0 = aX

        for a1 = 1, #a_ - 1 do
            local a2 = rawget(a0, a_[a1])

            if type(a2) ~= 'table' then
                a2 = {}

                rawset(a0, a_[a1], a2)
            end

            a0 = a2
        end

        rawset(a0, a_[#a_], aZ)

        return true
    end
    local function aX(aY)
        if aY == 'true' then
            return true
        end
        if aY == 'false' then
            return false
        end

        local aZ = tonumber(aY)

        if aZ then
            return aZ
        end

        return aY
    end

    local aY = {
        Char = nil,
        Key = nil,
        Config = nil,
        Value = '',
        Edited = {},
    }
    local aZ = 'default'
    local a_, a0, a1, a2

    local function a3(a4)
        if a_ then
            a_.SetText(tostring(a4))
        end
    end
    local function a4(a5)
        if type(a5) == 'table' then
            return a5[1]
        end

        return a5
    end

    aP:AddSection('Editor')

    a_ = aP:AddInput({
        Name = 'Status',
        Description = 'Last action',
        Default = '',
    })

    aP:AddDropdown({
        Name = 'Select character',
        Description = 'Whom to edit',
        Options = aS(),
        Callback = function(a5)
            local a6 = a4(a5)

            if type(a6) ~= 'string' then
                return
            end

            aY.Char = a6
            aY.Config = aT(a6)
            aY.Edited = {}

            if type(aY.Config) ~= 'table' then
                a0:UpdateOptions({})
                a3('Config not available: ' .. a6)

                return
            end

            local a7 = aV(a6, aY.Config) or {}

            a0:UpdateOptions(a7)
            a3(a6 .. ': ' .. #a7 .. ' keys')
        end,
    })

    a0 = aP:AddDropdown({
        Name = 'Select key',
        Description = 'Dot path',
        Options = {},
        Callback = function(a5)
            local a6 = a4(a5)

            if type(a6) ~= 'string' then
                return
            end

            aY.Key = a6

            local a7 = aU(aY.Config, a6)

            if a7 ~= nil then
                aY.Value = tostring(a7)

                if a1 then
                    a1.SetText(tostring(a7))
                end
            end

            a3(a6 .. ' = ' .. tostring(a7))
        end,
    })
    a1 = aP:AddInput({
        Name = 'Value',
        Description = 'New value',
        Default = '',
        SaveUserText = true,
        Callback = function(a5)
            aY.Value = a5
        end,
    })

    aP:AddButton({
        Name = 'Update key to value',
        Callback = function()
            if type(aY.Config) ~= 'table' then
                a3('Select a character first')

                return
            end
            if not aY.Key then
                a3('Select a key first')

                return
            end

            local a5 = aX(tostring(aY.Value))

            if not aW(aY.Config, aY.Key, a5) then
                a3('Failed to write: ' .. aY.Key)

                return
            end

            aY.Edited[aY.Key] = a5

            a3(aY.Key .. ' = ' .. tostring(a5))
        end,
    })
    aP:AddSection('Saves')

    local function a5()
        local a6 = {}

        pcall(function()
            if not isfolder(aQ) then
                makefolder(aQ)
            end

            for a7, a8 in ipairs(listfiles(aQ))do
                local a9 = string.gsub(a8, '^.*[/\\]', '')

                a9 = string.gsub(a9, '%.json$', '')
                a6[#a6 + 1] = a9
            end
        end)
        table.sort(a6)

        if a2 then
            a2:UpdateOptions(a6)
        end

        return a6
    end

    a2 = aP:AddDropdown({
        Name = 'Saved configs',
        Description = 'Saved sets',
        Options = a5(),
        Callback = function(a6)
            local a7 = a4(a6)

            if type(a7) == 'string' then
                aZ = a7
            end
        end,
    })

    aP:AddInput({
        Name = 'Save name',
        Description = 'File name',
        Default = 'default',
        SaveUserText = true,
        Callback = function(a6)
            if type(a6) == 'string' and a6 ~= '' then
                aZ = a6
            end
        end,
    })
    aP:AddButton({
        Name = 'Save edits',
        Callback = function()
            if not aY.Char then
                a3('Select a character first')

                return
            end

            local a6 = {
                Character = aY.Char,
                Values = aY.Edited,
            }
            local a7, a8 = pcall(function()
                return game:GetService('HttpService'):JSONEncode(a6)
            end)

            if not a7 then
                a3('Failed to encode')

                return
            end

            local a9 = pcall(function()
                if not isfolder(aQ) then
                    makefolder(aQ)
                end

                writefile(aQ .. '/' .. aZ .. '.json', a8)
            end)

            a5()
            a3(a9 and ('Saved: ' .. aZ) or 'File system unavailable')
        end,
    })
    aP:AddButton({
        Name = 'Load save',
        Callback = function()
            local a6, a7 = pcall(function()
                return readfile(aQ .. '/' .. aZ .. '.json')
            end)

            if not a6 then
                a3('File not found: ' .. aZ)

                return
            end

            local a8
            local a9 = pcall(function()
                a8 = game:GetService('HttpService'):JSONDecode(a7)
            end)

            if not a9 or type(a8) ~= 'table' or type(a8.Values) ~= 'table' then
                a3('File is corrupted')

                return
            end

            local ba = a8.Character or aY.Char
            local bb = ba and aT(ba)

            if type(bb) ~= 'table' then
                a3('Config not available: ' .. tostring(ba))

                return
            end

            aY.Char = ba
            aY.Config = bb
            aY.Edited = {}

            local bc = 0

            for bd, be in pairs(a8.Values)do
                if aW(bb, bd, be) then
                    aY.Edited[bd] = be

                    bc += 1
                end
            end

            a0:UpdateOptions(aV(ba, bb) or {})
            a3('Loaded values: ' .. bc)
        end,
    })
    aP:AddButton({
        Name = 'Delete save',
        Callback = function()
            local a6 = false

            pcall(function()
                local a7 = aQ .. '/' .. aZ .. '.json'

                if isfile(a7) then
                    delfile(a7)

                    a6 = true
                end
            end)
            a5()
            a3(a6 and ('Deleted: ' .. aZ) or 'File not found')
        end,
    })

    local a6 = aN:AddTab('Animations', 'Animation')

    do
        a6:AddSection('Animations')

        local a7 = {
            EmoteMusicId = nil,
            EmoteMusicLooped = false,
            EmoteTrack = nil,
            EmoteMusicObj = nil,
            LoadedAnims = {},
            ActiveTrack = nil,
            Animator = nil,
            AnimUpdateConn = nil,
            LastKey = nil,
            PlayingSounds = {},
            AttackTrack = nil,
            MobileAttackCreated = false,
            MobileAttackGui = nil,
            MobileAttackBtn = nil,
            MobileAttackClose = nil,
        }
        local a8 = u.Killers
        local a9 = u.Skins.Killers

        local function ba()
            local bb = {}
            local bc = {}
            local bd, be = pcall(function()
                for bd, be in pairs(u.Emotes:GetChildren())do
                    bb[bd] = be
                end
                for bd, be in pairs(bb)do
                    local bf = require(be)

                    bc[bd] = bf['DisplayName'] or 'Unknown'
                end
            end)

            if not bd then
                return {}, {}
            end

            return bb, bc
        end

        local bb, bc = ba()

        a6:AddDropdown({
            Name = 'Animations',
            Description = 'Choose the animation',
            Options = bc,
            Default = 'Select...',
            Callback = function(bd)
                for be, bf in pairs(bb)do
                    local bg = require(bf)

                    if bg['DisplayName'] == bd then
                        D.Animid = type(bg['AssetID']) == 'table' and bg['AssetID'][1] or bg['AssetID']
                        a7.EmoteModule = bg
                        a7.EmoteMusicId = type(bg['SFX']) == 'table' and bg['SFX'][1] or bg['SFX']
                        a7.EmoteMusicLooped = false

                        pcall(function()
                            a7.EmoteMusicLooped = bg['SFXProperties']['Looped']
                        end)

                        break
                    end
                end
            end,
        })

        o.EmotePropKeep = {
            Humanoid = true,
            Animator = true,
            Motor6D = true,
            Weld = true,
            WeldConstraint = true,
            Bone = true,
            Script = true,
            LocalScript = true,
            ModuleScript = true,
            Tool = true,
            Accessory = true,
            ForceField = true,
            BodyColors = true,
            Shirt = true,
            Pants = true,
            CharacterMesh = true,
            HumanoidDescription = true,
            Attachment = true,
            SpecialMesh = true,
            Decal = true,
            SurfaceAppearance = true,
            MeshPart = true,
        }
        o.EmoteSkinPartNames = {
            Head = true,
            Torso = true,
            UpperTorso = true,
            LowerTorso = true,
            LeftArm = true,
            RightArm = true,
            LeftLeg = true,
            RightLeg = true,
            LeftUpperArm = true,
            LeftLowerArm = true,
            LeftHand = true,
            RightUpperArm = true,
            RightLowerArm = true,
            RightHand = true,
            LeftUpperLeg = true,
            LeftLowerLeg = true,
            LeftFoot = true,
            RightUpperLeg = true,
            RightLowerLeg = true,
            RightFoot = true,
            HumanoidRootPart = true,
            Handle = true,
        }

        function o.canRemoveEmoteProp(bd)
            if o.EmotePropKeep[bd.ClassName] then
                return false
            end
            if bd:IsA('BasePart') or bd:IsA('Player') then
                return false
            end
            if bd:FindFirstAncestorWhichIsA('BasePart') then
                return false
            end
            if bd:FindFirstAncestorOfClass('Accessory') then
                return false
            end

            local be = r.Character

            if be and (bd == be or bd:IsAncestorOf(be)) then
                return false
            end

            for bf, bg in ipairs(bd:GetDescendants())do
                if bg:IsA('Humanoid') or bg:IsA('Player') then
                    return false
                end
            end

            if bd.Name == 'PlayerEmoteVFX' or bd:FindFirstChild('AuraAttachedToHRP') then
                return true
            end

            local bf = 0

            for bg, bh in ipairs(bd:GetDescendants())do
                if bh:IsA('Humanoid') or bh:IsA('Player') then
                    return false
                end
                if bh:IsA('BasePart') then
                    bf += 1

                    if o.EmoteSkinPartNames[bh.Name] then
                        return false
                    end
                    if bh.Name == 'Handle' then
                        return false
                    end
                end
                if be and bh == be then
                    return false
                end
            end

            if bf >= 6 then
                return false
            end

            return true
        end

        local function bd()
            if not a7.EmotePropsActive then
                return
            end

            a7.EmotePropsActive = false

            local be = a7.EmoteModule

            if be then
                if type(be.DestroyedServer) == 'function' then
                    task.spawn(function()
                        pcall(be.DestroyedServer, r)
                    end)
                elseif type(be.Destroyed) == 'function' then
                    task.spawn(function()
                        pcall(be.Destroyed, r)
                    end)
                end
            end

            local bf = a7.EmoteBaseline
            local bg = a7.EmoteBaselineCharacter

            a7.EmoteBaseline = nil
            a7.EmoteBaselineCharacter = nil

            if not bf then
                return
            end

            task.delay(0.3, function()
                local bh = r.Character

                if not bh or bg ~= bh then
                    return
                end

                for bi, bj in ipairs(bh:GetDescendants())do
                    if not bf[bj] and bj.Parent and o.canRemoveEmoteProp(bj) then
                        pcall(function()
                            bj:Destroy()
                        end)
                    end
                end
            end)
        end
        local function be()
            local bf = a7.EmoteModule

            if not bf then
                return
            end

            a7.EmotePropsActive = true

            local bg = r.Character

            if bg then
                local bh = setmetatable({}, {
                    __mode = 'k',
                })

                for bi, bj in ipairs(bg:GetDescendants())do
                    bh[bj] = true
                end

                a7.EmoteBaseline = bh
                a7.EmoteBaselineCharacter = bg
            end
            if type(bf.CreatedServer) == 'function' then
                task.spawn(function()
                    pcall(bf.CreatedServer, r)
                end)
            elseif type(bf.Created) == 'function' then
                local bh = task.spawn(function()
                    pcall(bf.Created, r)
                end)

                task.delay(2, function()
                    if type(bh) == 'thread' and coroutine.status(bh) == 'suspended' then
                        pcall(task.cancel, bh)
                    end
                end)
            end
        end
        local function bf()
            bd()
        end
        local function bg()
            a7.EmoteMusicObj = Instance.new('Sound')

            if a7.EmoteMusicId then
                a7.EmoteMusicObj.SoundId = a7.EmoteMusicId
                a7.EmoteMusicObj.Parent = workspace:FindFirstChild('Sounds') or workspace
                a7.EmoteMusicObj.Looped = a7.EmoteMusicLooped
            end

            local bh = r.Character or r.CharacterAdded:Wait()
            local bi = bh:WaitForChild('Humanoid')
            local bj = bi:WaitForChild('Animator')
            local bk = Instance.new('Animation')

            bk.AnimationId = D.Animid

            if a7.EmoteTrack then
                a7.EmoteTrack:Stop()
                a7.EmoteTrack:Destroy()
            end
            if a7.EmoteMusicId then
                a7.EmoteMusicObj:Play()
            end

            local bl = bj:LoadAnimation(bk)

            a7.EmoteTrack = bl

            bl:Play()
            be()

            if a7.EmoteStopConnection then
                a7.EmoteStopConnection:Disconnect()
            end

            a7.EmoteStopConnection = bl.Stopped:Connect(function()
                bd()
            end)
        end
        local function bh()
            if a7.EmoteStopConnection then
                a7.EmoteStopConnection:Disconnect()

                a7.EmoteStopConnection = nil
            end

            bf()

            if a7.EmoteTrack then
                if a7.EmoteMusicObj then
                    a7.EmoteMusicObj:Stop()
                    a7.EmoteMusicObj:Destroy()

                    a7.EmoteMusicObj = nil
                end

                a7.EmoteTrack:Stop()
                a7.EmoteTrack:Destroy()

                a7.EmoteTrack = nil
            end
        end

        local bi = a6:AddToggle({
            Name = 'Play/Stop animation',
            Description = 'Plays the selected emote with its props',
            Callback = function(bi)
                if bi then
                    bg()
                else
                    bh()
                end
            end,
        })

        a6:AddKeybind({
            Name = 'Play/Stop animation',
            Callback = function()
                bi:Toggle()
            end,
        })
        a6:AddToggle({
            Name = 'Mobile animation button',
            Description = 'On-screen play button',
            Callback = function(bj)
                if bj then
                    Q({
                        name = 'ToggleAnimButton',
                        text = a7.EmoteTrack and 'Stop Anim' or 'Play Anim',
                        size = UDim2.new(0, 100, 0, 45),
                        position = UDim2.new(0.6, 0, 0.4, 0),
                        backgroundColor3 = a7.EmoteTrack and Color3.fromRGB(170, 0, 0) or Color3.fromRGB(0, 170, 0),
                        onClick = function(bk)
                            if a7.EmoteTrack then
                                bh()

                                bk.Text = 'Play Anim'
                                bk.BackgroundColor3 = Color3.fromRGB(0, 170, 0)

                                if bi and bi.Set then
                                    bi:Set(false)
                                end
                            else
                                bg()

                                bk.Text = 'Stop Anim'
                                bk.BackgroundColor3 = Color3.fromRGB(170, 0, 0)

                                if bi and bi.Set then
                                    bi:Set(true)
                                end
                            end
                        end,
                    })
                else
                    R('ToggleAnimButton')
                end
            end,
        })

        local bj

        function JorkinIn(bk)
            if bk then
                local bl = Instance.new('Animation')

                bl.AnimationId = 'rbxassetid://72042024'
                bj = r.Character.Humanoid.Animator:LoadAnimation(bl)
                bj.Looped = true

                bj:Play()
            elseif bj then
                bj:Stop()
            end
        end

        a6:AddToggle({
            Name = 'Jerking',
            Callback = JorkinIn,
        })
        a6:AddSection('Killers Anim')

        local bk

        local function bl()
            local bm = {}

            pcall(function()
                for bn, bo in ipairs(a8:GetChildren())do
                    if bo:FindFirstChild('Config') then
                        table.insert(bm, bo.Name)
                    end
                end
            end)

            return bm
        end
        local function bm()
            if not D.SelectedKiller then
                return nil
            end

            local bn = a8:FindFirstChild(D.SelectedKiller)
            local bo = D.SelectedSkin

            if bo and bo ~= 'Default' and a9 then
                local bp = a9:FindFirstChild(D.SelectedKiller)

                if bp and bp:FindFirstChild(bo) then
                    bn = bp[bo]
                end
            end
            if not bn or not bn:FindFirstChild('Config') then
                return nil
            end

            local bp, bq = pcall(require, bn.Config)

            return bp and type(bq) == 'table' and bq or nil
        end
        local function bn(bo, bp)
            if not bo or not bp then
                return nil
            end

            local bq = Instance.new('Animation')

            bq.AnimationId = bp

            local br = bo:LoadAnimation(bq)

            pcall(function()
                br.Priority = Enum.AnimationPriority.Movement
            end)

            br.Looped = true

            return br
        end
        local function bo(bp, bq)
            local br = bp.Parent
            local bs = br:FindFirstChild('HumanoidRootPart')
            local bt = bs and bs.Velocity.Magnitude or 0
            local bu = bp.PlatformStand

            if br:FindFirstChild('Stunned') then
                bu = bu or br.Stunned.Value
            end
            if bu and bq.Animations and bq.Animations.Stunned then
                return 'Stunned'
            end

            local bv = bp.Health / bp.MaxHealth <= 0.5
            local bw = 1.5
            local bx = bq.SprintSpeed or (bp.WalkSpeed * 1.8)

            if bt < bw then
                return bv and 'InjuredIdle' or 'Idle'
            end
            if bt >= bx * 0.75 then
                return bv and 'InjuredRun' or 'Run'
            end

            return bv and 'InjuredWalk' or 'Walk'
        end
        local function bp()
            if a7.ActiveTrack then
                pcall(function()
                    a7.ActiveTrack:Stop()
                end)
            end

            for bq, br in pairs(a7.LoadedAnims)do
                pcall(function()
                    br:Stop()
                end)
            end

            a7.LoadedAnims = {}
            a7.LastKey = nil

            if a7.AnimUpdateConn then
                a7.AnimUpdateConn:Disconnect()

                a7.AnimUpdateConn = nil
            end
        end
        local function bq(br, bs)
            bp()

            a7.Animator = bs:FindFirstChild('Animator') or Instance.new('Animator', bs)

            if not br.Animations then
                return
            end

            for bt, bu in pairs(br.Animations)do
                if typeof(bu) == 'string' then
                    a7.LoadedAnims[bt] = bn(a7.Animator, bu)
                elseif bt == 'Stunned' and typeof(bu) == 'table' and bu.Loop then
                    a7.LoadedAnims['StunnedLoop'] = bn(a7.Animator, bu.Loop)
                end
            end
        end
        local function br(bs)
            if bs == a7.LastKey then
                return
            end
            if a7.ActiveTrack then
                pcall(function()
                    a7.ActiveTrack:Stop()
                end)
            end
            if bs == 'Stunned' then
                if a7.LoadedAnims['StunnedLoop'] then
                    a7.ActiveTrack = a7.LoadedAnims['StunnedLoop']

                    a7.ActiveTrack:Play()

                    a7.LastKey = bs
                end

                return
            end
            if a7.LoadedAnims[bs] then
                a7.ActiveTrack = a7.LoadedAnims[bs]

                a7.ActiveTrack:Play()

                a7.LastKey = bs
            end
        end
        local function bs()
            bp()

            if not D.UseKillerAnimations then
                return
            end

            local bt = bm()

            if not bt then
                return
            end

            local bu = r.Character or r.CharacterAdded:Wait()
            local bv = bu:WaitForChild('Humanoid')

            bq(bt, bv)

            a7.AnimUpdateConn = f.RenderStepped:Connect(function()
                if not D.UseKillerAnimations or bv.Health <= 0 then
                    return
                end

                br(bo(bv, bt))
            end)
        end
        local function bt()
            for bu, bv in ipairs(a7.PlayingSounds)do
                pcall(function()
                    bv:Stop()
                    bv:Destroy()
                end)
            end

            a7.PlayingSounds = {}
        end
        local function bu()
            bt()

            if not D.UseKillerSounds then
                return
            end

            local bv = bm()

            if not bv or not bv.Sounds then
                return
            end

            for bw, bx in pairs(bv.Sounds)do
                if typeof(bx) == 'string' then
                    local by = Instance.new('Sound')

                    by.Parent = r:WaitForChild('PlayerGui')
                    by.SoundId = bx
                    by.Volume = 1

                    by:Play()
                    table.insert(a7.PlayingSounds, by)
                end
            end
        end
        local function bv()
            if not D.SelectedKiller or not D.UseKillerAnimations then
                return
            end

            local bw = bm()

            if not bw or not bw.Animations then
                return
            end

            local bx = bw.Animations.Attack or bw.Animations.Slash or bw.Animations.Stab

            if not bx then
                return
            end

            local by = r.Character

            if not by then
                return
            end

            local bz = by:FindFirstChild('Humanoid')

            if not bz then
                return
            end

            local bA = bz:FindFirstChild('Animator') or Instance.new('Animator', bz)

            if a7.AttackTrack then
                a7.AttackTrack:Stop()

                a7.AttackTrack = nil
            end

            local bB = Instance.new('Animation')

            bB.AnimationId = type(bx) == 'table' and bx[1] or bx
            a7.AttackTrack = bA:LoadAnimation(bB)

            if a7.AttackTrack then
                a7.AttackTrack.Priority = Enum.AnimationPriority.Action

                a7.AttackTrack:Play()

                local bC = a7.AttackTrack.Length

                task.spawn(function()
                    task.wait(bC > 0 and bC or 1)

                    if a7.AttackTrack then
                        a7.AttackTrack:Stop()

                        a7.AttackTrack = nil
                    end
                end)
            end
        end
        local function bw()
            if a7.MobileAttackCreated then
                return
            end

            local bx = Q({
                name = 'MobileAttack',
                text = 'ATTACK',
                position = UDim2.new(0.2, 0, 0.5, 0),
                backgroundColor3 = Color3.fromRGB(200, 0, 0),
                borderColor3 = Color3.fromRGB(255, 255, 255),
                mobileOnly = true,
                onClick = function()
                    bv()
                end,
                onClose = function()
                    a7.MobileAttackCreated = false
                    a7.MobileAttackBtn = nil
                    a7.MobileAttackClose = nil
                    D.MobileAttackButtonEnabled = false
                end,
            })

            if bx then
                a7.MobileAttackGui = bx.gui
                a7.MobileAttackBtn = bx.button
                a7.MobileAttackClose = bx.closeButton
                a7.MobileAttackCreated = true
            end
        end

        a6:AddButton({
            Name = 'Load Killer Animations',
            DestroyOnClick = true,
            Callback = function()
                a6:AddDropdown({
                    Name = 'Select Killer',
                    Options = bl(),
                    Callback = function(bx)
                        D.SelectedKiller = bx
                        D.SelectedSkin = 'Default'

                        local by = {
                            'Default',
                        }

                        if a9 then
                            local bz = a9:FindFirstChild(bx)

                            if bz then
                                for bA, bB in ipairs(bz:GetChildren())do
                                    if bB:FindFirstChild('Config') then
                                        local bC, bD = pcall(require, bB.Config)

                                        if bC and type(bD) == 'table' and bD.Animations then
                                            table.insert(by, bB.Name)
                                        end
                                    end
                                end
                            end
                        end
                        if bk then
                            bk:UpdateOptions(by)
                            bk:Set('Default')
                        end
                        if D.UseKillerAnimations then
                            bs()
                        end
                        if D.UseKillerSounds then
                            bu()
                        end
                    end,
                })

                bk = a6:AddDropdown({
                    Name = 'Select Skin',
                    Options = {
                        'Default',
                    },
                    Default = 'Default',
                    Callback = function(bx)
                        D.SelectedSkin = bx

                        if D.UseKillerAnimations then
                            bs()
                        end
                        if D.UseKillerSounds then
                            bu()
                        end
                    end,
                })

                a6:AddToggle({
                    Name = 'Replace Animations',
                    Callback = function(bx)
                        D.UseKillerAnimations = bx

                        if bx then
                            bs()
                        else
                            bp()
                        end
                    end,
                })
                a6:AddToggle({
                    Name = 'Replace Sounds',
                    Callback = function(bx)
                        D.UseKillerSounds = bx

                        if bx then
                            bu()
                        else
                            bt()
                        end
                    end,
                })
                a6:AddKeybind({
                    Name = 'Hit animation',
                    Default = Enum.KeyCode.Q,
                    Callback = function()
                        bv()
                    end,
                })
                a6:AddToggle({
                    Name = 'Mobile attack button',
                    Callback = function(bx)
                        D.MobileAttackButtonEnabled = bx

                        if bx then
                            if k.TouchEnabled then
                                bw()
                            else
                                D.MobileAttackButtonEnabled = false
                            end
                        else
                            R('MobileAttack')

                            a7.MobileAttackCreated = false
                        end
                    end,
                })
            end,
        })
    end

    local a7 = aN:AddTab('Music', 'Music')

    do
        local a8 = 0.4
        local a9 = workspace:FindFirstChild('Themes')

        local function ba(bb)
            return tostring(bb):match('%d+') or ''
        end

        local bb = {
            LMS = {
                ['Destroy Die Of Death'] = {
                    File = 'Destroy Die Of Death.mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Destroy%20Die%20Of%20Death.mp3]],
                },
                ['PLEAD (c00lkidd vs 007n7)'] = {
                    File = 'PLEAD (c00lkidd vs 007n7).mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/PLEAD%20(c00lkidd%20vs%20007n7).mp3]],
                },
                ['DEAD RINGER (Guest 666 vs Noob)'] = {
                    File = 'DEAD RINGER (Guest 666 vs Noob).mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/DEAD%20RINGER%20(Guest%20666%20vs%20Noob).mp3]],
                },
                ['You And I ( John Doe Vs Jane Doe)'] = {
                    File = 'You And I ( John Doe Vs Jane Doe).mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/You%20And%20I%20(%20John%20Doe%20Vs%20Jane%20Doe).mp3]],
                },
            },
            InGame = {
                ['zxc3'] = {
                    File = 'zxc3.mp3',
                    Url = [[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/zxc3.mp3]],
                },
                ['Pixel Galaxy'] = {
                    File = 'Pixel Galaxy.mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Pixel%20Galaxy.mp3]],
                },
                ['c418'] = {
                    File = 'c418.mp3',
                    Url = [[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/c418.mp3]],
                },
            },
            Lobby = {
                ['Monkeys Spinning Monkeys'] = {
                    File = 'Monkeys Spinning Monkeys.mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Monkeys%20Spinning%20Monkeys.mp3]],
                },
                ['Wii Shop'] = {
                    File = 'Wii Shop.mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Wii%20Shop.mp3]],
                },
                ['confess your love'] = {
                    File = 'confess your love.mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/confess%20your%20love.mp3]],
                },
            },
            Chase = {
                ['1X1X1X1 INFERNUM CHASE THEME'] = {
                    File = '1X1X1X1 INFERNUM CHASE THEME.mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/1X1X1X1%20INFERNUM%20CHASE%20THEME.mp3]],
                },
                ['Champion 1x1'] = {
                    File = 'Champion 1x1.mp3',
                    Url = 
[[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Champion%201x1.mp3]],
                },
                ['ONE EGG'] = {
                    File = 'ONE EGG.mp3',
                    Url = [[https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/ONE%20EGG.mp3]],
                },
            },
        }
        local bc = {
            LMS = {
                Enabled = false,
                Mode = 'PLEAD (c00lkidd vs 007n7)',
            },
            InGame = {
                Enabled = false,
                Mode = 'zxc3',
            },
            Lobby = {
                Enabled = false,
                Mode = 'Monkeys Spinning Monkeys',
            },
            Chase = {
                Enabled = false,
                Mode = '1X1X1X1 INFERNUM CHASE THEME',
            },
        }
        local bd = {
            LMS = 0,
            InGame = 0,
            Lobby = 0,
            Chase = 0,
        }
        local be = 'ForsakenCustomTracks.json'
        local bf = {
            LMS = {},
            InGame = {},
            Lobby = {},
            Chase = {},
        }

        local function bg()
            pcall(function()
                writefile(be, g:JSONEncode(bf))
            end)
        end
        local function bh()
            if isfile(be) then
                local bi, bj = pcall(function()
                    return g:JSONDecode(readfile(be))
                end)

                if bi and type(bj) == 'table' then
                    for bk, bl in pairs(bj)do
                        if bf[bk] then
                            for bm, bn in pairs(bl)do
                                bf[bk][bm] = bn
                            end
                        end
                    end
                end
            end
        end

        bh()

        local bi = {}

        local function bj(bk, bl, bm, bn)
            if bm ~= 'Error' and bm ~= 'Warn' and bm ~= 'Notification' then
                bm = 'Notification'
            end

            pcall(function()
                if typeof(F) ~= 'nil' and F.Notification then
                    F:Notification({
                        Name = bk,
                        Title = bk,
                        Description = bl,
                        Content = bl,
                        Type = bm,
                        Duration = bn or 3,
                    })
                end
            end)
            task.wait(0.05)
        end
        local function bk(bl)
            if bl then
                bl = string.gsub(bl, '\n', '\r\n')
                bl = string.gsub(bl, '([^%w %-%_%.%~])', function(bm)
                    return string.format('%%%02X', string.byte(bm))
                end)
                bl = string.gsub(bl, ' ', '+')
            end

            return bl
        end
        local function bl(bm)
            local bn = 5381

            for bo = 1, #bm do
                bn = ((bn * 33) + string.byte(bm, bo)) % 2147483647
            end

            return string.format('%x', bn)
        end
        local function bm(bn)
            if not bn then
                return nil
            end

            local bo = bn:match('v=([%w-_]+)')

            if not bo then
                bo = bn:match('youtu%.be/([%w-_]+)')
            end
            if not bo then
                bo = bn:match('shorts/([%w-_]+)')
            end

            return bo
        end
        local function bn(bo, bp, bq)
            local br = bm(bp)

            for bs, bt in pairs(bf[bo])do
                if bp ~= '' and bt.Url == bp then
                    return bs, bt
                end
                if bq ~= '' and bt.File == bq then
                    return bs, bt
                end
                if br and bt.Url then
                    local bu = bm(bt.Url)

                    if bu and bu == br then
                        return bs, bt
                    end
                end
            end

            return nil, nil
        end
        local function bo(bp, bq)
            if bq and bq ~= '' and not bq:find('^https?://') and not bq:find('^www%.') then
                bq = bq:gsub('%s*%-?%s*Single%s*by.*$', ''):gsub('%s*%|%s*Spotify.*$', '')

                if #bq > 30 then
                    return bq:sub(1, 27) .. '...'
                end

                return bq
            end
            if bp:find('soundcloud%.com') then
                local br = bp:gsub('%?.*$', ''):gsub('/+$', '')
                local bs = br:match('([^/]+)$') or 'SoundCloud Track'

                bs = bs:gsub('%-', ' '):gsub('%%20', ' ')

                if #bs > 25 then
                    bs = bs:sub(1, 22) .. '...'
                end

                return 'SC: ' .. bs
            end
            if bp:find('spotify%.com') then
                local br = bp:match('track/([%w]+)') or 'Track'

                return 'Spotify: ' .. br:sub(1, 10)
            end
            if bp:find('http') then
                local br = bm(bp)

                if br then
                    return 'YT: ' .. br
                end

                return 'Custom Track ' .. tostring(math.random(100, 999))
            end

            return bp:gsub('%.mp3$', ''):gsub('%.ogg$', '')
        end
        local function bp(bq)
            if not isfile(bq) then
                return nil
            end

            return (getcustomasset or getsynasset)(bq)
        end
        local function bq(br, bs, bt, bu)
            local bv = n or http_request or (syn and syn.request)
            local bw = bs and (bs:find('youtube%.com') or bs:find('youtu%.be'))
            local bx = bs and bs:find('soundcloud%.com')
            local by = bs and bs:find('spotify%.com')
            local bz = nil
            local bA = nil

            if bw then
                bz = bm(bs)

                if bz then
                    br = 'yt_audio_' .. bz .. '.mp3'
                else
                    br = 'yt_audio_unknown_' .. tostring(math.random(1000, 9999)) .. '.mp3'
                end
            elseif bx then
                br = 'sc_audio_' .. bl(bs) .. '.mp3'
            elseif by then
                br = 'sp_audio_' .. bl(bs) .. '.mp3'
            elseif (not br or br == '') and (bs and bs:find('http')) then
                br = 'custom_audio_' .. bl(bs) .. '.mp3'
            end
            if not br or br == '' then
                return false, nil, nil
            end

            while bi[br] do
                if bt and bu and bd[bt] ~= bu then
                    return false, nil, nil
                end

                task.wait(0.1)
            end

            if isfile(br) and readfile(br):len() < 100 then
                pcall(function()
                    delfile(br)
                end)
            end
            if not isfile(br) then
                bi[br] = true

                if bw or bx or by then
                    bj('Downloading Track', 'Downloading track, please wait...', 'Notification', 3)

                    local bB = 'https://p.savenow.to/api/v2/download?format=mp3&url=' .. bk(bs)
                    local bC = {
                        ['referer'] = 'https://en.loader.to/',
                        ['origin'] = 'https://en.loader.to/',
                        ['user-agent'] = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)',
                    }
                    local bD, bF = pcall(function()
                        return bv({
                            Url = bB,
                            Method = 'GET',
                            Headers = bC,
                        })
                    end)

                    if bD and bF and bF.StatusCode == 200 then
                        local bG = g:JSONDecode(bF.Body)

                        if bG.title then
                            bA = bG.title
                        end
                        if bG.info and bG.info.title then
                            bA = bG.info.title
                        end

                        local bH = bG.progress_url

                        if bH then
                            if bH:sub(1, 2) == '//' then
                                bH = 'https:' .. bH
                            elseif bH:sub(1, 1) == '/' then
                                bH = 'https://p.savenow.to' .. bH
                            end

                            local bI = nil
                            local bJ = 0
                            local bK = os.clock()
                            local bL = 120
                            local bM = 0

                            while bM < bL do
                                bM = bM + 1

                                if bt and bu and bd[bt] ~= bu then
                                    bi[br] = nil

                                    return false, nil, nil
                                end

                                local bN, bO = pcall(function()
                                    return bv({
                                        Url = bH,
                                        Method = 'GET',
                                        Headers = bC,
                                    })
                                end)

                                if bN and bO.StatusCode == 200 then
                                    local bQ = g:JSONDecode(bO.Body)

                                    if bQ.title and bQ.title ~= '' then
                                        bA = bQ.title
                                    end
                                    if bQ.error or bQ.text == 'Error' or bQ.text == 'Failed' then
                                        bj('Error', 'Audio conversion error on server.', 'Error')

                                        break
                                    end
                                    if bQ.download_url and bQ.download_url ~= '' then
                                        bI = bQ.download_url

                                        break
                                    end

                                    local bR = bQ.progress or bJ

                                    if bR then
                                        local bS = math.floor(bR / 10)

                                        bJ = bR

                                        if os.clock() - bK >= 10 then
                                            bK = os.clock()

                                            bj('Downloading Track', 'Converting audio: ' .. tostring(bS) .. '%', 'Notification', 2)
                                        end
                                        if bR >= 1000 and (not bQ.download_url or bQ.download_url == '') then
                                            bj('Error', 
[[Server provided no download link (service may be unsupported).]], 'Error')

                                            break
                                        end
                                    end
                                end

                                task.wait(1.5)
                            end

                            if bI then
                                if bt and bu and bd[bt] ~= bu then
                                    bi[br] = nil

                                    return false, nil, nil
                                end

                                bj('Downloading Track', 'Saving MP3 file...', 'Notification', 2)

                                local bN, bO = pcall(function()
                                    return bv({
                                        Url = bI,
                                        Method = 'GET',
                                    })
                                end)

                                if bN and bO.StatusCode == 200 then
                                    writefile(br, bO.Body)
                                end
                            end
                        else
                            bj('Error', 'API response error.', 'Error')
                        end
                    else
                        bj('Error', 'Failed to connect to Downloader API.', 'Error')
                    end
                elseif bs and bs:find('http') then
                    bj('Downloading Track', 'Downloading direct MP3...', 'Notification', 2)

                    local bB, bC = pcall(function()
                        return bv({
                            Url = bs,
                            Method = 'GET',
                        })
                    end)

                    if bB and bC and bC.StatusCode == 200 then
                        writefile(br, bC.Body)
                    end
                end

                bi[br] = nil
            end

            return isfile(br), br, bA
        end
        local function br(bs, bt)
            local bu = bs.Name

            if bu == 'MapAmbience' then
                return 'InGame'
            end
            if bu == 'LastSurvivor' then
                return 'LMS'
            end
            if bu == 'lobby' or bu == 'oldLobby' or bu == 'oldOutsideLobby' or bu == 'deathLobby' or bu == 'spectreOutside' then
                return 'Lobby'
            end

            local bv = ba(bt or bs.SoundId)

            if J.ChaseSounds[bv] then
                return 'Chase'
            end

            return nil
        end
        local function bs(bt, bu)
            if not bt or not bt:IsA('Sound') then
                return
            end
            if not bt:GetAttribute('OriginalSoundId') then
                local bv = bt.SoundId

                if bv ~= '' and not bv:find('rbxasset://') then
                    bt:SetAttribute('OriginalSoundId', bv)
                end
            end
            if not bt:GetAttribute('OriginalVolume') then
                bt:SetAttribute('OriginalVolume', bt.Volume)
            end
            if not bt:GetAttribute('GameVolume') then
                bt:SetAttribute('GameVolume', bt.Volume)
            end

            local bv = bt:GetAttribute('OriginalSoundId')

            if not bv then
                return
            end

            local bw = br(bt, bv)

            if not bw then
                return
            end

            local bx = bc[bw]
            local by = bx.Enabled

            if by then
                local bz = ''
                local bA = ''
                local bB = bb[bw][bx.Mode] or bf[bw][bx.Mode]

                if bB then
                    bz = bB.File
                    bA = bB.Url
                end

                local bC, bD = bq(bz, bA, bw, bd[bw])

                if bC and bD then
                    local bF = bp(bD)

                    if bF and (bt.SoundId ~= bF or bu) then
                        local bG = bt.Playing
                        local bH = bt:GetAttribute('GameVolume')

                        bt.SoundId = bF

                        bt:SetAttribute('IsCustom', true)
                        bt:SetAttribute('CurrentAsset', bF)

                        bt.TimePosition = 0

                        if bG then
                            bt:Play()
                        end
                        if bH > 0 then
                            bt:SetAttribute('IsUpdatingVolume', true)

                            bt.Volume = a8

                            bt:SetAttribute('IsUpdatingVolume', false)
                        else
                            bt:SetAttribute('IsUpdatingVolume', true)

                            bt.Volume = 0

                            bt:SetAttribute('IsUpdatingVolume', false)
                        end
                        if not bt:GetAttribute('VolumeHooked') then
                            bt:SetAttribute('VolumeHooked', true)
                            bt:GetPropertyChangedSignal('Volume'):Connect(function()
                                if bt:GetAttribute('IsUpdatingVolume') then
                                    return
                                end

                                local bI = bt.Volume

                                bt:SetAttribute('GameVolume', bI)

                                if bt:GetAttribute('IsCustom') then
                                    if bI > 0 then
                                        bt:SetAttribute('IsUpdatingVolume', true)

                                        bt.Volume = a8

                                        bt:SetAttribute('IsUpdatingVolume', false)
                                    end
                                end
                            end)
                        end
                    end
                else
                    by = false
                end
            end
            if not by and bt:GetAttribute('IsCustom') then
                local bz = bt.Playing

                bt.SoundId = bv

                bt:SetAttribute('IsCustom', false)

                local bA = bt:GetAttribute('GameVolume')

                bt:SetAttribute('IsUpdatingVolume', true)

                if bA > 0 then
                    bt.Volume = bt:GetAttribute('OriginalVolume') or 1
                else
                    bt.Volume = 0
                end

                bt:SetAttribute('IsUpdatingVolume', false)

                if bz then
                    bt:Play()
                end
            end
        end
        local function bt(bu, bv)
            if not a9 then
                return
            end

            for bw, bx in ipairs(a9:GetChildren())do
                if bv then
                    local by = bx:GetAttribute('OriginalSoundId') or bx.SoundId
                    local bz = br(bx, by)

                    if bz == bv then
                        bs(bx, bu)
                    end
                else
                    bs(bx, bu)
                end
            end
        end

        local bu = false

        local function bv()
            if bu or not a9 then
                return
            end

            bu = true

            a9.ChildAdded:Connect(function(bw)
                task.wait(0.1)
                bs(bw)
                bw:GetPropertyChangedSignal('SoundId'):Connect(function()
                    if bw:GetAttribute('IsCustom') and bw.SoundId ~= bw:GetAttribute('CurrentAsset') then
                        bs(bw)
                    end
                end)
            end)

            for bw, bx in ipairs(a9:GetChildren())do
                bs(bx)
                bx:GetPropertyChangedSignal('SoundId'):Connect(function()
                    if bx:GetAttribute('IsCustom') and bx.SoundId ~= bx:GetAttribute('CurrentAsset') then
                        bs(bx)
                    end
                end)
            end
        end

        a7:AddSlider({
            Name = 'Global Custom Volume',
            Min = 0,
            Max = 1,
            Default = 0.4,
            Increment = 0.05,
            Callback = function(bw)
                a8 = bw

                if a9 then
                    for bx, by in ipairs(a9:GetChildren())do
                        if by:IsA('Sound') and by:GetAttribute('IsCustom') then
                            local bz = by:GetAttribute('GameVolume')

                            if bz == nil then
                                bz = by.Volume
                            end
                            if bz > 0 then
                                by:SetAttribute('IsUpdatingVolume', true)

                                by.Volume = bw

                                by:SetAttribute('IsUpdatingVolume', false)
                            end
                        end
                    end
                end
            end,
        })

        local bw = {}
        local bx = {
            {
                ID = 'LMS',
                Name = 'LMS',
            },
            {
                ID = 'InGame',
                Name = 'Map',
            },
            {
                ID = 'Chase',
                Name = 'Chase',
            },
            {
                ID = 'Lobby',
                Name = 'Lobby',
            },
        }

        for by, bz in ipairs(bx)do
            a7:AddSection(bz.Name)
            a7:AddToggle({
                Name = 'Enable ' .. bz.Name .. ' Replacement',
                Callback = function(bA)
                    bc[bz.ID].Enabled = bA

                    if bA then
                        bv()
                    end

                    bt(true, bz.ID)
                end,
            })

            local function bA()
                local bB = {}
                local bC = false

                for bD, bF in pairs(bf[bz.ID])do
                    table.insert(bB, bD)

                    bC = true
                end

                if bC then
                    table.insert(bB, '\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}')
                end

                for bD, bF in pairs(bb[bz.ID])do
                    table.insert(bB, bD)
                end

                return bB
            end

            local bB = a7:AddDropdown({
                Name = 'Select ' .. bz.Name .. ' Track',
                Options = bA(),
                Callback = function(bB)
                    if bB == '\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}\u{2500}' or bB:find('^\u{2500}') then
                        return
                    end

                    bd[bz.ID] = bd[bz.ID] + 1
                    bc[bz.ID].Mode = bB

                    bt(true, bz.ID)
                end,
            })

            bw[bz.ID] = bB

            a7:AddButton({
                Name = 'Delete Selected Track (' .. bz.Name .. ')',
                Callback = function()
                    local bC = bc[bz.ID].Mode
                    local bD = bf[bz.ID][bC]

                    if bD then
                        bd[bz.ID] = bd[bz.ID] + 1

                        pcall(function()
                            if isfile(bD.File) then
                                delfile(bD.File)
                            end
                        end)

                        bf[bz.ID][bC] = nil

                        bg()

                        local bF = next(bb[bz.ID])

                        bc[bz.ID].Mode = bF

                        if bw[bz.ID] then
                            bw[bz.ID]:UpdateOptions(bA(), bF)
                        end

                        bt(true, bz.ID)
                        bj('Track Deleted', 'Successfully deleted: ' .. bC, 'Notification')
                    else
                        bj('Cannot Delete', 'Default tracks cannot be deleted!', 'Warn')
                    end
                end,
            })
            a7:AddInput({
                Name = 'Download/Add Track',
                Description = 'File Name or URL',
                Callback = function(bC)
                    bC = bC:match('^%s*(.-)%s*$') or ''

                    if bC == '' then
                        return
                    end
                    if (bC:find('youtube%.com') or bC:find('youtu%.be') or bC:find('soundcloud%.com') or bC:find('spotify%.com')) and not bC:find('^https?://') then
                        bC = 'https://' .. bC
                    end

                    local bD = (bC:find('http://') ~= nil) or (bC:find('https://') ~= nil)
                    local bF = ''
                    local bG = ''

                    if bD then
                        bG = bC
                    else
                        bF = bC

                        if not (bF:lower():match('%.mp3$') or bF:lower():match('%.ogg$')) then
                            bF = bF .. '.mp3'
                        end
                    end

                    bd[bz.ID] = bd[bz.ID] + 1

                    local bH = bd[bz.ID]

                    task.spawn(function()
                        local bI, bJ = bn(bz.ID, bG, bF)

                        if bI and bJ and isfile(bJ.File) and readfile(bJ.File):len() > 100 then
                            bc[bz.ID].Mode = bI

                            if bw[bz.ID] then
                                bw[bz.ID]:UpdateOptions(bA(), bI)
                            end

                            bt(true, bz.ID)
                            bj('Already Loaded', 'Track is already downloaded: ' .. bI, 'Notification')

                            return
                        end

                        local bK, bL, bM = bq(bF, bG, bz.ID, bH)

                        if bd[bz.ID] ~= bH then
                            return
                        end
                        if bK and bL then
                            local bN = bo(bC, bM)
                            local bO, bQ = bn(bz.ID, bG, bL)

                            if bO and bO ~= bN then
                                bf[bz.ID][bO] = nil
                            end

                            bf[bz.ID][bN] = {
                                File = bL,
                                Url = bG,
                            }

                            bg()

                            if bw[bz.ID] then
                                bw[bz.ID]:UpdateOptions(bA(), bN)
                            end

                            bc[bz.ID].Mode = bN

                            bt(true, bz.ID)
                            bj('Success!', 'Added track: ' .. bN, 'Notification', 4)
                        else
                            if bD then
                                bj('Download Error', 'Failed to download audio.', 'Error')
                            else
                                bj('File Not Found', "File '" .. bF .. "' was not found!", 'Warn')
                            end
                        end
                    end)
                end,
            })
        end
    end

    local a8 = aN:AddTab('Teleport', 'Teleport')

    do
        a8:AddButton{
            Name = 'Load Teleports',
            DestroyOnClick = true,
            Callback = function()
                K([[https://raw.githubusercontent.com/zxcursedsocute/Fish-It/refs/heads/main/ijaWADO.txt]], {
                    a8,
                    c,
                    r,
                    b,
                    u,
                })
            end,
        }
    end

    local a9 = aN:AddTab('UI settings', 'Settings')

    do
        K([[https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/settings3.txt]], {a9, F, k})
    end
end
