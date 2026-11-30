local a=cloneref or clonereference or function(a)return a end

local b=a(game:GetService"Workspace")
local c=a(game:GetService"Players")
local d=a(game:GetService"ReplicatedStorage")
local e=a(game:GetService"CoreGui")
local f=a(game:GetService"RunService")
local g=a(game:GetService"HttpService")
local h=a(game:GetService"PathfindingService")
local i=a(game:GetService"VirtualInputManager")
local j=a(game:GetService"TextChatService")
local k=a(game:GetService"UserInputService")
local l=a(game:GetService"Lighting")
local m=a(game:GetService"Stats")

local n=request or http_request or(http and http.request)or(syn and syn.request)

local o
do
local p
pcall(function()
p=typeof(getgenv)=="function"and getgenv()or nil
end)
o=(p and p.ForsakenFK)or{}
if p and not p.ForsakenFK then
p.ForsakenFK=o
end
end


function o.tryRequire(p)
local q,r=pcall(require,p)
return q and r or nil
end

if not o.core then
o.core=true

local p=c.LocalPlayer




function o.make(q,r,s)
local t=Instance.new(q)
local u=r and r.Children
if r then
for v,w in pairs(r)do
if v~="Children"then
pcall(function()t[v]=w end)
end
end
end
if u then
for v,w in ipairs(u)do
w.Parent=t
end
end
if s then t.Parent=s end
return t
end








local q={
[0]=Enum.Font.Gotham,
[1]=Enum.Font.GothamMedium,
[2]=Enum.Font.Code,
[3]=Enum.Font.RobotoMono,
}
local r

local function getTagScreen()
if r and r.Parent then return r end
local s
pcall(function()if gethui then s=gethui()end end)
if not s then pcall(function()s=game:GetService"CoreGui"end)end
if not s then
pcall(function()
local t=c.LocalPlayer or p
s=t and t:WaitForChild("PlayerGui",5)or nil
end)
end
if not s then return nil end

local t=Instance.new"ScreenGui"
t.Name="FK_TextTags"
t.ResetOnSpawn=false
t.IgnoreGuiInset=true
t.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
pcall(function()t.DisplayOrder=100 end)
t.Parent=s
r=t
return t
end

function o.textTag()
local s=getTagScreen()

local t=Instance.new"TextLabel"
t.BackgroundTransparency=1
t.AutomaticSize=Enum.AutomaticSize.XY
t.Size=UDim2.new(0,0,0,0)
t.Font=Enum.Font.Code
t.TextSize=14
t.TextColor3=Color3.new(1,1,1)
t.TextStrokeTransparency=0
t.TextStrokeColor3=Color3.new(0,0,0)
t.TextWrapped=false
t.Text=""
t.Visible=false
if s then t.Parent=s end

local u,v=true,true
local w=Vector2.new(0,0)

local function applyAnchor()
t.AnchorPoint=Vector2.new(u and 0.5 or 0,u and 0.5 or 0)
t.Position=UDim2.new(0,w.X,0,w.Y)
end
applyAnchor()

local x={Center=true,Outline=true,Font=2}
return setmetatable({
Remove=function()pcall(function()t:Destroy()end)end,
Destroy=function()pcall(function()t:Destroy()end)end,
},{
__index=function(y,z)
if z=="Visible"then return t.Visible
elseif z=="Text"then return t.Text
elseif z=="Size"then return t.TextSize
elseif z=="Color"then return t.TextColor3
elseif z=="Position"then return w
elseif z=="Center"then return u
elseif z=="Outline"then return v
elseif z=="Font"then return x.Font end
return x[z]
end,
__newindex=function(y,z,A)
if z=="Visible"then
if A and not t.Parent then
local B=getTagScreen()
if B then t.Parent=B end
end
t.Visible=A and true or false
elseif z=="Text"then
t.Text=A
elseif z=="Size"then
t.TextSize=A
elseif z=="Color"then
t.TextColor3=A
elseif z=="Position"then
w=A
t.Position=UDim2.new(0,w.X,0,w.Y)
elseif z=="Center"then
u=A and true or false
x.Center=u
applyAnchor()
elseif z=="Outline"then
v=A and true or false
x.Outline=v
t.TextStrokeTransparency=v and 0 or 1
elseif z=="Font"then
x.Font=A
t.Font=q[A]or Enum.Font.Code
else
x[z]=A
end
end,
})
end




local s,t={},{}
local u,v={},{}

local function watchFolder(w,x,y)
task.spawn(function()
while true do
local z=b:FindFirstChild"Players"
local A=z and z:FindFirstChild(w)

if A then
local function add(B)
if B:IsA"Model"and not y[B]then
y[B]=true
table.insert(x,B)
end
end
local function rem(B)
y[B]=nil
for C=#x,1,-1 do
if x[C]==B then table.remove(x,C)end
end
end


local B=A.ChildAdded:Connect(add)
local C=A.ChildRemoved:Connect(rem)
local D=false
local E=z.ChildRemoved:Connect(function(E)
if E==A then D=true end
end)

for F,G in ipairs(A:GetChildren())do add(G)end

while A.Parent and not D do
task.wait(1)
end

B:Disconnect();C:Disconnect();E:Disconnect()
for F=#x,1,-1 do
y[x[F] ]=nil
table.remove(x,F)
end
end

task.wait(1)
end
end)
end
watchFolder("Killers",s,u)
watchFolder("Survivors",t,v)

o.Roster={
killers=function()return s end,
survivors=function()return t end,
}




local w=setmetatable({},{__mode="k"})

function o.rayParams(x)
local y=(x and x[1])or b
local z=w[y]
if not z then
z=RaycastParams.new()
z.FilterType=Enum.RaycastFilterType.Exclude
z.IgnoreWater=true
w[y]=z
end
z.FilterDescendantsInstances=x or{}
return z
end




o.sounds={}
do
local x={}

function o.sounds.on(y)
x[#x+1]=y
local z=#x
return function()x[z]=nil end
end

local function wire(y)
if not y:IsA"Sound"or y:GetAttribute"__FK_SOUND"then return end
y:SetAttribute("__FK_SOUND",true)

local function fire()
for z=1,#x do
local A=x[z]
if A then pcall(A,y)end
end
end

y.Played:Connect(fire)
y:GetPropertyChangedSignal"IsPlaying":Connect(function()
if y.IsPlaying then fire()end
end)
if y.IsPlaying then fire()end
end

task.delay(0.5,function()
for y,z in ipairs(b:GetDescendants())do
pcall(wire,z)
end
b.DescendantAdded:Connect(function(y)
task.defer(function()pcall(wire,y)end)
end)
end)
end









o.namecall={}
do
local x={}
local y=false

function o.namecall.add(z)
o.namecall.install()
x[#x+1]=z
local A=#x
return function()x[A]=nil end
end

function o.namecall.install()
if y then return end
y=true

local z
local function handler(A,...)
local B=getnamecallmethod and getnamecallmethod()
if B=="FireServer"or B=="InvokeServer"then
local C={...}
for D=1,#x do
local E=x[D]
if E then
local F,G=pcall(E,A,B,C)
if F then
if G==false then return end
if type(G)=="table"then C=G end
end
end
end
return z(A,table.unpack(C))
end
return z(A,...)
end

local A=newcclosure and newcclosure(handler)or handler

if hookmetamethod then
z=hookmetamethod(game,"__namecall",A)
else
local B=getrawmetatable(game)
z=B.__namecall
setreadonly(B,false)
B.__namecall=A
setreadonly(B,true)
end
end
end

end



function o.liveTargetRoot(p,q,r,s,t,u)
if typeof(p)~="Instance"or not q or p.Parent~=q then return nil end
local v=p:FindFirstChild"HumanoidRootPart"
if not v and t then v=p.PrimaryPart end
local w=p:FindFirstChildOfClass"Humanoid"
if not v or not v:IsA"BasePart"or not w or w.Health<=0 then return nil end
if u and p:GetAttribute"Undetectable"then return nil end
if(v.Position-r).Magnitude>s then return nil end
return v
end

function o.disconnectAll(p)
for q,r in ipairs(p)do
if r and r.Connected then r:Disconnect()end
end
table.clear(p)
end

function o.killerRayParams(p)
local q=RaycastParams.new()
q.FilterType=Enum.RaycastFilterType.Exclude
q.RespectCanCollide=true
local r=b:FindFirstChild"Players"
q.FilterDescendantsInstances=r and{r}or{p}
pcall(function()q.CollisionGroup="Killers"end)
return q
end

function o.interceptTime(p,q,r)
if r<=0 then return 0 end
local s=q:Dot(q)-r*r
local t=2*p:Dot(q)
local u=p:Dot(p)
if u<0.0001 then return 0 end
if math.abs(s)<0.0001 then
if math.abs(t)>0.0001 and-u/t>=0 then return-u/t end
else
local v=t*t-4*s*u
if v>=0 then
local w=math.sqrt(v)
local x,y=(-t-w)/(2*s),(-t+w)/(2*s)
local z=math.huge
if x>=0 then z=x end
if y>=0 then z=math.min(z,y)end
if z<math.huge then return z end
end
end
return p.Magnitude/r
end

local p
local q

local r=c.LocalPlayer
local s=r.PlayerGui
local t=b.CurrentCamera

local u=d:FindFirstChild"Assets"or d:WaitForChild("Assets",10)
local v=d:FindFirstChild"Modules"or d:WaitForChild("Modules",10)




local function resolveNetworkModule()
if not v then return nil end
local w=v:FindFirstChild"Network"or v:WaitForChild("Network",10)
if not w then
local x=v:FindFirstChild("Network",true)
return(x and x:IsA"ModuleScript")and x or nil
end
if w:IsA"ModuleScript"then return w end
local x=w:FindFirstChild"Network"or w:WaitForChild("Network",10)
if x and x:IsA"ModuleScript"then return x end
for y,z in ipairs(v:GetDescendants())do
if z.Name=="Network"and z:IsA"ModuleScript"then return z end
end
return nil
end

local w=resolveNetworkModule()
function getNetworkLibrary()
local x=(getgenv and getgenv())or _G
if type(x.__CURSEDSAKEN_NETWORK_LIBRARY)=="table"then
return x.__CURSEDSAKEN_NETWORK_LIBRARY
end
if not w or not w:IsA"ModuleScript"then return nil end
local y,z=pcall(require,w)
if y and type(z)=="table"then
x.__CURSEDSAKEN_NETWORK_LIBRARY=z
return z
end
return nil
end
local x=w and(w:FindFirstChild"RemoteEvent"or v:FindFirstChild("RemoteEvent",true))

local y=b.Players
local z=y and y.Killers
local A=y and y.Survivors
local B=b.Map.Ingame

local C={
StaffState=false,
Staff={},
StaffLeave=false,
StaffLeaveDelay=0,
Invisibility=false,
FlyBind=false,
Noclip=false,
BaseSpeed=12,
JumpPower=50,
AutoGhostRiddles=true,

DisableOutline=0,
HFillTransparency=0.8,
KillerEsp=false,
PlayersTagsEsp=false,
ObjectsTagsEsp=false,
SurvivorsEsp=false,
EspKillerColor=Color3.fromRGB(255,0,0),
EspKillerSupportColor=Color3.fromRGB(180,0,0),
EspSurvivorsColor=Color3.fromRGB(0,255,0),
GeneratorEsp=false,
GeneratorEsp2=false,
GeneratorColor=Color3.fromRGB(255,255,0),
FakeGeneratorColor=Color3.fromRGB(255,165,0),
DoneGeneratorColor=Color3.fromRGB(0,255,0),
ForsakenweenColor=Color3.fromRGB(255,140,30),
ForsakenweenEsp=false,
ForsakenweenTags=false,
AntiTrickCandyEffects=false,
AntiInvisiblePlayers=false,
ItemEsp2=false,
BloxyColaEsp=false,
MedkitEsp=false,
BloxyColaColor=Color3.fromRGB(85,0,255),
MedkitColor=Color3.fromRGB(85,0,255),
TaphTrapsEsp=false,
TaphTrapsEspColor=Color3.fromRGB(255,165,0),
VeeronicaGraffitiEsp=false,
VeeronicaGraffitiEspColor=Color3.fromRGB(255,192,203),
RespawnLocationEsp=false,
RespawnLocationEspColor=Color3.fromRGB(0,255,255),
BuildermanEsp=false,
BuildermanEspColor=Color3.fromRGB(0,255,255),
AzureEsp=false,
AzureEspColor=Color3.fromRGB(128,0,128),

AutoGeneratorsTime=1.05,
GeneratorsUI=false,
RandomGenTime=false,

NormalFaceCheck=false,
AimBot=false,
AimBotMethod="Camera Lock",
AimBotDistance=20,
AimBotPrediction=0.1,
AimBotSmoothness=35,
AimBotPart="Head",
AimBotPingComp=false,
SingleTargetMode=false,
CurrentTarget=nil,
AimTargetType="Auto",

VisualizeRadius=false,
AutoBlocStuds=5,
AutoBlockChance=100,
AutoBlockm1c=false,
WallCheck=false,
VisWallCheck=false,
FacingCheck=false,
VisFacing=false,
AntiSpin=false,
VisAntiSpin=false,
SpeedPredict=false,
OverrideHitboxSizes=false,
Delays={},

MobileFakeBlockEnabled=false,

AutoPunch=false,
AutoPunchStuds=15,
AutoPunch_method="HumanoidRoot Lock",
PunchDelay=0,
AnimCheck=false,
GhostPunch=false,
GhostBlock=false,

PizzaAimbot=false,
PizzaTargetLowestHP=false,
PizzaLockMode="HumanoidRoot Lock",
PizzaSpeed=80,
PizzaPrediction=0,
PizzaSmoothness=0.5,
InfRushHour=false,
RushHourCD=3,

AutoCoinFlip=false,
Shoot_Aim_helper=false,
Shoot_Aim_helper_method="HumanoidRoot Lock",
Shoot_Aim_helper_look_loock=1.6,
GhostShoot=false,
AutoTrick=false,
AutoEatChicken=false,
Auto_Eat_Chicken_HP=65,
Auto_Eat_Chicken_Distance=30,
Auto_Slash_Shad=false,
ShedSlashAimbot=false,
Auto_Slash_Shad_Dis=10,
ANosferatuHook=false,
ANosferatuHookCoolDown=0.3,
SpectateDetector=false,
ThreatWarning=false,
AntiDetectSpectate=false,
SixerInfinitePursuit=false,
NosferatuInfiniteDive=false,
TrollC00lGui=false,
CancellableC00lGui=false,
NoliRushControl=false,
AutoRagingPace=false,
RagingPaceDistance=30,
CustomRagingPaceSpeed=false,
RagingPaceSpeedValue=2.1,

AntiFallSlowness=false,
AntiStun=false,

Animid=nil,
SelectedKiller=nil,
UseKillerAnimations=false,
UseKillerSounds=false,
MobileAttackButtonEnabled=false,

KillerAutoFarm=false,

SurvivorAutoFarm2=false,
Invisibility2=false,
KillerDist=30,
CollectGinger=true,
ChargeGenerators=true,
DrawPaths=false,
AutoCollectGingerbread=false,
ResetIfKiller=true,

AutoCloseEndGameScreen=false,
NicknameReplacerEnabled=false,

InfiniteCola=false,
HitboxExpander=false,
HitboxTargetMode="Distance",
HitboxExpanderDistance=10
}

local D=loadstring(game:HttpGet"https://raw.githubusercontent.com/zxcursedsocute/UI-Library/refs/heads/main/Mini5")()

local E=D.CreateWindow{
Name="Cursedsaken — Forsaken",
Size=620,
Version="version 1.7",
Theme="Cursed"
}

local F="zxcursedsocute"
local G=F.."/last_config.txt"
local H="forsaken.json"

if isfile(G)then
H=readfile(G)
end

E:SetSavePath(F,H)

local I={
KillerAnimations={},
SurvivorAnimations={},
ChaseSounds={},

SurvivorStunSounds={},
TriggerSounds={},
ChanceSounds={},



GuestPunchAnim={},
GuestBlockAnim={},

AutoBlockTriggerSounds={}
}

spawn(function()
local J=game:HttpGet
"https://gist.githubusercontent.com/zxcursedsocute/e19bb9a754745c8f494fc416324febd2/raw/gistfile1.json"


local K=g:JSONDecode(J)


for L,M in pairs(K.a or{})do
I.KillerAnimations[L]=M
end


for L,M in pairs(K.b or{})do
I.SurvivorAnimations[L]=M
end


for L,M in pairs(K.c or{})do
I.ChaseSounds[L]=M
end


local L={
a="Shedletsky",
b="Guest1337",
c="JaneDoe",
d="TwoTime",
e="Chance"
}

for M,N in pairs(K.d or{})do
local O=L[M]

if O then
I.SurvivorStunSounds[O]={}

for P,Q in pairs(N)do
if Q then
local R=tostring(P):match"%d+"

if R then
table.insert(
I.SurvivorStunSounds[O],
R
)

I.TriggerSounds[R]=true

if M=="e"then
I.ChanceSounds[R]=true
end
end
end
end
end
end

for M,N in pairs(K.e or{})do
I.GuestPunchAnim[M]=N
end

for M,N in pairs(K.f or{})do
I.GuestBlockAnim[M]=N
end

for M,N in pairs(K.g or{})do
I.AutoBlockTriggerSounds[M]=N
end
end)

local function loadRemote(J,K,L,M)
task.spawn(function()

local N,O=pcall(game.HttpGet,game,J)
if N and O then
local P=loadstring(O)
if P then
if M then
local Q,R=pcall(P)
P=(Q and typeof(R)=="function")and R or nil
end
if P then
return task.spawn(P,table.unpack(K or{}))
end
end
end
if L then L()end
end)
end


local function GetMyRoot()
local J=r.Character
return J and J:FindFirstChild"HumanoidRootPart"
end

local function GetMyHumanoid()
local J=r.Character
return J and J:FindFirstChildOfClass"Humanoid"
end

local function SmoothAim(J,K,L,M)
if M:find"HumanoidRoot"and J then
local N=Vector3.new(K.X-J.Position.X,0,K.Z-J.Position.Z)
if N.Magnitude>0.01 then
J.CFrame=J.CFrame:Lerp(
CFrame.lookAt(J.Position,J.Position+N.Unit),L
)
end
end
if M:find"Camera"then
local N=workspace.CurrentCamera
if N then
N.CFrame=N.CFrame:Lerp(CFrame.lookAt(N.CFrame.Position,K),L)
end
end
end

local function FireAbility(J)
if not x then return end
x:FireServer("UseActorAbility",{buffer.fromstring(string.pack("<Bi4",3,#J)..J)})
end

local J={}

local function createMobileButton(K)
if J[K.name]then return nil end
if K.mobileOnly and not k.TouchEnabled then return nil end

local L
local M=o.make("TextButton",{
Size=K.size or UDim2.new(0,100,0,40),
Position=K.position or UDim2.new(0.5,0,0.6,0),
BackgroundColor3=K.backgroundColor3 or Color3.fromRGB(35,170,85),
BorderColor3=K.borderColor3 or Color3.fromRGB(255,255,255),
BorderSizePixel=K.borderSizePixel or 2,
Text=K.text or"BUTTON",
TextColor3=K.textColor3 or Color3.fromRGB(255,255,255),
TextSize=K.textSize or 17,
Font=K.font or Enum.Font.GothamBold,
Active=true,
Draggable=K.draggable~=false,
})


M.BorderSizePixel=0
o.make("UICorner",{CornerRadius=K.cornerRadius or UDim.new(1,0)},M)
o.make("UIStroke",{
Thickness=K.strokeThickness or 1,
Color=K.borderColor3 or Color3.fromRGB(0,0,0),
Transparency=K.strokeTransparency or 0.55,
},M)

local N=o.make("ScreenGui",{
Name=K.name.."Gui",
Children={M},
},e)

if K.showClose~=false then

L=o.make("TextButton",{
Size=K.closeSize or UDim2.new(0,20,0,20),
Position=K.closePosition or UDim2.new(1,-26,0.5,-10),
BackgroundColor3=K.closeBackgroundColor3 or Color3.fromRGB(0,0,0),
BackgroundTransparency=K.closeBackgroundTransparency
or(K.closeBackgroundColor3 and 0 or 1),
Text=K.closeText or"×",
TextColor3=K.closeTextColor3 or Color3.fromRGB(255,255,255),
TextTransparency=K.closeTextTransparency or 0.15,
TextSize=K.closeTextSize or 20,
Font=K.closeFont or Enum.Font.GothamBold,
BorderSizePixel=0,
},M)
o.make("UICorner",{CornerRadius=UDim.new(1,0)},L)
end

local function removeButton()
N:Destroy()
J[K.name]=nil
if K.onClose then K.onClose()end
end

M.MouseButton1Click:Connect(function()
if K.onClick then K.onClick(M)end
end)
if L then L.MouseButton1Click:Connect(removeButton)end

J[K.name]={
gui=N,
button=M,
closeButton=L,
remove=removeButton,
updateText=function(O)if M then M.Text=O end end
}

return J[K.name]
end

local function removeMobileButton(K)
local L=J[K]
if L and L.remove then
L.remove()
end
end

local function getMobileButton(K)
return J[K]
end

local function PlayerTeam()
local K=r.Character
local L=K and K.Parent

if not L then return"Spectating"end

local M=L.Name
if M=="Survivors"or M=="Killers"then
return M
end

return"Spectating"
end

local K={}

local function stopUnifiedRotation(L)
if K[L]then
K[L]:Disconnect()
K[L]=nil
end
end


local function startUnifiedRotation(L,M,N)
stopUnifiedRotation(L)

local O=(L=="Shoot")
local P=O and 120 or 50
local Q=O and 0.25 or 0.7
local R=O and(1.3888888888888888E-2)or 0.35

K[L]=f.RenderStepped:Connect(function()

local S=GetMyRoot()
local T=workspace.CurrentCamera

if not S or not T then return end

local U
local V=P
local W=Vector3.zero

if N and N.Parent then
local X=N:FindFirstChild"HumanoidRootPart"
local Y=N:FindFirstChildOfClass"Humanoid"
if X and Y and Y.Health>0 then
local Z=(X.Position-S.Position).Magnitude
if Z<=P then
U,V=X,Z
W=X.AssemblyLinearVelocity
end
end
end

if not U then
for X,Y in ipairs(o.Roster.killers())do
local Z=Y:FindFirstChild"HumanoidRootPart"
if Z then
local _=(Z.Position-S.Position).Magnitude
if _<V then
V=_
U=Z
local aa=Y:FindFirstChild"Humanoid"
W=aa and(aa.MoveDirection*aa.WalkSpeed)
or Z.AssemblyLinearVelocity
end
end
end
end

if not U then return end

local aa=U.Position
if O then
aa+=W*(V*R)
else
aa+=W*R
end

local X=aa-S.Position
local Y=Vector3.new(X.X,0,X.Z)

if Y.Magnitude>0.001 then
SmoothAim(S,aa,Q,M)
end
end)
end

local aa={
Track=nil,
AnimObj=nil
}

local function invisibility()
local L=r.Character
if not L then return end

local M={
L:FindFirstChild"Torso",
L:FindFirstChild"UpperTorso",
L:FindFirstChild"LowerTorso",
L:FindFirstChild"HumanoidRootPart",
L:FindFirstChild"Head"
}

if not C.Invisibility then
for N,O in ipairs(M)do
if O then O.CanCollide=true end
end

if aa.Track then
aa.Track:Stop()
aa.Track=nil
end
else
for N,O in ipairs(M)do
if O then O.CanCollide=false end
end

local N=L:FindFirstChildOfClass"Humanoid"
local O=N and N:FindFirstChildOfClass"Animator"

if O then
if not aa.AnimObj then
aa.AnimObj=Instance.new"Animation"
aa.AnimObj.AnimationId="rbxassetid://75804462760596"
end

if aa.Track then aa.Track:Stop()end

aa.Track=O:LoadAnimation(aa.AnimObj)
aa.Track:Play()
aa.Track:AdjustSpeed(0)
end
end
end

local function GetUniversalTarget(L)
local M=L.OriginPos
local N=L.SearchType or"World_3D"
local O=L.TargetFolder
local P=L.MaxDistance or math.huge
local Q=L.FOVRadius or math.huge
local R=L.WallCheck or false
local S=L.IgnoreList or{}

if not O or not M then return nil,nil end

local T
local U
local V=math.huge
local W=workspace.CurrentCamera

local X
if O==z then
X=o.Roster.killers()
elseif O==A then
X=o.Roster.survivors()
else
X=O:GetChildren()
end

for Y,Z in ipairs(X)do
local _=Z:FindFirstChild"HumanoidRootPart"
local ab=Z:FindFirstChild"Humanoid"

if _ and ab and ab.Health>0 then
local ac=false
for ad,ae in ipairs(S)do
if Z==ae then ac=true;break end
end
if ac then continue end

local ad=(_.Position-W.CFrame.Position).Magnitude
if N=="World_3D"then
ad=(_.Position-M).Magnitude
end

if ad<=P then
local ae=true

if R then
local af=o.rayParams(S)

local ag=W.CFrame.Position
local ah=_.Position-ag
local ai=workspace:Raycast(ag,ah,af)

if ai and not ai.Instance:IsDescendantOf(Z)then
ae=false
end
end

if ae then
if N=="World_3D"then
if ad<V then
V=ad
T=Z
U=_
end
elseif N=="Screen_2D"then
local af,ag=W:WorldToViewportPoint(_.Position)
if ag then
local ah=(Vector2.new(af.X,af.Y)-M).Magnitude
if ah<=Q and ah<V then
V=ah
T=Z
U=_
end
end
end
end
end
end
end

return T,U
end

local function FindTarget(ab)
local ac=GetMyRoot()
local ad=ab.Screen2D
and Vector2.new(t.ViewportSize.X/2,t.ViewportSize.Y/2)
or(ac and ac.Position)

if not ad then return nil,nil end

return GetUniversalTarget{
OriginPos=ad,
SearchType=ab.Screen2D and"Screen_2D"or"World_3D",
TargetFolder=ab.Folder,
MaxDistance=ab.MaxDist or math.huge,
FOVRadius=ab.FOV or math.huge,
WallCheck=ab.WallCheck or false,
IgnoreList=ab.IgnoreSelf and{r.Character}or{},
}
end

local ab=E:AddCategory'Home'

local ac=ab:AddTab('Info','Text')

do
loadRemote("https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/info2.txt",{ac,E},function()ac:AddParagraph("Error","Failed to load info section")end)
end

local ad=E:AddCategory'Main'
local ae=ad:AddTab("Stamina","Run")

local af
do

local function lookupSprinting()
local ag=o.Systems or d:FindFirstChild"Systems"
local ah=ag and ag:FindFirstChild"Character"
local ai=ah and ah:FindFirstChild"Game"
return ai and o.tryRequire(ai:FindFirstChild"Sprinting")
end
af=lookupSprinting()
if not af then

task.spawn(function()
for ag=1,20 do
task.wait(0.5)
af=lookupSprinting()
if af then return end
end
end)
end
end

do

local ag={
Survivor={
MaxStamina={Enabled=false,Value=100},
MinStamina={Enabled=false,Value=0},
StaminaGain={Enabled=false,Value=20},
StaminaLoss={Enabled=false,Value=10},
SprintSpeed={Enabled=false,Value=26},
BaseSpeed={Enabled=false,Value=12},
},
Killer={
MaxStamina={Enabled=false,Value=110},
MinStamina={Enabled=false,Value=0},
StaminaGain={Enabled=false,Value=21},
StaminaLoss={Enabled=false,Value=9.5},
SprintSpeed={Enabled=false,Value=28},
BaseSpeed={Enabled=false,Value=9},
},
Staff={
InfStamina=false,
},
OriginalBaseSpeed=12,
Management={
Enabled=false,
ThresholdPercent=20,
RecoverPercent=95,
IsRecovering=false
}
}

local ah
local ai=false
local L={}
local M

local N
local O
local P
local Q={}
local R=false
local S=false

local function SaveOriginalStats()
if not af then return end
L={
MaxStamina=af.MaxStamina,
MinStamina=af.MinStamina,
StaminaGain=af.StaminaGain,
StaminaLoss=af.StaminaLoss,
SprintSpeed=af.SprintSpeed,
StaminaLossDisabled=af.StaminaLossDisabled
}

if af.DefaultConfig then
L.DefaultConfig={
MaxStamina=af.DefaultConfig.MaxStamina,
MinStamina=af.DefaultConfig.MinStamina,
StaminaGain=af.DefaultConfig.StaminaGain,
StaminaLoss=af.DefaultConfig.StaminaLoss,
SprintSpeed=af.DefaultConfig.SprintSpeed,
StaminaLossDisabled=af.DefaultConfig.StaminaLossDisabled
}
end
end

local function RestoreStat(T)
if not af then return end
if L[T]~=nil then
af[T]=L[T]
end
if af.DefaultConfig and L.DefaultConfig and L.DefaultConfig[T]~=nil then
af.DefaultConfig[T]=L.DefaultConfig[T]
end
end

local function ApplyStat(T,U)
if not af then return end
if af.DefaultConfig then
af.DefaultConfig[T]=U
end
af[T]=U
end

local function ForceStopSprint()
if af then
af.IsSprinting=false
if af.__sprintedEvent then
af.__sprintedEvent:Fire(false)
end
end
end

local function UpdateModuleStats()
if not r.Character or not af then return end

if M~=r.Character then
M=r.Character
SaveOriginalStats()
end

local T=r.Character
local U=T.Parent and T.Parent.Name or""

local V
if U=="Survivors"then
V=ag.Survivor
elseif U=="Killers"then
V=ag.Killer
else
for W,X in pairs{"MaxStamina","MinStamina","StaminaGain","StaminaLoss","SprintSpeed","StaminaLossDisabled"}do
RestoreStat(X)
end
return
end

if V.MaxStamina.Enabled then ApplyStat("MaxStamina",tonumber(V.MaxStamina.Value))else RestoreStat"MaxStamina"end
if V.MinStamina.Enabled then ApplyStat("MinStamina",tonumber(V.MinStamina.Value))else RestoreStat"MinStamina"end
if V.StaminaGain.Enabled then ApplyStat("StaminaGain",tonumber(V.StaminaGain.Value))else RestoreStat"StaminaGain"end
if V.StaminaLoss.Enabled then ApplyStat("StaminaLoss",tonumber(V.StaminaLoss.Value))else RestoreStat"StaminaLoss"end
if V.SprintSpeed.Enabled then ApplyStat("SprintSpeed",tonumber(V.SprintSpeed.Value))else RestoreStat"SprintSpeed"end
local W=T:FindFirstChildOfClass"Humanoid"
if W then


if ag.BaseSpeedChar~=T then
ag.BaseSpeedChar=T
ag.OriginalBaseSpeed=nil
end

ag.OriginalBaseSpeed=ag.OriginalBaseSpeed or tonumber(W:GetAttribute"BaseSpeed")
local X=ag.OriginalBaseSpeed
if X and V.BaseSpeed.Enabled then
W:SetAttribute("BaseSpeed",tonumber(V.BaseSpeed.Value)or X)
ag.BaseSpeedApplied=true
elseif ag.BaseSpeedApplied then

if X then W:SetAttribute("BaseSpeed",X)end
ag.BaseSpeedApplied=false
end
end

if ag.Staff.InfStamina then
ApplyStat("StaminaLossDisabled",true)
else
RestoreStat"StaminaLossDisabled"
end
end

local function UpdateSystemState()
UpdateModuleStats()

local T=false
for U,V in pairs{"Survivor","Killer"}do
for W,X in pairs{"MaxStamina","StaminaGain","StaminaLoss","SprintSpeed"}do
if ag[V][X].Enabled then T=true end
end
end
if ag.Staff.InfStamina then T=true end

if T and not ah then
ah=r.CharacterAdded:Connect(function(U)
task.wait(1)
M=U
SaveOriginalStats()
UpdateModuleStats()
end)
elseif not T and ah then
ah:Disconnect()
ah=nil
end

local U=(ag.Management.Enabled or ag.Staff.InfStamina)
if U and not ai then
ai=true
task.spawn(function()
while ai do
task.wait(0.1)
if not af then continue end

local V=af.Stamina or 100
local W=af.MaxStamina or 100

if ag.Staff.InfStamina then
af.Stamina=W
end

if ag.Management.Enabled then
local X=(V/W)*100
if X<=ag.Management.ThresholdPercent then
ApplyStat("BindsEnabled",false)
ForceStopSprint()
else
ApplyStat("BindsEnabled",true)
end
end
end
ForceStopSprint()
ApplyStat("BindsEnabled",true)
end)
elseif not U and ai then
ai=false
ForceStopSprint()
ApplyStat("BindsEnabled",true)
end
end

local T=100
local U=0
local V=false

local W=Color3.fromRGB(100,255,100)
local X=Color3.fromRGB(255,255,100)
local Y=Color3.fromRGB(255,100,100)

local Z=-1
local _=-1

local function ToggleLegitStaminaLoop(aj)
if aj then
if not P then
P=f.Heartbeat:Connect(function(ak)

if not af then return end

local al=r.Character
if not al then return end

local am=al.PrimaryPart
if not am then return end

local an=am.Velocity.Magnitude>0.4
local ao=al.Parent
local ap=ao and ao.Name=="Killers"

local aq=af.MaxStamina or 100
local ar=0
local as=af.StaminaLoss or 10
local at=af.StaminaGain or 20
local au=af.IsSprinting

if ag.Staff.InfStamina then
local av=true

if ap then
local aw=false
local ax=am.Position
local ay=c:GetPlayers()

for az=1,#ay do
local aA=ay[az]
if aA~=r then
local aB=aA.Character
if aB then
local aC=aB.Parent
if aC and aC.Name=="Survivors"then
local aD=aB.PrimaryPart
if aD then
local aE=(aD.Position-ax).Magnitude
if aE<=100 then
aw=true
break
end
end
end
end
end
end
av=aw
end

if V then
U=math.max(0,U-ak)
if U<=0 then
V=false
T=math.clamp(T+(at*ak),ar,aq)
end
else
if au and an and av then
T=math.clamp(T-(as*ak),ar,aq)

if T<=ar then
U=2
V=true
else
U=0.1
end
else
U=math.max(0,U-ak)
if U<=0 then
T=math.clamp(T+(at*ak),ar,aq)
end
end
end
else
T=af.Stamina or aq
V=false
end

if N and O then
local av=math.floor(T)

if av~=Z or aq~=_ then
Z=av
_=aq

O.Text=string.format("%d/%d",av,aq)

local aw=T/aq
if aw>0.6 then
O.TextColor3=W
elseif aw>0.25 then
O.TextColor3=X
else
O.TextColor3=Y
end
end
end
end)
end
else
if P then
P:Disconnect()
P=nil
end
end
end

local function buildStaminaElements(aj,ak,al)
local am={}
for an,ao in ipairs(al)do
local ap,aq,ar,as=ao[1],ao[2],ao[3],ao[4]
am[#am+1]=ae:AddToggle{
Name=aq,
Callback=function(at)
aj[ap].Enabled=at
UpdateSystemState()
end
}
am[#am+1]=ae:AddInput{
Name=ar,
Default=as,
SaveUserText=true,
Callback=function(at)
aj[ap].Value=tonumber(at)or tonumber(as)
UpdateSystemState()
end
}
end
ae:AddList{Name=ak,Elems=am}
return am
end

local aj=buildStaminaElements(ag.Survivor,"Stamina system (Survivor)",{
{"MaxStamina","Enable Stamina Max","Max Stamina Value","100"},
{"MinStamina","Enable Min Stamina","Min Stamina Value","0"},
{"StaminaGain","Enable Stamina Gain","Stamina Gain Value","20"},
{"StaminaLoss","Enable Stamina Loss","Stamina Loss Value","10"},
{"SprintSpeed","Enable Sprint Speed","Sprint Speed Value","26"},
{"BaseSpeed","Enable Base Speed","Base Speed Value","12"},
})

local ak=buildStaminaElements(ag.Killer,"Stamina system (Killer)",{
{"MaxStamina","Enable k-Stamina Max","Max k-Stamina Value","110"},
{"MinStamina","Enable k-Min Stamina","Min k-Stamina Value","0"},
{"StaminaGain","Enable k-Stamina Gain","Stamina k-Gain Value","20"},
{"StaminaLoss","Enable k-Stamina Loss","Stamina k-Loss Value","10"},
{"SprintSpeed","Enable k-Sprint Speed","Sprint k-Speed Value","28"},
{"BaseSpeed","Enable k-Base Speed","k-Base Speed Value","9"},
})




local al=math.clamp(tonumber(C.SurvivorSpeedMultiplier)or 1,1,1.25)
local am=math.clamp(tonumber(C.KillerSpeedMultiplier)or 1,1,1.25)
local an="CursedsakenSpeedMultiplier"

local function currentTeamSpeedMultiplier(ao)
local ap=ao and ao.Parent and ao.Parent.Name
if ap=="Survivors"then return al end
if ap=="Killers"then return am end
return 1
end

local function applyTeamSpeedMultiplier(ao)
ao=ao or r.Character
if not ao then return end
local ap=ao:FindFirstChild"SpeedMultipliers"
if not ap then return end
local aq=ap:FindFirstChild(an)
if not aq then
aq=Instance.new"NumberValue"
aq.Name=an
aq.Parent=ap
end
aq.Value=currentTeamSpeedMultiplier(ao)
end

r.CharacterAdded:Connect(function(ao)
local ap=ao:WaitForChild("SpeedMultipliers",5)
if ap then applyTeamSpeedMultiplier(ao)end
end)
if r.Character then task.defer(applyTeamSpeedMultiplier,r.Character)end

local ao=ae:AddSlider{
Name="Survivor Speed Boost (%)",
Min=0,
Max=25,
Default=math.floor(((al-1)*100)+0.5),
Decimals=0,
Callback=function(ao)
local ap=math.clamp(math.floor((tonumber(ao)or 0)+0.5),0,25)
al=1+(ap/100)
C.SurvivorSpeedMultiplier=al
if r.Character and r.Character.Parent and r.Character.Parent.Name=="Survivors"then
applyTeamSpeedMultiplier(r.Character)
end
end
}

local ap=ae:AddSlider{
Name="Killer Speed Boost (%)",
Min=0,
Max=25,
Default=math.floor(((am-1)*100)+0.5),
Decimals=0,
Callback=function(ap)
local aq=math.clamp(math.floor((tonumber(ap)or 0)+0.5),0,25)
am=1+(aq/100)
C.KillerSpeedMultiplier=am
if r.Character and r.Character.Parent and r.Character.Parent.Name=="Killers"then
applyTeamSpeedMultiplier(r.Character)
end
end
}
ae:AddList{
Name="Speed Multiplier",
Elems={ao,ap}
}

local aq=aj[2]
local ar=aj[6]
local as=aj[8]
local at=aj[10]

local au=ak[2]
local av=ak[6]
local aw=ak[8]
local ax=ak[10]


local ay=ae:AddButton{
Name="Load Recommended stats",
Callback=function()
ag.Survivor.MaxStamina.Value="110";aq.SetText"110"
ag.Survivor.StaminaGain.Value="25";ar.SetText"25"
ag.Killer.MaxStamina.Value="120";au.SetText"120"
ag.Killer.StaminaGain.Value="28";av.SetText"28"
UpdateSystemState()
E:Notification{Name="Stamina",Description="Recommended stats loaded",Duration=3}
end
}

local az=ae:AddButton{
Name="Load Blatant Stats",
Callback=function()
ag.Survivor.MaxStamina.Value="150";aq.SetText"150"
ag.Survivor.StaminaGain.Value="30";ar.SetText"30"
ag.Survivor.StaminaLoss.Value="8";as.SetText"8"
ag.Survivor.SprintSpeed.Value="27";at.SetText"27"
ag.Killer.MaxStamina.Value="150";au.SetText"150"
ag.Killer.StaminaGain.Value="30";av.SetText"30"
ag.Killer.StaminaLoss.Value="8";aw.SetText"8"
ag.Killer.SprintSpeed.Value="29";ax.SetText"29"
UpdateSystemState()
E:Notification{Name="Stamina",Description="Blatant stats loaded",Duration=3}
end
}

local aA=ae:AddButton{
Name="Reset Settings",
Callback=function()
ag.Survivor.MaxStamina.Value=100
ag.Survivor.MinStamina.Value=0
ag.Survivor.StaminaGain.Value=20
ag.Survivor.StaminaLoss.Value=10
ag.Survivor.SprintSpeed.Value=26
ag.Survivor.BaseSpeed.Value=12

ag.Killer.MaxStamina.Value=110
ag.Killer.MinStamina.Value=0
ag.Killer.StaminaGain.Value=21
ag.Killer.StaminaLoss.Value=9.5
ag.Killer.SprintSpeed.Value=28
ag.Killer.BaseSpeed.Value=9

aq.SetText"100"
aj[4].SetText"0"
ar.SetText"20"
as.SetText"10"
at.SetText"26"

au.SetText"110"
ak[4].SetText"0"
av.SetText"21"
aw.SetText"9.5"
ax.SetText"28"

aj[12].SetText"12"
ak[12].SetText"9"

UpdateSystemState()

E:Notification{
Name="Stamina",
Description="Settings Reset",
Duration=3
}
end
}
ae:AddList{
Name="Stamina Stats",
Elems={ay,az,aA}
}

local aB=ae:AddToggle{
Name="Infinite Stamina",
Callback=function(aB)ag.Staff.InfStamina=aB UpdateSystemState()end
}

local function setToggleSprintState(aC)
S=aC==true
if not af then return end


if type(af.IsSprintKeyHeld)=="function"then
if not o.SprintOriginalHeld then
o.SprintOriginalHeld=af.IsSprintKeyHeld
af.IsSprintKeyHeld=function(aD)
if S then return true end
return o.SprintOriginalHeld(aD)
end
end
return
end

if type(af.Toggle)=="function"then
pcall(af.Toggle,af,S)
return
end
if type(af.Sprint)=="function"then
local aD=pcall(af.Sprint,af,S)
if aD then return end
end
af.IsSprinting=S
if af.__sprintedEvent then
af.__sprintedEvent:Fire(S)
end
end

local function clearToggleSprintConnections()
for aC,aD in ipairs(Q)do
aD:Disconnect()
end
table.clear(Q)
end

local function setTogglableSprint(aC)
R=aC
clearToggleSprintConnections()
if not aC then
setToggleSprintState(false)
if o.SprintOriginalHeld and af then
af.IsSprintKeyHeld=o.SprintOriginalHeld
o.SprintOriginalHeld=nil
end
return
end

local function isSprintInput(aD)
return aD.KeyCode==Enum.KeyCode.LeftShift
or aD.KeyCode==Enum.KeyCode.RightShift
or aD.KeyCode==Enum.KeyCode.ButtonL3
end
table.insert(Q,k.InputBegan:Connect(function(aD)

if not isSprintInput(aD)then return end
local aE=not S
task.defer(function()
if R then setToggleSprintState(aE)end
end)
end))


table.insert(Q,k.InputEnded:Connect(function(aD)
if not isSprintInput(aD)then return end
local aE=S
task.defer(function()
if R then setToggleSprintState(aE)end
end)
end))

local function mobileSprintButton()
local aD=af and af.MobileButton
if aD and aD.Parent then return aD end
local aE=r:FindFirstChild"PlayerGui"
return aE and aE:FindFirstChild("SprintingButton",true)or nil
end
local aD=false
local function bindMobileSprint()
if aD then return true end
local aE=mobileSprintButton()
if not aE then return false end
table.insert(Q,aE.Activated:Connect(function()
local aF=not S
setToggleSprintState(aF)
if not aF then return end

task.spawn(function()
for aG=1,6 do
task.wait(0.05)
if not R or not S then return end
setToggleSprintState(true)
end
end)
end))
aD=true
return true
end
if not bindMobileSprint()then

task.spawn(function()
for aE=1,60 do
if not R then return end
if bindMobileSprint()then return end
task.wait(0.5)
end
end)
end
table.insert(Q,r.CharacterAdded:Connect(function()
S=false

task.spawn(function()
task.wait(0.4)
if R then setToggleSprintState(false)end
end)

task.spawn(function()
task.wait(1)
if not R then return end
aD=false
bindMobileSprint()
end)
end))
end

local aC=ae:AddToggle{
Name="Togglable Sprint",
Callback=setTogglableSprint
}

local aD=ae:AddToggle{
Name="Show Legit Stamina View",
Callback=function(aD)
if aD then
if not N then
N=o.make("ScreenGui",{
Name="LegitStaminaView",
ResetOnSpawn=false,
})

local aE
if type(gethui)=="function"then
pcall(function()aE=gethui()end)
end
if not aE then
pcall(function()aE=e end)
end

N.Parent=aE or r:WaitForChild"PlayerGui"

O=o.make("TextLabel",{
Size=UDim2.new(0,100,0,30),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
BackgroundTransparency=0.5,
BackgroundColor3=Color3.fromRGB(20,20,20),
TextColor3=Color3.fromRGB(255,255,255),
TextSize=18,
Font=Enum.Font.GothamBold,
Text="100/100",
Children={
o.make("UICorner",{CornerRadius=UDim.new(0,6)}),
},
},N)
end

ToggleLegitStaminaLoop(true)
else
if N then
N:Destroy()
N=nil
O=nil
end
ToggleLegitStaminaLoop(false)
end
end
}

local aE

local function setNoStaminaPenalty(aF)
if aE then
aE:Disconnect()
aE=nil
end

if not aF then
return
end

aE=f.Heartbeat:Connect(function()
local aG=r.Character
if not aG then
return
end

if aG:GetAttribute"StaminaPenaltyActive"then
aG:SetAttribute("StaminaPenaltyActive",nil)
end

af.timeUntilStaminaRecovers=0
end)
end

local aF=ae:AddToggle{
Name="No Stamina Penalty",
Callback=setNoStaminaPenalty
}

ae:AddList{Name="Stamina Staff",Elems={aB,aF,aC,aD}}

local aG=ae:AddToggle{
Name="Enable Stamina Management",
Callback=function(aG)
ag.Management.Enabled=aG
if not aG then ApplyStat("BindsEnabled",true)end
UpdateSystemState()
end
}

local aH=ae:AddInput{
Name="Disable Sprint at %",
Default="10",
SaveUserText=true,
Callback=function(aH)ag.Management.ThresholdPercent=tonumber(aH)or 20 UpdateSystemState()end
}

ae:AddList{Name="Stamina management",Elems={aG,aH}}

end

local ag=ad:AddTab('Visual','Visual')

do
(function()


local ah=setmetatable({},{__mode="k"})
local ai={}
local function seasonalKind(aj)
if aj:IsA"Model"and aj.Name=="C00lCandy"then return"Candy"end
if aj:IsA"BasePart"and aj.Name:lower():find"pumpkin"
and(aj:GetAttribute"Base"~=nil
or aj:GetAttribute"LaunchTime"~=nil
or aj:GetAttribute"LandTime"~=nil)then
return"Pumpkin"
end
end
local function clearSeasonal(aj)
local ak=ah[aj]
if not ak then return end
ah[aj]=nil
if ak.Attribute then ak.Attribute:Disconnect()end
if ak.Highlight then ak.Highlight:Destroy()end
if ak.Tag then ak.Tag:Destroy()end
end
local function updateSeasonal(aj)
local ak=seasonalKind(aj)
if not ak then clearSeasonal(aj);return end
local al=C.ForsakenweenEsp
local am=C.ForsakenweenTags
if ak=="Candy"and aj:GetAttribute"Collected"==true then
al,am=false,false
end
if not al and not am then clearSeasonal(aj);return end

local an=ah[aj]
if not an then
an={}
ah[aj]=an
if ak=="Candy"then
an.Attribute=aj:GetAttributeChangedSignal"Collected":Connect(function()
updateSeasonal(aj)
end)
end
end
local ao=C.ForsakenweenColor
if al then
if not an.Highlight then
local ap=Instance.new"Highlight"
ap.Name="Cursedsaken"..ak.."ESP"
ap.Adornee=aj
ap.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
ap.FillTransparency=0.45
ap.OutlineTransparency=0
ap.Parent=aj
an.Highlight=ap
end
an.Highlight.FillColor,an.Highlight.OutlineColor=ao,Color3.new(1,1,1)
elseif an.Highlight then
an.Highlight:Destroy();an.Highlight=nil
end

if am then
local ap=aj:IsA"BasePart"and aj
or aj.PrimaryPart or aj:FindFirstChildWhichIsA("BasePart",true)
if ap and not an.Tag then
local aq=Instance.new"BillboardGui"
aq.Name="Cursedsaken"..ak.."Tag"
aq.Adornee=ap
aq.AlwaysOnTop=true
aq.LightInfluence=0
aq.Size=UDim2.fromOffset(130,28)
aq.StudsOffsetWorldSpace=Vector3.new(0,2.5,0)
aq.Parent=aj
local ar=Instance.new"TextLabel"
ar.Name="Text"
ar.Size=UDim2.fromScale(1,1)
ar.BackgroundTransparency=1
ar.Font=Enum.Font.GothamBold
ar.TextSize=C.EspTextSize or 14
ar.TextStrokeTransparency=0
ar.Text=ak
ar.Parent=aq
an.Tag=aq
end
if an.Tag and an.Tag:FindFirstChild"Text"then an.Tag.Text.TextColor3=ao end
elseif an.Tag then
an.Tag:Destroy();an.Tag=nil
end
end

local function refreshSeasonalESP()
for aj in pairs(ah)do updateSeasonal(aj)end
local aj=B and B:FindFirstChild"Map"
if aj then
for ak,al in ipairs(aj:GetDescendants())do
if seasonalKind(al)then updateSeasonal(al)end
end
end
end
local function installSeasonalWatcher()
if#ai>0 then return end
ai[#ai+1]=B.DescendantAdded:Connect(function(aj)
if seasonalKind(aj)then task.defer(updateSeasonal,aj)end
end)
ai[#ai+1]=B.DescendantRemoving:Connect(clearSeasonal)
end
installSeasonalWatcher()
ag:AddSection"Forsakenween"
ag:AddToggle{
Name="Forsakenween ESP",
Default=C.ForsakenweenEsp,
Callback=function(aj)C.ForsakenweenEsp=aj;refreshSeasonalESP()end
}
ag:AddToggle{
Name="Forsakenween Tags",
Default=C.ForsakenweenTags,
Callback=function(aj)C.ForsakenweenTags=aj;refreshSeasonalESP()end
}
ag:AddColorPicker{
Name="Forsakenween Color",
Default=C.ForsakenweenColor,
Callback=function(aj)C.ForsakenweenColor=aj;refreshSeasonalESP()end
}
end)()

function createHighlight(ah,ai,aj)
if not ah or not ah.Parent then return end
if aj and aj.CheckWorkspace then
local ak,al=pcall(function()return ah:IsDescendantOf(workspace)end)
if not ak or not al then return end
end
local ak=ah:FindFirstChild"Highlight"
if ak then ak:Destroy()end
local al=Instance.new"Highlight"
al.Adornee=ah
al.FillColor=ai
al.OutlineColor=ai
al.FillTransparency=(aj and aj.FillTransparency)or C.HFillTransparency or 0.8
al.OutlineTransparency=(aj and aj.OutlineTransparency)or C.DisableOutline or 0
al.Parent=ah
return al
end

local ah="External_Protected_HL"
local ai={}

function createHighlight2(aj,ak)
if not aj or not aj.Parent then return end
if aj:GetAttribute"Username"==r.Name then return end

if ai[aj]then
local al=aj:FindFirstChild(ah)
if al then
al.FillColor=ak
al.OutlineColor=ak
return
end
end

local function apply()
for al,am in ipairs(aj:GetDescendants())do
if am:IsA"Highlight"and am.Name~=ah then
am:Destroy()
break
end
end

local al=aj:FindFirstChild(ah)
if not al then
al=Instance.new"Highlight"
al.Name=ah
al.Adornee=aj
al.Parent=aj
end

al.FillColor=ak
al.OutlineColor=ak
al.FillTransparency=C.HFillTransparency or 0.5
al.OutlineTransparency=C.DisableOutline or 0
al.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
end

apply()

ai[aj]=aj.ChildAdded:Connect(function(al)
if al:IsA"Highlight"and al.Name~=ah then
task.wait(3)
task.defer(function()
if al.Parent then al:Destroy()end
apply()
end)
end
end)
end


local aj
local ak
local al

local function highlightKillerSupport(am,an)
local ao=am:FindFirstChildOfClass"Humanoid"
local ap=am.Name:lower()
local aq=ao and not c:GetPlayerFromCharacter(am)
and(ap:find("pizzadelivery",1,true)
or ap:find("zombie",1,true)
or am:GetAttribute"Team"=="Killers")
if aq then
createHighlight2(am,C.EspKillerSupportColor)
return
end
if am:IsA"Folder"and string.sub(am.Name,-7)=="Shadows"then
local function applyShadow(ar)
if ar.Name=="Shadow"then
ar.Transparency=0
createHighlight2(ar,C.EspKillerSupportColor)
end
end
for ar,as in ipairs(am:GetChildren())do applyShadow(as)end
if an then am.ChildAdded:Connect(applyShadow)end
return
end
if string.sub(am.Name,-12)=="JohnDoeTrail"then
local ar=am:FindFirstChild"TrailESPModel"or Instance.new"Model"
ar.Name="TrailESPModel"
ar.Parent=am
for as,at in ipairs(am:GetChildren())do
if at:IsA"BasePart"then
at.Transparency=0
at.Parent=ar
end
end
createHighlight2(ar,C.EspKillerColor)
end
end

function killerEsp()
local am=z

if ak then ak:Disconnect()end
if al then al:Disconnect()end

if C.KillerEsp then
for an,ao in ipairs(am:GetChildren())do
createHighlight2(ao,C.EspKillerColor)
end

for an,ao in ipairs(B:GetChildren())do
highlightKillerSupport(ao,false)
end

ak=am.ChildAdded:Connect(function(an)
task.wait(0.5)
createHighlight2(an,C.EspKillerColor)
end)

al=B.ChildAdded:Connect(function(an)
task.wait(0.5)
highlightKillerSupport(an,true)
end)
else
for an,ao in ipairs(am:GetChildren())do
if ai[ao]then ai[ao]:Disconnect();ai[ao]=nil end
local ap=ao:FindFirstChild(ah)or ao:FindFirstChild"Highlight"
if ap then ap:Destroy()end
end

for an,ao in ipairs(B:GetDescendants())do
if ao.Name==ah then
ao:Destroy()
end
if ao.Name=="Shadow"then
ao.Transparency=1
end
end

for an,ao in ipairs(B:GetChildren())do
if string.sub(ao.Name,-12)=="JohnDoeTrail"then
local ap=ao:FindFirstChild"TrailESPModel"
if ap then
for aq,ar in ipairs(ap:GetChildren())do
if ar:IsA"BasePart"then
ar.Transparency=1
ar.Parent=ao
end
end
ap:Destroy()
end

for aq,ar in ipairs(ao:GetChildren())do
if ar:IsA"BasePart"then
ar.Transparency=1
end
end
end
end
end
end

function killerEspColorUpdate()
if C.KillerEsp then
local am=b.Players
local an=am.Killers

for ao,ap in pairs(an:GetDescendants())do
if ap.ClassName=="Highlight"and ap.Name==ah then
ap.FillColor=C.EspKillerColor
ap.OutlineColor=C.EspKillerColor
end
end
end
end

function killerSupportsEspColorUpdate()
if C.KillerEsp then

for am,an in pairs(B:GetDescendants())do
if an.ClassName=="Highlight"and an.Name==ah then
an.FillColor=C.EspKillerSupportColor
an.OutlineColor=C.EspKillerSupportColor
end
end
end
end

function survivorsEsp()
local am=workspace:WaitForChild"Players"
local an=am:WaitForChild"Survivors"

if aj then aj:Disconnect()end

if C.SurvivorsEsp then
for ao,ap in ipairs(an:GetChildren())do
createHighlight2(ap,C.EspSurvivorsColor)
end

aj=an.ChildAdded:Connect(function(ao)
task.wait(0.5)
createHighlight2(ao,C.EspSurvivorsColor)
end)
else
for ao,ap in ipairs(an:GetChildren())do
if ai[ap]then
ai[ap]:Disconnect()
ai[ap]=nil
end
local aq=ap:FindFirstChild(ah)
if aq then aq:Destroy()end
end
end
end

function survivorsEspColorUpdate()
if C.SurvivorsEsp then
local am=b.Players
local an=am.Survivors

for ao,ap in pairs(an:GetDescendants())do
if ap.ClassName=="Highlight"and ap.Name==ah then
ap.FillColor=C.EspSurvivorsColor
ap.OutlineColor=C.EspSurvivorsColor
end
end
end
end

ag:AddSection"Jane Doe Quest"

local am=false
local an=Color3.fromRGB(0,255,255)
local ao={}
local ap
local aq

local function createDrawingText(ar)
local as=o.textTag()
as.Visible=false
as.Center=true
as.Outline=true
as.Font=2
as.Size=C.EspTextSize or 14
as.Color=an
as.Text=ar
return as
end

local function clearAllESP()
for ar,as in pairs(ao)do
as:Remove()
end
ao={}
end

local function trackObject(ar)
if ar.Name=="Model"and ar:IsA"MeshPart"then
if not ao[ar]then
local as=false

for at,au in ipairs(ar:GetChildren())do
if au:IsA"Sound"and au.SoundId=="rbxassetid://9112795583"then
as=true
break
end
end

if as then
ao[ar]=createDrawingText"📁 FOLDER"
else
ao[ar]=createDrawingText"💍 RING"
end
end
end
end

local function updateLoop()

for ar,as in pairs(ao)do
if ar and ar.Parent then
local at,au=t:WorldToViewportPoint(ar.Position)

if au then
as.Position=Vector2.new(at.X,at.Y)
as.Visible=true
as.Color=an
else
as.Visible=false
end
else
as:Remove()
ao[ar]=nil
end
end
end

local function setESPState(ar)
am=ar

if am then
clearAllESP()

for as,at in pairs(workspace:GetChildren())do
trackObject(at)
end

if not ap then
ap=workspace.ChildAdded:Connect(function(as)
task.wait(0.2)
trackObject(as)
end)
end

if not aq then
aq=f.RenderStepped:Connect(updateLoop)
end
else
if ap then ap:Disconnect()ap=nil end
if aq then aq:Disconnect()aq=nil end
clearAllESP()
end
end

ag:AddToggle{
Name='Folder and ring esp',
Callback=function(ar)
setESPState(ar)
end
}

ag:AddSection"Players"

ag:AddToggle{
Name='Killer esp',
Callback=function(ar)
C.KillerEsp=ar
killerEsp()
end
}

ag:AddToggle{
Name='Survivors esp',
Callback=function(ar)
C.SurvivorsEsp=ar
survivorsEsp()
end
}

local ar=(gethui and gethui)or function()return e end



function o.findOrCreateGui(as,at)
local au=ar()
local av=au:FindFirstChild(as)
if av then return av end
local aw=Instance.new(at)
aw.Name=as
aw.Parent=au
return aw
end

local as=false
local at={}
local au={}

local av
local aw
local ax={}

local ay
local az

local aA=0.5
local aB=100
local aC=0.5
local aD=100
local aE="rbxassetid://136252471123500"
local aF="rbxassetid://115946474977409"
local aG="rbxassetid://130480436367274"
local aH={MinStamina=0,MaxStamina=100,SprintSpeed=26,StaminaLoss=10,StaminaGain=20,PenaltyTime=2.0}

local L={PC=
"rbxassetid://135066638879377",Mobile=
"rbxassetid://89227325753198",Console=
"rbxassetid://118447973769044",Unknown=
"rbxassetid://89227325753198"
}

local M={c00lkidd=
{{Name="Punch",Anim="Attack"},{Name="CorruptNature",Anim="CorruptNature"},{Name="WalkspeedOverride",Anim="WalkspeedOverrideStart"},{Name="PizzaDelivery",Anim="SummonPizzaDelivery"}},Sixer=
{{Name="Carving Slash",Anim="Slash.Slash"},{Name="DemonicPursuit",Anim="DemonicPursuitStart"},{Name="InfernalCry",Anim="Cry"},{Name="BloodHunt",Anim="BloodHuntActivate"}},Nosferatu=
{{Name="Slash",Anim="Slash"},{Name="Uppercut",Anim="Uppercut"},{Name="Spire",Anim="SpireStart"},{Name="Bats",Anim="BatsThrow"},{Name="Ascent",Anim="Ascent"}},Slasher=
{{Name="Slash",Anim="Slash"},{Name="Behead",Anim="Behead"},{Name="GashingWound",Anim="GashingWoundStart"},{Name="RagingPace",Anim="EnragedStart"}},JohnDoe=
{{Name="Slash",Anim="Slash"},{Name="CorruptEnergy",Anim="CorruptEnergy"},{Name="DigitalFootprint",Anim="DigitalFootprint"}},Noli=
{{Name="Stab",Anim="Stab",CooldownKey="StabCooldown"},{Name="VoidRush",Anim="VoidRush.StartCharge",CooldownKey="VoidRushC00ldown"},{Name="Nova",Anim="NovaThrow",CooldownKey="NovaCooldown"},{Name="Observant",Anim="ObservantStart",CooldownKey="ObservantC00ldown"}},Noob=
{{Name="BloxyCola",Anim="Drinking1",CooldownKey="BloxyColaCooldown"},{Name="SlateskinPotion",Anim="Drinking2",CooldownKey="SlateskinPotionCooldown"},{Name="Ghostburger",Anim="Eating",CooldownKey="GhostburgerCooldown"}},Builderman=
{{Name="Sentry",Anim="ConstructStart",CooldownKey="SentryCooldown"},{Name="Dispenser",Anim="ConstructStart",CooldownKey="DispenserCooldown"}},
["007n7"]={{Name="Clone",CustomTrigger="Invisibility",CooldownKey="CloneCooldown"},{Name="c00lgui",Anim="c00lguiStart",CooldownKey="c00lguiCooldown"}},TwoTime=
{{Name="Dagger",Anim={"Stab","LungeStart"},CooldownKey="DaggerCooldown"},{Name="Crouch",CustomTrigger="Crouching"},{Name="Ritual",Anim="Ritual"}},JaneDoe=
{{Name="Crystal",Anim="CrystalThrow"},{Name="Axe",Anim="Axe"}},Taph=
{{Name="Tripwire",Anim="TripwirePlaceStart",CooldownKey="TripwireCooldown"},{Name="SubspaceTripmine",Anim="ThrowSubspace",CooldownKey="SubspaceTripmineCooldown"}},Dusekkar=
{{Name="SpawnProtection",Anim="StaffStartup",CooldownKey="SpawnProtectionCooldown"},{Name="PlasmaBeam",Anim="StaffShot",CooldownKey="PlasmaBeamCooldown"}},Veeronica=
{{Name="Sk8",Anim="Sk8Start",CooldownKey="Sk8CD"},{Name="Broadcast",Anim="BroadcastSwitch",AlwaysShow=true,CycleIcons=true}},Chance=
{{Name="CoinFlip",Anim={"FlipCoinHeads","FlipCoinTails"},CooldownKey="CoinFlipCooldown"},{Name="Shoot",Anim="AimGun",CooldownKey="ShootCooldown"},{Name="HatFix",Anim="HatFix",CooldownKey="HatFixCooldown"}},Azure=
{{Name="Slash",Anim="Slash"},{Name="Unravel",Anim="Unravel"},{Name="Sow",Anim="Sow"},{Name="Blossom",Anim="Blossom"},{Name="Pummeling",Anim="GolemSlash"},{Name="Blooming",Anim="GolemShockwave"},{Name="Burrowing",Anim="Burrowing"},{Name="Unearthing",Anim="Unearthing"}}
}

local N={
"rbxassetid://99218231350350",
"rbxassetid://115049033276951",
"rbxassetid://70948225384237"
}

local O={BloxyCola=
10,SlateskinPotion=
6,Ghostburger=
10
}

local function getConfig(P)
if not u then return nil end
local Q=u
for R,S in ipairs(P)do
if Q:FindFirstChild(S)then Q=Q[S]else return nil end
end
if Q:IsA"ModuleScript"then
local R,S=pcall(require,Q)
if R and type(S)=="table"then return S end
end
return nil
end

local function getAnimIdsFromConfig(P,Q,R)
if not P then return{}end
if type(Q)=="string"then Q={Q}end
local S={}

local function extractId(T)
if type(T)=="string"or type(T)=="number"then
return string.match(tostring(T),"%d+")
end
return nil
end

if R and P[R]then
local T=extractId(P[R])
if T then table.insert(S,T)end
end

if Q then
for T,U in ipairs(Q)do
if P[U]then
local V=extractId(P[U])
if V then table.insert(S,V)end
end

local V=string.split(U,".")
local W=P
for X,Y in ipairs(V)do
if type(W)=="table"then W=W[Y]else W=nil break end
end
local X=extractId(W)
if X then table.insert(S,X)end

if#V>1 then
local Y=V[#V]
if P[Y]then
local Z=extractId(P[Y])
if Z then table.insert(S,Z)end
end
end
end
end

if#S==0 then
local function scanDeep(T)
for U,V in pairs(T)do
if type(V)=="table"then scanDeep(V)else
local W=extractId(V)
if W then
local X=tostring(U):lower()
local Y=false
if R and X:find(R:lower(),1,true)then Y=true end
if Q then
for Z,_ in ipairs(Q)do
if X:find(_:lower(),1,true)or _:lower():find(X,1,true)then
Y=true
break
end
end
end
if Y then table.insert(S,W)end
end
end
end
end
pcall(scanDeep,P)
end
return S
end

local function GetPlayerAbilities(P)
local Q=P:GetAttribute"CharacterName"or P.Name
local R=P:GetAttribute"SkinName"or""

local S=P.Parent and P.Parent.Name=="Killers"and"Killers"or"Survivors"
local T=getConfig{S,Q,"Config"}
local U=getConfig{S,Q,"Behavior"}
local V=R~=""and getConfig{"Skins",S,Q,R,"Config"}or nil
local W={}

if U and U.Abilities then
local X=M[Q]

if X then
for Y,Z in ipairs(X)do
local _=Z.Name
local aI=U.Abilities[_]
if aI then
local aJ=aI.Icon or""
if _=="Broadcast"and Q=="Veeronica"then aJ=N[1]end

local aK
local aL={}

if typeof(aI.Cooldown)=="number"then
aK=aI.Cooldown
elseif Z.CooldownKey and T then
aK=T[Z.CooldownKey]
elseif T then
aK=T[_.."Cooldown"]
end

if Z.Anim then
local aM=Z.Anim
if V and V.Animations then aL=getAnimIdsFromConfig(V.Animations,aM,_)end
if(#aL==0)and T and T.Animations then aL=getAnimIdsFromConfig(T.Animations,aM,_)end
end

local aM
if Q=="Slasher"and _=="RagingPace"then
aM="IsEnraged"
elseif Q=="Veeronica"and _=="Sk8"then
aM="IsSkating"
elseif Q=="Noob"and O[_]then
aM=_.."Active"
elseif Q=="TwoTime"and _=="Crouch"then
aM="IsCrouching"
end

if(#aL>0)or Z.CustomTrigger then
W[_]={
AnimIds=aL,
Cooldown=aK or 0,
Icon=aJ,
AlwaysShow=Z.AlwaysShow or false,
CycleIcons=Z.CycleIcons or false,
CustomTrigger=Z.CustomTrigger,
LayoutOrder=Y,
ActiveCondition=aM
}
end
end
end
else
local aI=0
for aJ,aK in pairs(U.Abilities)do
aI=aI+1
local aL=aK.LayoutOrder or aI
local aM=aK.Icon or""
local Y=(typeof(aK.Cooldown)=="number"and aK.Cooldown)or(T and T[aJ.."Cooldown"])or 0
local Z={}

if V and V.Animations then Z=getAnimIdsFromConfig(V.Animations,nil,aJ)end
if(#Z==0)and T and T.Animations then Z=getAnimIdsFromConfig(T.Animations,nil,aJ)end

if#Z>0 then
W[aJ]={
AnimIds=Z,
Cooldown=Y,
Icon=aM,
AlwaysShow=false,
CycleIcons=false,
LayoutOrder=aL,
ActiveCondition=nil
}
end
end
end
end

if next(W)==nil and T and T.Animations then
local aI=0
for aJ,aK in pairs(T.Animations)do
local aL=T[aJ.."Cooldown"]
if aL then
local aM={}
if V and V.Animations then aM=getAnimIdsFromConfig(V.Animations,nil,aJ)end
if#aM==0 then aM=getAnimIdsFromConfig(T.Animations,nil,aJ)end

if#aM>0 then
aI=aI+1
W[aJ]={
AnimIds=aM,
Cooldown=aL,
Icon="",
AlwaysShow=false,
CycleIcons=false,
LayoutOrder=aI,
ActiveCondition=nil
}
end
end
end
end

return W
end

local function isPlayerGolem(aI,aJ)
if aI:GetAttribute"FootstepOverride"=="GolemFootsteps"then
return true
end

if aJ and aJ.AbilityState and aJ.AbilityState.Animator then
for aK,aL in ipairs(aJ.AbilityState.Animator:GetPlayingAnimationTracks())do
if aL.Animation and aL.Animation.AnimationId then
local aM=tostring(aL.Animation.AnimationId):lower()
if aM:find"golem"then
return true
end
end
end
end

return false
end

local function getStaminaStats(aI,aJ)
if isPlayerGolem(aI,aJ)then
return{MaxStamina=50,StaminaGain=20,StaminaLoss=10,MinStamina=0,PenaltyTime=2.0}
end

local aK=aI.Parent and aI.Parent.Name=="Survivors"and"Survivors"or"Killers"
local aL=aI.Name

if aK=="Survivors"then
return aH
else
local aM=getConfig{"Killers",aL,"Config"}
if aM then
return{MaxStamina=aM.MaxStamina or 100,StaminaGain=aM.StaminaGain or 20,StaminaLoss=aM.StaminaLoss or 10,MinStamina=0,PenaltyTime=2.0}
else
return aH
end
end
end

local function getRunAnimationForPlayer(aI,aJ,aK)
local aL=aI.Parent and aI.Parent.Name=="Survivors"and"Survivors"or"Killers"
local aM=aI.Name
local P=aI:GetAttribute"SkinName"or""
local Q=aK and"GolemRun"or(aJ and"InjuredRun"or"Run")

if P~=""then
local R=getConfig{"Skins",aL,aM,P,"Config"}
if R and R.Animations and R.Animations[Q]then return R.Animations[Q]end
end

local R=getConfig{aL,aM,"Config"}
if R and R.Animations and R.Animations[Q]then return R.Animations[Q]end

if aK then
return aG
end

if aJ then
local S=getConfig{aL,aM,"Config"}
if S and S.Animations and S.Animations.Run then return S.Animations.Run end
end

return aJ and aF or aE
end

local function isRunningAnimationPlaying(aI,aJ)
if not aI then return false end
for aK,aL in ipairs(aI:GetPlayingAnimationTracks())do
if aL.Animation and aL.Animation.AnimationId then
local aM=string.match(tostring(aL.Animation.AnimationId),"%d+")
if aJ and aM==aJ and aL.WeightCurrent>0.45 then
return true
end
end
end
return false
end

local function getPlayerHealthPercent(aI)
if aI and aI.MaxHealth>0 then return aI.Health/aI.MaxHealth end
return 1
end

local function isSurvivorNearby(aI)
for aJ,aK in pairs(au)do
if aK.Type=="Survivor"and aJ.Parent then
local aL=aJ:FindFirstChild"HumanoidRootPart"
if aL and(aL.Position-aI).Magnitude<=aD then return true end
end
end
return false
end

local function matchAbility(aI,aJ)
if not aI.AnimIds then return false end
for aK,aL in ipairs(aI.AnimIds)do if aL==aJ then return true end end
return false
end

local function CycleBroadcastIcon(aI)
local aJ=os.clock()
if aI.LastCycleTime and(aJ-aI.LastCycleTime)<0.5 then return end
aI.LastCycleTime=aJ

aI.BroadcastChannelIndex=(aI.BroadcastChannelIndex%3)+1
local aK=N[aI.BroadcastChannelIndex]

if aK then
aI.Abilities.Broadcast.Icon=aK
local aL=aI.Frames.Broadcast
if aL then
local aM=aL:FindFirstChild("ImageLabel",true)
if aM and aM:IsA"ImageLabel"then aM.Image=aK end
end
end
end

local function GetOrCreateBillboard(aI,aJ)
local aK=aI.Name.."_"..aI:GetDebugId()
local aL=az:FindFirstChild(aK)
local aM,P

if not aL then
aL=Instance.new"BillboardGui"
aL.Name=aK
aL.Size=UDim2.new(0,250,0,60)
aL.StudsOffsetWorldSpace=Vector3.new(0,4.5,0)
aL.AlwaysOnTop=true

aM=Instance.new"Frame"
aM.Name="MainContainer"
aM.Size=UDim2.new(1,0,1,0)
aM.BackgroundTransparency=1
aM.AnchorPoint=Vector2.new(0.5,0.5)
aM.Position=UDim2.new(0.5,0,0.5,0)
aM.Parent=aL

P=Instance.new"UIScale"
P.Name="DistanceScale"
P.Parent=aM

local Q=Instance.new"UIListLayout"
Q.Parent=aM
Q.FillDirection=Enum.FillDirection.Horizontal
Q.HorizontalAlignment=Enum.HorizontalAlignment.Center
Q.VerticalAlignment=Enum.VerticalAlignment.Center
Q.SortOrder=Enum.SortOrder.LayoutOrder
Q.Padding=UDim.new(0,4)

aL.Parent=az
end

if aL then
aL.Adornee=aJ
end

if aL and not aM then
aM=aL:FindFirstChild"MainContainer"
P=aM and aM:FindFirstChild"DistanceScale"
end

return{Gui=aL,MainContainer=aM,DistanceScale=P}
end

local function createAbilityFrame(aI,aJ,aK)
local aL=aI.BillboardCache
if not aL or not aL.MainContainer then return nil end

local aM=Instance.new"Frame"
aM.Name=aJ
aM.Size=UDim2.new(0,42,0,55)
aM.BackgroundTransparency=1
aM.BorderSizePixel=0
aM.LayoutOrder=aK.LayoutOrder
aM.Parent=aL.MainContainer

local P=Instance.new"TextLabel"
P.Size=UDim2.new(1,0,0,12)
P.BackgroundTransparency=1
P.TextColor3=Color3.fromRGB(255,170,0)
P.TextScaled=true
P.TextStrokeTransparency=0.1
P.Font=Enum.Font.GothamBold
P.Text=aJ
P.Parent=aM

local Q=Instance.new"UITextSizeConstraint"
Q.MaxTextSize=10
Q.MinTextSize=7
Q.Parent=P

local R=Instance.new"Frame"
R.Name="IconFrame"
R.Size=UDim2.new(0,36,0,36)
R.Position=UDim2.new(0.5,-18,0,14)
R.BackgroundColor3=Color3.fromRGB(30,30,30)
R.BackgroundTransparency=0.3
R.BorderSizePixel=0
R.Parent=aM

local S=Instance.new"UICorner"
S.CornerRadius=UDim.new(0,6)
S.Parent=R

local T=Instance.new"ImageLabel"
T.Name="ImageLabel"
T.Size=UDim2.new(1,-2,1,-2)
T.Position=UDim2.new(0,1,0,1)
T.BackgroundTransparency=1
T.Image=aK.Icon or""
T.Parent=R

local U=Instance.new"TextLabel"
U.Name="Timer"
U.Size=UDim2.new(1,0,0,15)
U.Position=UDim2.new(0,0,1,-13)
U.BackgroundTransparency=1
U.TextColor3=Color3.new(1,1,1)
U.TextSize=13
U.TextStrokeTransparency=0
U.TextStrokeColor3=Color3.new(0,0,0)
U.Font=Enum.Font.GothamBlack
U.TextXAlignment=Enum.TextXAlignment.Center
U.TextYAlignment=Enum.TextYAlignment.Center
U.Text=""
U.Parent=aM

aI.Frames[aJ]=aM
aI.TimersUI[aJ]=U
aI.IconLabels[aJ]=T

return aM
end

o.ThreatWarningToken=0
function o.showThreatWarning(aI,aJ,aK)
if not C.ThreatWarning then return end
local aL=r.Character and r.Character:FindFirstChild"HumanoidRootPart"
local aM=aL and aK and math.floor((aL.Position-aK.Position).Magnitude+0.5)
if aM and aM>120 then return end
o.ThreatWarningToken+=1 local P=
o.ThreatWarningToken
local Q=o.findOrCreateGui("CursedsakenThreatWarning","ScreenGui")
Q.ResetOnSpawn=false
Q.DisplayOrder=95
local R=Q:FindFirstChild"Warning"or Instance.new"TextLabel"
R.Name="Warning";R.AnchorPoint=Vector2.new(0.5,0);R.Position=UDim2.new(0.5,0,0.12,0)
R.Size=UDim2.fromOffset(430,46);R.BackgroundColor3=Color3.fromRGB(35,8,10)
R.BackgroundTransparency=0.12;R.BorderSizePixel=0;R.Font=Enum.Font.GothamBold
R.TextSize=18;R.TextColor3=Color3.fromRGB(255,90,95);R.TextStrokeTransparency=0
R.Text="DANGER • "..aI.." • "..aJ..(aM and(" • "..aM.."m")or"")
R.Parent=Q
if not R:FindFirstChildOfClass"UICorner"then Instance.new("UICorner",R).CornerRadius=UDim.new(0,8)end



Q:SetAttribute("ExpiresAt",os.clock()+1.5)

if not o.ThreatCleanupConnection then
o.ThreatCleanupConnection=f.Heartbeat:Connect(function()
local S=ar():FindFirstChild"CursedsakenThreatWarning"
if not S then return end
local T=S:GetAttribute"ExpiresAt"
if typeof(T)=="number"and os.clock()>=T then
S:Destroy()
end
end)
end
end

local function ProcessAnimationTrack(aI,aJ)
if not aJ.Animation or not aJ.Animation.AnimationId then return end
local aK=string.match(tostring(aJ.Animation.AnimationId),"%d+")
if not aK then return end

for aL,aM in pairs(aI.Abilities)do
if aM.AnimIds and#aM.AnimIds>0 and matchAbility(aM,aK)then
local P=aI.PlayerStateRef
if P and P.Type=="Killer"then
o.showThreatWarning(P.Name,aL,P.Root)
end
if not aI.Timers[aL]or aI.Timers[aL]<=0 then
aI.Timers[aL]=aM.Cooldown
if aM.CycleIcons then CycleBroadcastIcon(aI)end

local Q=aI.PlayerStateRef
if Q and Q.NoobEffects and aM.ActiveCondition and O[aL]then
Q.NoobEffects[aL]=tick()+O[aL]
Q[aM.ActiveCondition]=true
end
end
end
end

if aI.EnragedAnimIds and aI.EnragedAnimIds[aK]then
local aL=aI.PlayerStateRef
if aL then
aL.IsEnraged=true
aL.EnrageStartTime=tick()
end
end
if aI.Sk8StartAnimId and aK==aI.Sk8StartAnimId then
local aL=aI.PlayerStateRef
if aL then
aL.IsSkating=true
end
end
end

local function initPlayerState(aI,aJ,aK,aL)
local aM=isPlayerGolem(aI,nil)
local P=getStaminaStats(aI,nil)
local Q=aL and aL:WaitForChild("Animator",5)

local R=(aI.Parent and aI.Parent.Name=="Survivors")and"Survivor"or"Killer"
local S=getPlayerHealthPercent(aL)
local T=S<=0.5

local U=getRunAnimationForPlayer(aI,false,false)
local V=getRunAnimationForPlayer(aI,true,false)
local W=getRunAnimationForPlayer(aI,false,true)

local X=string.match(tostring(U or""),"%d+")
local Y=string.match(tostring(V or""),"%d+")
local Z=string.match(tostring(W or""),"%d+")

local _={
Name=aI.Name,
Type=R,
Root=aJ,
Stats=P,
CurrentStamina=P.MaxStamina,
TimeUntilRecovery=0,
IsSprinting=false,
StaminaPenaltyActive=false,
MovementState="IDLE",
CurrentSpeed=0,
DisplaySpeed=0,
LastPosition=aJ and aJ.Position or Vector3.zero,
LastUpdateTime=tick(),
LastSpeedUpdateTime=tick(),
TotalDistance=0,
SpeedSampleCount=0,
NormalRunAnimationIdStr=X,
InjuredRunAnimationIdStr=Y,
GolemRunAnimationIdStr=Z,
IsInjured=T,
LastHealthCheck=S,
AbilityState=nil,
Hum=aL,
IsStaminaFrozen=false,
IsEnraged=false,
EnragedAnimIds=nil,
EnrageStartTime=0,
IsSkating=false,
Sk8SkatingAnimId=nil,
IsCrouching=false,
NoobEffects={},
BloxyColaActive=false,
SlateskinPotionActive=false,
GhostburgerActive=false,
CrouchAttrListener=nil,
IsGolem=aM,
GolemGraceUntil=aM and tick()+3 or 0,
}

local aN
if aJ and Q then
local aO=GetPlayerAbilities(aI)
if aO then
local aP=GetOrCreateBillboard(aI,aJ)
aN={
Timers={},Abilities=aO,Animator=Q,Head=aK,
BillboardCache=aP,Frames={},TimersUI={},IconLabels={},
Connections={},
BroadcastChannelIndex=1,LastCycleTime=0,WasInvisible=false,
PlayerStateRef=_,
EnragedAnimIds=nil,
Sk8StartAnimId=nil,
Sk8SkatingAnimId=nil
}

for aQ,aR in pairs(aO)do
if aR.AlwaysShow then createAbilityFrame(aN,aQ,aR)end
end

table.insert(aN.Connections,Q.AnimationPlayed:Connect(function(aQ)ProcessAnimationTrack(aN,aQ)end))
for aQ,aR in ipairs(Q:GetPlayingAnimationTracks())do ProcessAnimationTrack(aN,aR)end

if aI.Name=="Slasher"then
local aQ={}
local aR=getConfig{"Killers","Slasher","Config"}
if aR and aR.Animations then
local aS={
"EnragedStart",
"EnragedIdle",
"EnragedWalk",
"EnragedRun",
"EnragedSlash",
"EnragedBehead",
}
for aT,aU in ipairs(aS)do
local aV=aR.Animations[aU]
if aV then
local aW=string.match(tostring(aV),"%d+")
if aW then
aQ[aW]=true
end
end
end
end
aN.EnragedAnimIds=aQ
end

if aI.Name=="Veeronica"then
local aQ=getConfig{"Survivors","Veeronica","Config"}
if aQ and aQ.Animations then
local aR=aQ.Animations.Sk8Skating
local aS=aQ.Animations.Sk8Start
if aR then
_.Sk8SkatingAnimId=string.match(tostring(aR),"%d+")
aN.Sk8SkatingAnimId=_.Sk8SkatingAnimId
end
if aS then
aN.Sk8StartAnimId=string.match(tostring(aS),"%d+")
end
end
end

if aI.Name=="TwoTime"then
local function updateCrouch()
local aQ=aI:GetAttribute"Crouching"
_.IsCrouching=aQ==true
end
updateCrouch()
_.CrouchAttrListener=aI:GetAttributeChangedSignal"Crouching":Connect(updateCrouch)
end
end
end

_.AbilityState=aN
au[aI]=_
end

local function updatePlayerState(aI,aJ,aK)
if not aI or not aI.Parent then return end
local aL=aI:FindFirstChild"HumanoidRootPart"
if not aL then return end
if aK<=0 then aK=1.6666666666666665E-2 end







local aM=aI:GetAttribute"FootstepOverride"
local aN=isPlayerGolem(aI,aJ)
local aO=aM=="GolemFootsteps"or aN
local aP=aM~=nil and aM~="GolemFootsteps"
local aQ=tick()
if aO then
aJ.GolemGraceUntil=aQ+3
end
if not aJ.IsGolem then
if aO then
aJ.IsGolem=true
aJ.Stats=getStaminaStats(aI,aJ)
aJ.CurrentStamina=aJ.Stats.MaxStamina
aJ.TimeUntilRecovery=0
end
elseif not aO and(aP or aQ>=(aJ.GolemGraceUntil or 0))then
aJ.IsGolem=false
aJ.Stats=getStaminaStats(aI,aJ)
aJ.CurrentStamina=aJ.Stats.MaxStamina
aJ.TimeUntilRecovery=0
end
local aR=aJ.IsGolem

aJ.IsStaminaFrozen=false
if aR and aJ.AbilityState and aJ.AbilityState.Animator then
for aS,aT in ipairs(aJ.AbilityState.Animator:GetPlayingAnimationTracks())do
local aU=aT.Animation and aT.Animation.Name or""
if aU:match"GolemShockwave"or aU:match"Blooming"then
aJ.IsStaminaFrozen=true
break
end
end
end

local aS=getPlayerHealthPercent(aJ.Hum)
if math.abs(aJ.LastHealthCheck-aS)>=0.05 then
aJ.IsInjured=aS<=0.5
aJ.LastHealthCheck=aS
end

local aT
if aR then
aT=aJ.GolemRunAnimationIdStr
else
aT=aJ.IsInjured and aJ.InjuredRunAnimationIdStr or aJ.NormalRunAnimationIdStr
end

local aU=aL.Position
local aV=(Vector3.new(aU.X,0,aU.Z)-Vector3.new(aJ.LastPosition.X,0,aJ.LastPosition.Z)).Magnitude
local aW=aV/aK

if aW>aB then aW=aJ.CurrentSpeed end
aJ.CurrentSpeed=(aJ.CurrentSpeed*(1-aA))+(aW*aA)
aJ.LastPosition=aU

local P=tick()
aJ.TotalDistance=aJ.TotalDistance+aV
aJ.SpeedSampleCount=aJ.SpeedSampleCount+1

if P-aJ.LastSpeedUpdateTime>=aC then
local Q=aJ.TotalDistance/(P-aJ.LastSpeedUpdateTime)
aJ.DisplaySpeed=math.min(Q,aB)
aJ.LastSpeedUpdateTime=P
aJ.TotalDistance=0
aJ.SpeedSampleCount=0
end

local Q=aJ.CurrentSpeed>0.4
local R=false
if aJ.AbilityState and aJ.AbilityState.Animator then
R=isRunningAnimationPlaying(aJ.AbilityState.Animator,aT)
end

local S=false
if aJ.Sk8SkatingAnimId and aJ.AbilityState and aJ.AbilityState.Animator then
S=isRunningAnimationPlaying(aJ.AbilityState.Animator,aJ.Sk8SkatingAnimId)
end
aJ.IsSkating=S

local T=S
local U=1
local V=1

if S then
U=0
V=1.35
end

local W=T or(R and Q)

if aJ.Type=="Killer"and W and not isSurvivorNearby(aU)then W=false end

if aJ.IsEnraged and aJ.Name=="Slasher"then
local X=false
if aJ.AbilityState and aJ.AbilityState.EnragedAnimIds then
for Y,Z in ipairs(aJ.AbilityState.Animator:GetPlayingAnimationTracks())do
if Z.Animation and Z.Animation.AnimationId then
local _=string.match(tostring(Z.Animation.AnimationId),"%d+")
if _ and aJ.AbilityState.EnragedAnimIds[_]then
X=true
break
end
end
end
end
if not X then
aJ.IsEnraged=false
end
end

local X=aJ.Stats.MaxStamina
if aJ.IsEnraged and aJ.Name=="Slasher"then
local Y=tick()-(aJ.EnrageStartTime or tick())
local Z=math.clamp(Y/6.5,0,1)
local _=70
X=aJ.Stats.MaxStamina+(_-aJ.Stats.MaxStamina)*Z
end

if aJ.NoobEffects then
local Y=tick()
aJ.BloxyColaActive=(aJ.NoobEffects.BloxyCola and Y<aJ.NoobEffects.BloxyCola)or false
aJ.SlateskinPotionActive=(aJ.NoobEffects.SlateskinPotion and Y<aJ.NoobEffects.SlateskinPotion)or false
aJ.GhostburgerActive=(aJ.NoobEffects.Ghostburger and Y<aJ.NoobEffects.Ghostburger)or false
end

if W then
aJ.IsSprinting=true
aJ.MovementState=aJ.IsInjured and"INJURED_RUN"or"RUN"

if not aJ.IsStaminaFrozen then
aJ.TimeUntilRecovery=math.clamp(aJ.TimeUntilRecovery+(aK*0.05),0.2,3)
aJ.CurrentStamina=math.clamp(aJ.CurrentStamina-(aJ.Stats.StaminaLoss*V*aK),aJ.Stats.MinStamina,X)
if aJ.CurrentStamina<=aJ.Stats.MinStamina then
aJ.IsSprinting=false;aJ.StaminaPenaltyActive=true;aJ.TimeUntilRecovery=aJ.Stats.PenaltyTime
end
end
else
if aJ.IsSprinting==true then aJ.TimeUntilRecovery=math.max(aJ.TimeUntilRecovery,0.11)end
aJ.IsSprinting=false
aJ.MovementState=(aJ.CurrentSpeed>2)and"WALK"or"IDLE"

if not aJ.IsStaminaFrozen then
aJ.TimeUntilRecovery=math.clamp(aJ.TimeUntilRecovery-aK,0,3)
if aJ.StaminaPenaltyActive then
if aJ.TimeUntilRecovery<=0 then aJ.StaminaPenaltyActive=false end
else
if aJ.TimeUntilRecovery<=0 then aJ.CurrentStamina=math.clamp(aJ.CurrentStamina+(aJ.Stats.StaminaGain*U*aK),aJ.Stats.MinStamina,X)end
end
end
end

aJ.CurrentStamina=math.min(aJ.CurrentStamina,X)
end



o.ItemIcons=o.ItemIcons or(function()
local aI={}
for aJ,aK in ipairs{"BloxyCola","Medkit"}do
local aL,aM=pcall(function()
return require(d.Assets.Items[aK].Config)
end)
if aL and type(aM)=="table"and type(aM.Icon)=="string"then
aI[aK]=aM.Icon
end
end
return aI
end)()

function CreatePlayerTagDrawing(aI,aJ,aK,aL)
if at[aI]then RemovePlayerTagDrawing(aI)end
if aI:GetAttribute"Username"==r.Name then return end

local function createText(aM,aN)
local aO=o.textTag()
aO.Visible=false;aO.Center=true;aO.Outline=true;aO.Font=2;aO.Size=aM;aO.Color=aN;aO.Text=""
return aO
end

local aM=C.EspTextSize or 14
local aN=math.max(8,aM-1)

local aO=c:GetPlayerFromCharacter(aI)
local aP

if ay then
aP=Instance.new"Frame"
aP.Size=UDim2.new(0,24,0,24)
aP.BackgroundTransparency=1
aP.Visible=false
aP.Parent=ay
local aQ=Instance.new"ImageLabel"
aQ.Size=UDim2.new(1,0,1,0)
aQ.BackgroundTransparency=1
local aR=aO and aO:GetAttribute"Device"or"Unknown"
aQ.Image=L[aR]or L.Unknown
aQ.Parent=aP
end

local aQ
local aR,aS
if ay then
aQ=Instance.new"Frame"
aQ.Size=UDim2.new(0,64,0,26)
aQ.BackgroundTransparency=1
aQ.Visible=false
aQ.Parent=ay

local function makeItemIcon(aT)
local aU=Instance.new"ImageLabel"
aU.Size=UDim2.new(0,26,0,26)
aU.BackgroundTransparency=1
aU.Image=aT or""
aU.Visible=false
aU.Parent=aQ
return aU
end

aR=makeItemIcon(o.ItemIcons.BloxyCola)
aS=makeItemIcon(o.ItemIcons.Medkit)
end

at[aI]={
MainText=createText(aM,aJ),
SubText=createText(aN,Color3.new(1,1,1)),
DeviceGuiFrame=aP,
ItemsFrame=aQ,
ColaIcon=aR,
MedkitIcon=aS,
HRP=aK,
Hum=aL,
RealNamePlr=aO,
RealName=aO and aO.Name or aI.Name,
CharName=aI.Name,

_lastMainText="",
_lastSubText="",
_lastMainPos=Vector2.zero,
_lastSubPos=Vector2.zero,
_lastSubColor=Color3.new(1,1,1),
_wasStunned=false,
_stunEndsAt=0,
_hasCola=false,
_hasMedkit=false
}
end

function RemovePlayerTagDrawing(aI)
if at[aI]then
local aJ=at[aI]
aJ.MainText:Remove()
aJ.SubText:Remove()
if aJ.DeviceGuiFrame then aJ.DeviceGuiFrame:Destroy()end
if aJ.ItemsFrame then aJ.ItemsFrame:Destroy()end
at[aI]=nil
end

local aJ=au[aI]
if aJ then
if aJ.CrouchAttrListener then
aJ.CrouchAttrListener:Disconnect()
end
if aJ.AbilityState then
local aK=aJ.AbilityState
if aK.Connections then for aL,aM in ipairs(aK.Connections)do aM:Disconnect()end end
if aK.BillboardCache and aK.BillboardCache.Gui then aK.BillboardCache.Gui:Destroy()end
end
end

au[aI]=nil
end

local aI=function()
local aI=C.TagsOptions or{}
if C.PlayersTagsEsp and(aI.Stamina or aI.Velocity or aI.Abilities)then
if not av then
av=f.Heartbeat:Connect(function(aJ)
for aK,aL in pairs(au)do pcall(updatePlayerState,aK,aL,aJ)end
end)
end
else
if av then av:Disconnect();av=nil end
end
end

local aJ={}
o.StunDurations=o.StunDurations or{Default=3,TwoTime=2}
pcall(function()
o.StunDurations.Shedletsky=tonumber(require(d.Assets.Survivors.Shedletsky.Config).SlashStunTime)or 3
o.StunDurations.Guest1337=tonumber(require(d.Assets.Survivors.Guest1337.Config).ParryStunTime)or 2
end)

local function getPlayerStunDuration(aK)
local aL=o.StunDurations.Default
local aM=aK:GetAttribute"RecentAttacker"
local aN=aM and c:FindFirstChild(tostring(aM))
local aO=aN and aN.Character
local aP=aO and aO.Name
if aP=="Shedletsky"then
aL=o.StunDurations.Shedletsky or 3
elseif aP=="Guest1337"then
aL=o.StunDurations.Guest1337 or 2
elseif aP=="TwoTime"then
aL=o.StunDurations.TwoTime or 2
end
if aK.Name=="Sixer"then aL*=0.75 end
return aL
end

local aK=function(aK)

if type(aK)~="number"then aK=1.6666666666666665E-2 end

local aL=C.TagsOptions or{}
local aM=aL.Abilities==true

if not C.PlayersTagsEsp then
for aN,aO in pairs(at)do
if aO.MainText.Visible then aO.MainText.Visible=false end
if aO.SubText.Visible then aO.SubText.Visible=false end
if aO.DeviceGuiFrame and aO.DeviceGuiFrame.Visible then aO.DeviceGuiFrame.Visible=false end
if aO.ItemsFrame and aO.ItemsFrame.Visible then aO.ItemsFrame.Visible=false end

local aP=au[aN]
if aP and aP.AbilityState and aP.AbilityState.BillboardCache and aP.AbilityState.BillboardCache.Gui then
if aP.AbilityState.BillboardCache.Gui.Enabled then
aP.AbilityState.BillboardCache.Gui.Enabled=false
end
end
end
return
end

local aN=workspace.CurrentCamera
local aO
if r.Character then
local aP=r.Character:FindFirstChild"HumanoidRootPart"
if aP then aO=aP.Position end
end

for aP,aQ in pairs(at)do
local aR=aQ.HRP
local aS=aQ.Hum
local aT=au[aP]

if not aP or not aP.Parent then
RemovePlayerTagDrawing(aP)
continue
end

if not aR or not aR.Parent or not aS or not aS.Parent then
local aU=aP:FindFirstChild"HumanoidRootPart"
local aV=aP:FindFirstChild"Humanoid"
local aW=aP:FindFirstChild"Head"

if aU and aV and aW then
local P=(aP.Parent.Name=="Killers")and C.EspKillerColor or C.EspSurvivorsColor
CreatePlayerTagDrawing(aP,P,aU,aV)
initPlayerState(aP,aU,aW,aV)
else
if aQ.MainText.Visible then aQ.MainText.Visible=false end
if aQ.SubText.Visible then aQ.SubText.Visible=false end
if aQ.DeviceGuiFrame and aQ.DeviceGuiFrame.Visible then aQ.DeviceGuiFrame.Visible=false end
if aQ.ItemsFrame and aQ.ItemsFrame.Visible then aQ.ItemsFrame.Visible=false end
if aT and aT.AbilityState and aT.AbilityState.BillboardCache and aT.AbilityState.BillboardCache.Gui then
aT.AbilityState.BillboardCache.Gui.Enabled=false
end
end
continue
end

if not aQ.RealNamePlr then
local aU=c:GetPlayerFromCharacter(aP)
if aU then
aQ.RealNamePlr=aU
aQ.RealName=aU.Name
if aQ.DeviceGuiFrame then
local aV=aQ.DeviceGuiFrame:FindFirstChild"ImageLabel"
if aV then
local aW=aU:GetAttribute"Device"or"Unknown"
aV.Image=L[aW]or L.Unknown
end
end
end
end

local aU=aR.Position

if aT and aT.AbilityState then
local aV=aT.AbilityState
local aW=aV.BillboardCache.Gui

if not aV.Animator or not aV.Animator.Parent then
local P=aS:FindFirstChild"Animator"
if P then
aV.Animator=P
if aV.Connections then
for Q,R in ipairs(aV.Connections)do R:Disconnect()end
end
aV.Connections={}
table.insert(aV.Connections,P.AnimationPlayed:Connect(function(Q)ProcessAnimationTrack(aV,Q)end))
end
end

if aW then aW.Enabled=aM end

if aO and aM then
local P=(aO-aU).Magnitude
local Q=(P>400)and 1.0 or math.clamp(1-(P-20)/80,0.5,1.0)

if aV.BillboardCache and aV.BillboardCache.DistanceScale then
aV.BillboardCache.DistanceScale.Scale=Q
end
end

if aM and aS.Health>0 then
local P=aV.Head and(aV.Head.Transparency>=0.5)or false
if P and not aV.WasInvisible then
for Q,R in pairs(aV.Abilities)do
if R.CustomTrigger=="Invisibility"and(not aV.Timers[Q]or aV.Timers[Q]<=0)then
aV.Timers[Q]=R.Cooldown
end
end
end
aV.WasInvisible=P

for Q,R in pairs(aV.Timers)do
if R>0 then
aV.Timers[Q]=R-aK
local S=aV.TimersUI[Q]
if not aV.Frames[Q]then createAbilityFrame(aV,Q,aV.Abilities[Q])end
if S then S.Text=string.format("%.1f",aV.Timers[Q])end
else
local S=aV.Abilities[Q]
if not S or not S.AlwaysShow then
aV.Timers[Q]=nil
if aV.Frames[Q]then
aV.Frames[Q]:Destroy()
aV.Frames[Q]=nil
aV.TimersUI[Q]=nil
aV.IconLabels[Q]=nil
end
else
aV.Timers[Q]=nil
if aV.TimersUI[Q]then aV.TimersUI[Q].Text=""end
end
end
end

for Q,R in pairs(aV.Abilities)do
if R.AlwaysShow and not aV.Frames[Q]then
createAbilityFrame(aV,Q,R)
end
end

for Q,R in pairs(aV.Abilities)do
local S=aV.IconLabels[Q]
if S and R.ActiveCondition then
local T=aT[R.ActiveCondition]
S.ImageColor3=T and Color3.fromRGB(255,255,0)or Color3.new(1,1,1)
end
end
end
end

local aV=aU+Vector3.new(0,3,0)
local aW,P=aN:WorldToViewportPoint(aV)

if P then
local Q=aU-Vector3.new(0,3.5,0)
local R,S=aN:WorldToViewportPoint(Q)

local T=""
if aL.Name then T=aQ.RealName end
if aL.Role and aQ.CharName~=aQ.RealName then
T=T~=""and(T.." | "..aQ.CharName)or aQ.CharName
end

if T~=""then
if aQ._lastMainText~=T then
aQ.MainText.Text=T
aQ._lastMainText=T
end

local U=Vector2.new(aW.X,aW.Y)
if(aQ._lastMainPos-U).Magnitude>0.5 then
aQ.MainText.Position=U
aQ._lastMainPos=U
end

if not aQ.MainText.Visible then
aQ.MainText.Visible=true
aQ.MainText.Color=(aP.Parent.Name=="Killers")and C.EspKillerColor or C.EspSurvivorsColor
end
else
if aQ.MainText.Visible then aQ.MainText.Visible=false end
end

if aQ.DeviceGuiFrame then
if aL.Device then
aQ.DeviceGuiFrame.Position=UDim2.new(0,aW.X-12,0,aW.Y-85)
if not aQ.DeviceGuiFrame.Visible then aQ.DeviceGuiFrame.Visible=true end
else
if aQ.DeviceGuiFrame.Visible then aQ.DeviceGuiFrame.Visible=false end
end
end

if S then
table.clear(aJ)
local U=""
local V=false
local W=aP:GetAttribute"Stunned"
local X=aL.Stunned==true and(W==true
or(type(W)=="number"and W>0))

if X then
if not aQ._wasStunned then
aQ._stunEndsAt=os.clock()+(type(W)=="number"
and W or getPlayerStunDuration(aP))
end
aQ._wasStunned=true
local Y=math.max(0,aQ._stunEndsAt-os.clock())
table.insert(aJ,string.format("[STUNNED %.1fs]",Y))
else
aQ._wasStunned=false
aQ._stunEndsAt=0
end

if aL.Distance and aO then
table.insert(aJ,string.format("%.1f m",(aO-aU).Magnitude))
end

if aL.Health then
table.insert(aJ,"HP: "..math.floor(aS.Health).."/"..math.floor(aS.MaxHealth))
end

if aQ.ItemsFrame then

if aL.Items then
if not aQ._itemsAt or os.clock()>=aQ._itemsAt then
aQ._itemsAt=os.clock()+0.5
local Y=aQ.RealNamePlr or c:GetPlayerFromCharacter(aP)
local Z=Y and Y:FindFirstChild"Backpack"
local _,aX=false,false
local function scan(aY)
if not aY then return end
for aZ,a_ in ipairs(aY:GetChildren())do
if a_:IsA"Tool"then
if a_.Name=="BloxyCola"then _=true
elseif a_.Name=="Medkit"then aX=true end
end
end
end
scan(Z)
scan(aP)
aQ._hasCola=_
aQ._hasMedkit=aX
end

if aQ._hasCola or aQ._hasMedkit then
aQ.ItemsFrame.Position=UDim2.new(0,aW.X+14,0,aW.Y-92)
local aX=0
if aQ.ColaIcon then
aQ.ColaIcon.Visible=aQ._hasCola
if aQ._hasCola then
aQ.ColaIcon.Position=UDim2.new(0,aX,0,0)
aX+=28
end
end
if aQ.MedkitIcon then
aQ.MedkitIcon.Visible=aQ._hasMedkit
if aQ._hasMedkit then
aQ.MedkitIcon.Position=UDim2.new(0,aX,0,0)
end
end
if not aQ.ItemsFrame.Visible then aQ.ItemsFrame.Visible=true end
else
if aQ.ItemsFrame.Visible then aQ.ItemsFrame.Visible=false end
if aQ.ColaIcon and aQ.ColaIcon.Visible then aQ.ColaIcon.Visible=false end
if aQ.MedkitIcon and aQ.MedkitIcon.Visible then aQ.MedkitIcon.Visible=false end
end
else
if aQ.ItemsFrame.Visible then aQ.ItemsFrame.Visible=false end
if aQ.ColaIcon and aQ.ColaIcon.Visible then aQ.ColaIcon.Visible=false end
if aQ.MedkitIcon and aQ.MedkitIcon.Visible then aQ.MedkitIcon.Visible=false end
end
end

if aT then
if aL.Stamina then
local aX=aT.IsStaminaFrozen and" [FROZEN]"or""
local aY="STM: "..math.floor(aT.CurrentStamina).."/"..math.floor(aT.Stats.MaxStamina)..aX
table.insert(aJ,aY)
V=(aT.CurrentStamina<20 or aT.StaminaPenaltyActive)
end

if aL.Velocity then
U="["..(aT.StaminaPenaltyActive and"TIRED"or aT.MovementState).."] "..math.floor(aT.DisplaySpeed).." m/s"
end
end

local aX=table.concat(aJ," | ")
if U~=""then
aX=aX~=""and(aX.."\n"..U)or U
end

if aX~=""then
if aQ._lastSubText~=aX then
aQ.SubText.Text=aX
aQ._lastSubText=aX
end

local aY=Vector2.new(R.X,R.Y)
if(aQ._lastSubPos-aY).Magnitude>0.5 then
aQ.SubText.Position=aY
aQ._lastSubPos=aY
end

local aZ=(X or(V and not aL.Velocity))
and Color3.fromRGB(255,50,50)or Color3.new(1,1,1)
if aQ._lastSubColor~=aZ then
aQ.SubText.Color=aZ
aQ._lastSubColor=aZ
end

if not aQ.SubText.Visible then aQ.SubText.Visible=true end
else
if aQ.SubText.Visible then aQ.SubText.Visible=false end
end
else
if aQ.SubText.Visible then aQ.SubText.Visible=false end
end
else
if aQ.MainText.Visible then aQ.MainText.Visible=false end
if aQ.SubText.Visible then aQ.SubText.Visible=false end
if aQ.DeviceGuiFrame and aQ.DeviceGuiFrame.Visible then aQ.DeviceGuiFrame.Visible=false end
end
end
end



function StopESPSystem()
as=false

if aw then aw:Disconnect();aw=nil end
aI()

for aL,aM in ipairs(ax)do aM:Disconnect()end
ax={}

for aL,aM in pairs(at)do RemovePlayerTagDrawing(aL)end
au={}

if ay then ay:Destroy();ay=nil end
if az then az:Destroy();az=nil end
end

function StartESPSystem()
if as then return end
as=true

if not ay then
ay=o.findOrCreateGui("ForsakenDeviceESP","ScreenGui")
ay.Name="ForsakenDeviceESP"
ay.DisplayOrder=10
end

if not az then
az=o.findOrCreateGui("ForsakenAbilityESP","Folder")
az.Name="ForsakenAbilityESP"
end

local function addPlayer(aL)
task.spawn(function()
if aL:IsA"Model"then
local aM=aL:WaitForChild("HumanoidRootPart",10)
local aN=aL:WaitForChild("Humanoid",10)
local aO=aL:WaitForChild("Head",10)

if aM and aN and aL.Parent then
local aP=(aL.Parent.Name=="Killers")and C.EspKillerColor or C.EspSurvivorsColor
CreatePlayerTagDrawing(aL,aP,aM,aN)
initPlayerState(aL,aM,aO,aN)
end
end
end)
end

local function scan(aL)
if not aL then return end
for aM,aN in ipairs(aL:GetChildren())do addPlayer(aN)end
table.insert(ax,aL.ChildAdded:Connect(addPlayer))
table.insert(ax,aL.ChildRemoved:Connect(RemovePlayerTagDrawing))
end

local aL=workspace:WaitForChild("Players",5)
if aL then
scan(aL:WaitForChild("Survivors",5))
scan(aL:WaitForChild("Killers",5))
end

if aw then aw:Disconnect()end
aw=f.RenderStepped:Connect(aK)

aI()
end

ag:AddToggle{
Name="Threat Warning",
Description="Warns about killer abilities",
Default=C.ThreatWarning,
Callback=function(aL)
C.ThreatWarning=aL
if aL and not as then StartESPSystem()end
if not aL then
o.ThreatWarningToken+=1
for aM,aN in ipairs{ar(),e}do
local aO=aN:FindFirstChild"CursedsakenThreatWarning"
if aO then aO:Destroy()end
end
if o.ThreatCleanupConnection then
o.ThreatCleanupConnection:Disconnect()
o.ThreatCleanupConnection=nil
end
end
end
}

ag:AddToggle{
Name='Players Tags',
Callback=function(aL)
C.PlayersTagsEsp=aL
if aL then
if not as then StartESPSystem()end
else
StopESPSystem()
end
aI()
end
}

ag:AddDropdown{
Name="Tags Settings",
Options={'Name','Role','Health','Distance','Stamina','Velocity','Stunned','Device','Abilities','Items'},
Multi=true,
Default={Name=true},
Callback=function(aL)
C.TagsOptions=aL
aI()
end
}

ag:AddColorPicker{
Name="Killer color",
Default=Color3.new(1,0,0),
Callback=function(aL)
C.EspKillerColor=aL
killerEspColorUpdate()
end
}

ag:AddColorPicker{
Name="Killer supports color",
Description="PizzaDelivery,1x1x1x1Zombie",
Default=C.EspKillerSupportColor,
Callback=function(aL)
C.EspKillerSupportColor=aL
killerSupportsEspColorUpdate()
end
}

ag:AddColorPicker{
Name="survivors color",
Default=Color3.new(0,1,0),
Callback=function(aL)
C.EspSurvivorsColor=aL
survivorsEspColorUpdate()
end
}

local aL={}

local aM,aN
local aO={}
local aP={}
local aQ=0
local aR=0.15
local aS=Color3.fromRGB(255,185,45)
local aT=4
local aU=0.8
local aV=650
local aW=Vector3.new(0,0,-2)

local aX={c00lkidd=
{},
["1x1x1x1"]={
MassInfection={
Windup=1.7,
SpeedKey="MassInfectionShockwaveSpeed",Speed=104,
LifetimeKey="MassInfectionShockwaveLifetime",Lifetime=6,
Animation="99050723653468",TemplateKey="ShockwaveTemplate",
},
Entanglement={
Windup=0.75,
SpeedKey="EntanglementSpeed",Speed=125,
LifetimeKey="EntanglementLifetime",Lifetime=1,
Animation="133272604443790",TemplateKey="SwordsTemplate",
},
},
}


local function animationIds(aY,aZ)
aZ=aZ or{}
if typeof(aY)=="Instance"and aY:IsA"Animation"then
aY=aY.AnimationId
end
if type(aY)=="string"or type(aY)=="number"then
local a_=tostring(aY):match"%d+"
if a_ then aZ[a_]=true end
elseif type(aY)=="table"then

animationIds(aY.AnimationId or aY.Id or aY.ID,aZ)
for a_,P in ipairs(aY)do animationIds(P,aZ)end
end
return aZ
end

local function templateSize(aY)
if typeof(aY)~="Instance"then return nil end
if not aY:IsA"BasePart"and not aY:IsA"Model"then return nil end


local aZ=aY:GetPivot()
local a_=Vector3.new(math.huge,math.huge,math.huge)
local P=Vector3.new(-math.huge,-math.huge,-math.huge)
local Q=false
local R=aY:IsA"BasePart"and{aY}or aY:GetDescendants()
for S,T in ipairs(R)do
if T:IsA"BasePart"then
local U=aZ:ToObjectSpace(T.CFrame)
local V=T.Size*0.5
for W=-1,1,2 do
for X=-1,1,2 do
for Y=-1,1,2 do
local Z=U:PointToWorldSpace(Vector3.new(V.X*W,V.Y*X,V.Z*Y))
a_=Vector3.new(math.min(a_.X,Z.X),math.min(a_.Y,Z.Y),math.min(a_.Z,Z.Z))
P=Vector3.new(math.max(P.X,Z.X),math.max(P.Y,Z.Y),math.max(P.Z,Z.Z))
Q=true
end
end
end
end
end
if Q then return P-a_,(P+a_)*0.5 end
return nil
end

local function destroyVisual(aY)
if aY.Part then aY.Part:Destroy()end
aY.Part,aY.Box=nil,nil
end

local function draw(aY,aZ,a_)
local P=(a_-aZ).Magnitude
if P<0.01 then destroyVisual(aY);return end
if not aY.Part then
local Q=Instance.new"Part"
Q.Name="EstimatedWindup"
Q.Anchored=true
Q.CanCollide=false
Q.CanQuery=false
Q.CanTouch=false
Q.CastShadow=false
Q.Transparency=1
Q.Parent=aN
local R=Instance.new"BoxHandleAdornment"
R.Name="ApproximateDirection"
R.Adornee=Q
R.AlwaysOnTop=true
R.ZIndex=10
R.Color3=aY.Color or aS
R.Transparency=0.45
R.Parent=Q
aY.Part,aY.Box=Q,R
end
local Q=Vector3.yAxis
local R=(a_-aZ)/P
if math.abs(R:Dot(Q))>0.99 then Q=Vector3.xAxis end
aY.Part.Size=Vector3.new(aY.Width,aY.Height,P)
aY.Part.CFrame=CFrame.lookAt(aZ,a_,Q)
*CFrame.new(0,0,-P/2)
aY.Box.Size=aY.Part.Size
end

local function clearCat(aY)
for aZ,a_ in ipairs(aY.Visuals)do destroyVisual(a_)end
table.clear(aY.Visuals)
aY.Line,aY.Ring,aY.Trail=nil,nil,nil
aY.LastPosition,aY.LastTrail=nil,nil
aY.Started,aY.Velocity,aY.Phase=nil,nil,nil
end

local function catVisual(aY,aZ,a_)
local P={Width=a_,Height=a_,Color=aZ}
table.insert(aY.Visuals,P)
return P
end

local function drawCatRing(aY,aZ)
if not aY.Ring then
aY.Ring={}
for a_=1,40 do
aY.Ring[a_]=catVisual(aY,Color3.fromRGB(255,155,45),0.22)
end
end
for a_=1,40 do
local P=(a_-1)*math.pi*2/40
local Q=a_*math.pi*2/40
draw(aY.Ring[a_],aZ+Vector3.new(math.cos(P),0,math.sin(P))*aY.Radius,
aZ+Vector3.new(math.cos(Q),0,math.sin(Q))*aY.Radius)
end
end

local function updateCat(aY,aZ,a_,P,Q,R)
if not a_ or not a_:IsA"BasePart"or not P or P.Health<=0
or not aZ:IsDescendantOf(workspace)then clearCat(aY);return end
local S,T,U
for V,W in ipairs(Q)do
local X=W.Animation and tostring(W.Animation.AnimationId):match"%d+"
if X and W.IsPlaying and W.WeightTarget>0 then
if aY.StartIds[X]then S=W end
if aY.LoopIds[X]then T=W end
if aY.EndIds[X]then U=W end
end
end
if U or not(S or T)then clearCat(aY);return end
local V=T and"Moving"or"Windup"
if aY.Phase and aY.Phase~=V then clearCat(aY)end
aY.Phase=V
local W=a_.Position

local X=P.HipHeight+a_.Size.Y*0.5-0.12
local function floorPoint(Y)
return Y-Vector3.new(0,X,0)
end
local Y=a_.CFrame.LookVector*Vector3.new(1,0,1)
if Y.Magnitude<0.001 then Y=Vector3.new(0,0,-1)else Y=Y.Unit end
if not aY.Line then aY.Line=catVisual(aY,aS,0.45)end
if V=="Windup"then
if S.TimePosition<=aY.Windup+0.2 then
local Z=aP[aY.CacheKey]or math.max(0,P.WalkSpeed)
local _=math.min(aV,Z*aY.Duration)
local a0=W+Y*_
draw(aY.Line,floorPoint(W),floorPoint(a0))
drawCatRing(aY,floorPoint(a0))
else
for a0,Z in ipairs(aY.Visuals)do destroyVisual(Z)end
end
return
end
local a0=os.clock()
if not aY.Started then

aY.Started=a0-math.min(T.TimePosition,aY.Duration)
aY.LastPosition=W
aY.LastTrail=W
aY.LastSample=a0
aY.Trail={}
aY.SpeedSamples={}
aY.SpeedSampleTime=a0
end
local Z=a0-aY.Started
if Z>aY.Duration+0.3 then

for _,a1 in ipairs(aY.Visuals)do destroyVisual(a1)end
return
end
local a1=a_.AssemblyLinearVelocity*Vector3.new(1,0,1)
if R>0 and R<=0.2 and aY.LastPosition then
local _=(W-aY.LastPosition)*Vector3.new(1,0,1)/R
if _.Magnitude>0.5 then a1=_ end
end
aY.LastPosition=W

if a1.Magnitude>500 then
for _,a2 in ipairs(aY.Visuals)do destroyVisual(a2)end
aY.Started=a0-aY.Duration-1
return
end
local a2=1-math.exp(-12*math.max(R,0))
aY.Velocity=aY.Velocity and aY.Velocity:Lerp(a1,a2)or a1
local _=math.max(0,aY.Duration-Z)
local a3=W+aY.Velocity*_
draw(aY.Line,floorPoint(W),floorPoint(a3))
drawCatRing(aY,floorPoint(a3))

if Z>=0.2 and Z<aY.Duration-0.1 and a0-aY.SpeedSampleTime>=0.05 then
aY.SpeedSampleTime=a0
local a4=aY.Velocity.Magnitude
if a4>1 and a4<500 then
table.insert(aY.SpeedSamples,a4)
if#aY.SpeedSamples>=5 then
local a5=table.clone(aY.SpeedSamples)
table.sort(a5)
aP[aY.CacheKey]=a5[math.ceil(#a5*0.7)]
end
end
end
if a0-aY.LastSample>=0.05 and(W-aY.LastTrail).Magnitude>=0.6 then
if#aY.Trail<80 then
local a4=catVisual(aY,Color3.fromRGB(90,205,255),0.3)
table.insert(aY.Trail,a4)
draw(a4,floorPoint(aY.LastTrail),floorPoint(W))
end
aY.LastTrail=W
aY.LastSample=a0
end
end

local function clearExtra(aY)
for aZ,a_ in ipairs(aY.Visuals)do destroyVisual(a_)end
table.clear(aY.Visuals)
aY.ChargeStart,aY.DashStart=nil,nil
aY.Accum=0
end

local function extraVisual(aY,aZ,a_,a0)
local a1=aY.Visuals[aZ]
if not a1 then
a1={Color=aS}
aY.Visuals[aZ]=a1
end
a1.Width,a1.Height=a_,a0
return a1
end

local function updateExtra(aY,aZ,a_,a0,a1,a2)
if not a_ or not a_:IsA"BasePart"or not a0 or a0.Health<=0
or not aZ:IsDescendantOf(workspace)then clearExtra(aY);return end
local a3,a4,a5,P=false
for Q,R in ipairs(a1)do
local S=R.Animation and tostring(R.Animation.AnimationId):match"%d+"
if S and R.IsPlaying and R.WeightTarget>0 then
if aY.Ids[S]then a4=R end
if aY.StartIds and aY.StartIds[S]then a5=R end
if aY.LoopIds and aY.LoopIds[S]then P=R end
if aY.StopIds and aY.StopIds[S]then a3=true end
end
end
if a3 or not a4 or(aY.Kind=="Sixer"and aZ:GetAttribute"PursuitState"=="Cancelled")then
clearExtra(aY);return
end
if aY.Kind=="Chance"and a4.TimePosition>=0.9 then
clearExtra(aY);return
end
if aY.Kind=="JohnDoe"and a4.TimePosition>=3.6 then
clearExtra(aY);return
end
if aY.Kind=="Sixer"and not aY.ChargeStart then
aY.ChargeStart=os.clock()-(a5 and a5.TimePosition or a4.TimePosition)
end
aY.Accum=aY.Accum+a2
if aY.Accum<3.333333333333333E-2 then return end
aY.Accum=0
local Q=aZ.PrimaryPart or a_
local R=Q.CFrame.LookVector
local S=Q.Position
if aY.Kind=="Chance"then
draw(extraVisual(aY,1,aY.Width,aY.Width),S,S+R*aY.Range)
elseif aY.Kind=="Sixer"then

local T=R*Vector3.new(1,0,1)
if T.Magnitude<0.001 then T=Vector3.new(0,0,-1)end
T=T.Unit
local U=math.clamp(os.clock()-aY.ChargeStart,aY.Hold.Min,aY.Hold.Max)
local V=(aY.BaseSpeed+(aY.MaxSpeed-aY.BaseSpeed)
*(U/math.max(0.001,aY.Hold.Max)))*aY.Speed
local W=math.clamp(V*aY.Length,0,aV)
local X=aZ:FindFirstChild"CollisionHitbox"
local Y=X and X:IsA"BasePart"and X.Size.Y/1.6
or a0.HipHeight+a_.Size.Y*0.5
local Z=S-Vector3.new(0,Y,0)
local _=Z+T*W
draw(extraVisual(aY,1,0.6*aT,0.25*aT),Z,_)

local a6=T:Cross(Vector3.yAxis)
draw(extraVisual(aY,2,0.2,0.2),_-a6*2,_+a6*2)
draw(extraVisual(aY,3,0.2,0.2),_-T*2,_+T*2)
elseif aY.Kind=="c00lkidd"then
local a6=aY.Duration
local T=R*Vector3.new(1,0,1)
if P then
if not aY.DashStart then
aY.DashStart=os.clock()-math.min(P.TimePosition,aY.Duration)
end
a6=math.max(0,aY.Duration-(os.clock()-aY.DashStart))
local U=Q.AssemblyLinearVelocity*Vector3.new(1,0,1)
if U.Magnitude>1 then T=U.Unit end
elseif aY.DashStart or a4.TimePosition>aY.Windup+0.25 then
for U,V in ipairs(aY.Visuals)do destroyVisual(V)end
return
end
if a6<=0 then
for U,V in ipairs(aY.Visuals)do destroyVisual(V)end
return
end
if T.Magnitude<0.001 then T=Vector3.new(0,0,-1)end
T=T.Unit
local U=S+T*math.min(aV,aY.Speed*a6)

local V=workspace:Raycast(S,U-S,aY.Raycast)
if V then U=V.Position end
draw(extraVisual(aY,1,4,4),S,U)
else
local a6=R*Vector3.new(1,0,1)
if a6.Magnitude<0.001 then a6=Vector3.new(0,0,-1)end
a6=a6.Unit

for T=1,aY.Count do
local U=S+a6*(aY.Spacing*T)
local V=workspace:Raycast(U+Vector3.new(0,12,0),Vector3.new(0,-80,0),aY.Raycast)
if V then
U=Vector3.new(U.X,V.Position.Y+aY.Size.Y/2,U.Z)
else
U=U-Vector3.new(0,a0.HipHeight+a_.Size.Y/2-aY.Size.Y/2,0)
end
draw(extraVisual(aY,T,aY.Size.X,aY.Size.Y),
U-a6*aY.Size.Z/2,U+a6*aY.Size.Z/2)
end
end
end

function o.resolvedVisualizerAnimationIds(aY,aZ,a_,a0)
local a1=animationIds(aZ and aZ.Animations and aZ.Animations[a_])
if not next(a1)then a1=animationIds(aY.Animations and aY.Animations[a_])end
if not next(a1)and a0 then a1[a0]=true end
return a1
end

function o.visualRaycastParams(aY)
local aZ=RaycastParams.new()
aZ.FilterType=Enum.RaycastFilterType.Exclude
local a_=workspace:FindFirstChild"Players"
aZ.FilterDescendantsInstances=a_ and{aY,a_}or{aY}
aZ.RespectCanCollide=true
return aZ
end

local function configureExtra(aY,aZ,a_)
local a0=(aY=="JohnDoe"or aY=="JoshDoe")and"JohnDoe"or aY
if a0~="Chance"and a0~="Sixer"and a0~="JohnDoe"and a0~="c00lkidd"then return nil end
local function value(a1,a2)
local a3=a_ and a_[a1]
if a3==nil then a3=aZ[a1]end
if a3==nil then return a2 end
return a3
end
local a1={Kind=a0,Visuals={},Accum=0}
if a0=="Chance"then
a1.Ids=o.resolvedVisualizerAnimationIds(aZ,a_,"AimGun","133491532453922")
a1.StopIds={}
for a2,a3 in ipairs{"GunFire","GunFail","GunExplode"}do
for a4 in pairs(o.resolvedVisualizerAnimationIds(aZ,a_,a3))do a1.StopIds[a4]=true end
end
a1.Width=value("ShootHitboxSize",2.5)
a1.Range=value("ShootHitboxRange",90)
elseif a0=="Sixer"then
a1.StartIds=o.resolvedVisualizerAnimationIds(aZ,a_,"DemonicPursuitStart","133363345661032")
a1.Ids=table.clone(a1.StartIds)
for a2 in pairs(o.resolvedVisualizerAnimationIds(aZ,a_,"DemonicPursuitLoop","128414736976503"))do a1.Ids[a2]=true end
a1.StopIds=o.resolvedVisualizerAnimationIds(aZ,a_,"DemonicPursuitLunge","139309647473555")
a1.Hold=value("PursuitHold",NumberRange.new(0.6,1.25))
a1.BaseSpeed=value("PursuitBaseSpeed",7)
a1.MaxSpeed=value("PursuitMaxSpeed",17)
a1.Speed=value("Speed",9)
a1.Length=value("PursuitLength",0.8)
elseif a0=="c00lkidd"then
a1.Ids=o.resolvedVisualizerAnimationIds(aZ,a_,"WalkspeedOverrideStart","98456918873918")
a1.LoopIds=o.resolvedVisualizerAnimationIds(aZ,a_,"WalkspeedOverrideLoop","106776364623742")
for a2 in pairs(a1.LoopIds)do a1.Ids[a2]=true end
a1.StopIds={}
for a2,a3 in ipairs{"WalkspeedOverrideHit","WalkspeedOverrideMiss",
"WalkspeedOverrideDuration","WalkspeedOverrideCollide"}do
for a4 in pairs(o.resolvedVisualizerAnimationIds(aZ,a_,a3))do a1.StopIds[a4]=true end
end
a1.Speed=value("WalkspeedOverrideSpeed",90)
a1.Duration=value("WalkspeedOverrideDuration",1.34)
a1.Windup=value("WalkspeedOverrideWindup",0.5)
a1.Raycast=o.visualRaycastParams(aN)
else
a1.Ids=o.resolvedVisualizerAnimationIds(aZ,a_,"CorruptEnergy","127172483138092")
a1.Size=value("SpikeHitboxSize",Vector3.new(11,5,5))
a1.Spacing=value("DistanceBetweenSpikes",4)

a1.Count=math.clamp(math.floor(value("SpikeAmount",31)),0,64)
a1.Raycast=o.visualRaycastParams(aN)
end
return a1
end

local function removeCharacter(aY)
local aZ=aO[aY]
if not aZ then return end
for a_,a0 in pairs(aZ.Abilities)do destroyVisual(a0)end
if aZ.Cat then clearCat(aZ.Cat)end
if aZ.Extra then clearExtra(aZ.Extra)end
aO[aY]=nil
end

local function register(aY,aZ,a_)
local a0=aX[aZ]or((aZ=="Nosferatu"or aZ=="Chance"or aZ=="Sixer"or aZ=="JohnDoe"or aZ=="JoshDoe")and{})
if not a0 then return end
local a1=aZ=="Chance"and"Survivors"or"Killers"
local a2=getConfig{a1,aZ,"Config"}
if not a2 then return end
local a3=a_~=""and getConfig{"Skins",a1,aZ,a_,"Config"}or nil
if a_~=""and not a3 then return end
local a4={Name=aZ,Skin=a_,Abilities={}}
if aZ=="Nosferatu"then
local function number(a5,a6)
local P=a3 and a3.Spire and a3.Spire[a5]
if P==nil then P=a2.Spire and a2.Spire[a5]end
return type(P)=="number"and math.max(0,P)or a6
end
a4.Cat={
CacheKey=aZ..":"..a_,
StartIds=o.resolvedVisualizerAnimationIds(a2,a3,"SpireStart","72186169160926"),
LoopIds=o.resolvedVisualizerAnimationIds(a2,a3,"SpireLoop","103995840833619"),
EndIds=o.resolvedVisualizerAnimationIds(a2,a3,"SpireEnd","88612618621871"),
Windup=number("Windup",0.75),Duration=number("Duration",1.25),
Radius=number("ExplosionRadius",17.5),Visuals={},
}
end
a4.Extra=configureExtra(aZ,a2,a3)
for a5,a6 in pairs(a0)do
local P=a3 and a3.Animations
local Q=a2.Animations
local R=a6.AnimKey or a5
local S=animationIds(P and P[R])
if not next(S)then
S=animationIds(Q and Q[R])
end
if not next(S)then S[a6.Animation]=true end
local T=a3 and a3.Instances
local U=a2.Instances
local V=(T and T[a6.TemplateKey])
or(U and U[a6.TemplateKey])
local W,X=templateSize(V)
local Y=(a6.SpeedKey and((a3 and a3[a6.SpeedKey])or a2[a6.SpeedKey]))or a6.Speed
local Z=(a6.LifetimeKey and((a3 and a3[a6.LifetimeKey])or a2[a6.LifetimeKey]))or a6.Lifetime
local _=(a6.WindupKey and((a3 and a3[a6.WindupKey])or a2[a6.WindupKey]))or a6.Windup
local a7=a6.DisplayDistance
if not a7 and type(Y)=="number"and type(Z)=="number"then a7=Y*Z end
if type(a7)=="number"then
a4.Abilities[a5]={
Ids=S,
Width=W and math.max(0.05,W.X)or aU,
Height=W and math.max(0.05,W.Y)or aU,
Center=X or Vector3.zero,
Windup=_,
Distance=math.clamp(a7,0,aV),
}
end
end
aO[aY]=a4
end

local function scan()
local aY=workspace:FindFirstChild"Players"
local aZ=aY and aY:FindFirstChild"Killers"
local a_=aY and aY:FindFirstChild"Survivors"
for a0,a1 in pairs(aO)do
local a2=a0:GetAttribute"CharacterName"or a0.Name
local a3=a0:GetAttribute"SkinName"or""
if not a0.Parent or(a0.Parent~=aZ and a0.Parent~=a_)
or a2~=a1.Name or a3~=a1.Skin then removeCharacter(a0)end
end
local function scanFolder(a0)
if not a0 then return end
for a1,a2 in ipairs(a0:GetChildren())do
if a2:IsA"Model"and not aO[a2]then
register(a2,a2:GetAttribute"CharacterName"or a2.Name,
a2:GetAttribute"SkinName"or"")
end
end
end
scanFolder(aZ)
scanFolder(a_)
end

function aL.SetEnabled(aY)
if aM then aM:Disconnect();aM=nil end
for aZ in pairs(aO)do removeCharacter(aZ)end
if aN then aN:Destroy();aN=nil end
if not aY then return end
aN=Instance.new"Folder"
aN.Name="ProjectileWindupPreview"
aN.Parent=workspace
aQ=aR
aM=f.Heartbeat:Connect(function(aZ)
aQ=aQ+aZ
if aQ>=aR then aQ=0;scan()end
for a_,a0 in pairs(aO)do
local a1=a_:FindFirstChildOfClass"Humanoid"
local a2=a_:FindFirstChild"HumanoidRootPart"
local a3=a1 and a1:FindFirstChildOfClass"Animator"
local a4=a_:IsDescendantOf(workspace)and a1 and a1.Health>0
local a5=a3 and a3:GetPlayingAnimationTracks()or{}
if a0.Cat then updateCat(a0.Cat,a_,a2,a1,a5,aZ)end
if a0.Extra then updateExtra(a0.Extra,a_,a2,a1,a5,aZ)end
local a6={}
if a4 and a2 and a2:IsA"BasePart"and a3 then
for a7,P in ipairs(a5)do
local Q=P.Animation
local R=Q and tostring(Q.AnimationId):match"%d+"
if R and P.IsPlaying then
for S,T in pairs(a0.Abilities)do


if T.Ids[R]and P.TimePosition<T.Windup then
a6[S]=true
end
end
end
end
end
for a7,P in pairs(a0.Abilities)do
if a6[a7]then
local Q=Vector3.new(P.Center.X,P.Center.Y,0)
local R=a2.CFrame:PointToWorldSpace(aW+Q)
draw(P,R,R+a2.CFrame.LookVector*P.Distance)
else
destroyVisual(P)
end
end
end
end)
end






ag:AddSection"Projectiles"

local aY
local aZ={}

local a_=Color3.fromRGB(255,0,0)
local a0=3
local a1=0.8
local a2=3

local function cleanUpESP()
for a3,a4 in pairs(aZ)do
if type(a4)=="table"and a4.Part then
a4.Part:Destroy()
end
end
table.clear(aZ)
end

ag:AddToggle{
Name='Projectile ESP',
Callback=function(a3)
aL.SetEnabled(a3)
if a3 then
local a4,a5=pcall(function()
return require(d.Systems.Player.Game.ProjectileReplication)
end)
local a6,a7=pcall(function()
return require(d.Modules.Gameplay.PredictProjectile)
end)
if not(a4 and a6 and a5 and a7)then return end

if aY then aY:Disconnect()end
if type(cleanUpESP)=="function"then cleanUpESP()end

local P=pairs
local Q=type
local R=math.max
local S=Vector3.new
local T=Vector3.zero
local U=CFrame.new
local V=CFrame.lookAt

local function getProjectileThickness(W)
local X=W.Model
if X then
if X:IsA"Model"then
local Y=X:GetExtentsSize()
return R(Y.X,Y.Y)
elseif X:IsA"BasePart"then
return R(X.Size.X,X.Size.Y)
end
end
return a1 or 1
end

local function drawSingleHighlight(W)
local X=W.InitialCFrame.Position
local Y=W.InitialVelocity
local Z=W.Gravity or 0
local _=getProjectileThickness(W)

local a8=a7:FindLeadShot(X,Y,Y.Magnitude,X,T,Z)

if not a8 or a8==X then
local a9=a0 or 1
a8=X+(Y*a9)+S(0,Z*0.5*(a9*a9),0)
end

local a9=(a8-X).Magnitude

local ba=Instance.new"Part"
ba.Name="ESP_Line_"..tostring(W.UUID or"Unknown")
ba.Anchored=true
ba.CanCollide=false
ba.CanQuery=false
ba.CanTouch=false
ba.CastShadow=false
ba.Size=S(_,_,a9)
ba.CFrame=V(X,a8)*U(0,0,-a9*0.5)
ba.Material=Enum.Material.Plastic
ba.Color=a_ or Color3.new(1,0,0)
ba.Transparency=0.5
ba.Parent=workspace

local bb=Instance.new"BoxHandleAdornment"
bb.Size=ba.Size
bb.AlwaysOnTop=true
bb.ZIndex=10
bb.Color3=a_ or Color3.new(1,0,0)
bb.Transparency=0.4
bb.Adornee=ba
bb.CFrame=U()
bb.Parent=ba

return ba,bb,a8,_
end

aY=f.Heartbeat:Connect(function(a8)

local a9=a5.Projectiles

if not a9 then return end

for ba,bb in P(a9)do
if aZ[ba]==nil and bb.InitialCFrame and bb.InitialVelocity then
local W,X,Y,Z=drawSingleHighlight(bb)

aZ[ba]={
Part=W,
Highlight=X,
Age=0,
StartPos=bb.InitialCFrame.Position,
Velocity=bb.InitialVelocity,
Gravity=bb.Gravity or 0,
EndPos=Y,
Thickness=Z
}
end
end

for ba,bb in P(aZ)do
if Q(bb)=="table"then
local W=bb.Age+a8
bb.Age=W
local X=a9[ba]

local Y=bb.Part

if not X or X.Running==false then
if Y then Y:Destroy()end
aZ[ba]=nil
elseif W>=(a2 or 10)then
if Y then Y:Destroy()end
aZ[ba]="Expired"
else
local Z
local _=X.Model

if _ and _.Parent then
Z=_:GetPivot().Position
else
Z=bb.StartPos+(bb.Velocity*W)+S(0,bb.Gravity*0.5*(W*W),0)
end

if Y and Y.Parent then
local bc=bb.EndPos-Z
local bd=bc.Magnitude

local be=bb.EndPos-bb.StartPos
local bf=be.Magnitude>1e-4 and be.Unit or Vector3.zero
local bg=bc.Magnitude>1e-4 and bc.Unit or Vector3.zero

if bf:Dot(bg)>0 and bd>0.5 then
local bh=S(bb.Thickness,bb.Thickness,bd)

Y.Size=bh
Y.CFrame=V(Z,bb.EndPos)*U(0,0,-bd*0.5)

if bb.Highlight then
bb.Highlight.Size=bh
end
else
Y:Destroy()
aZ[ba]="Expired"
end
end
end
elseif bb=="Expired"then
if not a9[ba]then
aZ[ba]=nil
end
end
end
end)

else
if aY then
aY:Disconnect()
aY=nil
end
if type(cleanUpESP)=="function"then cleanUpESP()end
end
end
}

local a3
local a4
local a5={}




local a6=setmetatable({},{__mode="k"})
local a7
pcall(function()
a7=require(
d.Systems.Player.Game.Generators.GeneratorClientBinder
)
end)

local function refreshGeneratorNetworkCache()




if type(a7)~="table"then return end
local a8
for a9,ba in pairs(a7)do
if tostring(a9)=="BinderKey(Running)"and type(ba)=="table"then
a8=ba
break
end
end
if not a8 then return end
for a9,ba in pairs(a8)do
if typeof(a9)=="Instance"and type(ba)=="table"then


local bb=ba.Network
local bc=bb and bb.Properties
if bc then a6[a9]=bc end
end
end
end

local function getGeneratorProgress(a8)
local a9=a8:FindFirstChild"Progress"
if a9 and a9:IsA"ValueBase"then
return math.clamp(tonumber(a9.Value)or 0,0,100)
end



local ba=a6[a8]
if ba and type(ba.Get)=="function"then
local bb,bc,bd,be=pcall(function()
return ba:Get"Counter",ba:Get"MaxCounter",ba:Get"Completed"
end)
if bb then
if be then return 100 end
bc,bd=tonumber(bc)or 0,tonumber(bd)or 0
if bd>0 then return math.clamp(math.round(bc/bd*100),0,100)end
end
end

local bb=a8:GetAttribute"Completed"
if bb==true then return 100 end
local bc=tonumber(a8:GetAttribute"Counter")or 0
local bd=tonumber(a8:GetAttribute"MaxCounter")or 0
if bd>0 then
return math.clamp(math.round(bc/bd*100),0,100)
end
return 0
end

function getGeneratorColor(a8)
if a8.Name=="FakeGenerator"then
return C.FakeGeneratorColor
elseif getGeneratorProgress(a8)>=100 then
return C.DoneGeneratorColor
else
return C.GeneratorColor
end
end

function GeneratorsEsp()
if a3 then a3:Disconnect();a3=nil end
if a4 then a4:Disconnect();a4=nil end

o.disconnectAll(a5)

if not C.GeneratorEsp then
for a8,a9 in pairs(workspace:GetDescendants())do
if(a9.Name=="Generator"or a9.Name=="FakeGenerator")and
a9:FindFirstChild"Highlight"then
a9.Highlight:Destroy()
end
end
return
end

local function setupGenerator(a8)
if a8.Name~="Generator"and a8.Name~="FakeGenerator"then return end

createHighlight(a8,getGeneratorColor(a8))

local a9=a8:FindFirstChild"Progress"
if a9 then
local ba=a9:GetPropertyChangedSignal"Value":Connect(function()
if C.GeneratorEsp and a8:FindFirstChild"Highlight"then
local ba=getGeneratorColor(a8)
a8.Highlight.FillColor=ba
a8.Highlight.OutlineColor=ba
end
end)
table.insert(a5,ba)
end
end

local function processMapFolder(a8)
for a9,ba in pairs(a8:GetChildren())do
setupGenerator(ba)
end

a3=a8.ChildAdded:Connect(function(a9)
task.wait(0.5)
if C.GeneratorEsp and a9:IsDescendantOf(workspace)then
setupGenerator(a9)
end
end)
end

local a8=B:FindFirstChild"Map"
if a8 then
processMapFolder(a8)
task.defer(function()
if not C.GeneratorEsp then return end
refreshGeneratorNetworkCache()
if C.GeneratorEsp then UpdateGeneratorColors()end
end)
end

a4=B.ChildAdded:Connect(function(a9)
if a9.Name=="Map"then
task.wait(1)
if C.GeneratorEsp then
refreshGeneratorNetworkCache()
processMapFolder(a9)
end
end
end)

local a9=0
table.insert(a5,f.Heartbeat:Connect(function(ba)
a9+=ba
if a9<0.5 then return end
a9=0
if C.GeneratorEsp then
refreshGeneratorNetworkCache()
UpdateGeneratorColors()
end
end))
end

function UpdateGeneratorColors()
if not C.GeneratorEsp then return end

local a8=B and B:FindFirstChild"Map"
if not a8 then return end

for a9,ba in pairs(a8:GetChildren())do
if(ba.Name=="Generator"or ba.Name=="FakeGenerator")and
ba:FindFirstChild"Highlight"then
local bb=getGeneratorColor(ba)
ba.Highlight.FillColor=bb
ba.Highlight.OutlineColor=bb
end
end
end

ag:AddSection"Generators"

ag:AddToggle{
Name='Generators esp',
Callback=function(a8)
C.GeneratorEsp=a8
GeneratorsEsp()
end
}

local a8={}
local a9={}
local ba
local bb
local bc
local bd

local be=string.format
local bf=Vector2.new
local bg=Vector3.new
o.GeneratorPuzzleNames={
GearServerMinigame="Gears",
ConnectServerMinigame="Dots Connect",
FlowServerMinigame="Flow Game",
LockServerMinigame="Lockpick"
}

function CreateGeneratorDrawing(bh)
if a8[bh]then
a8[bh]:Remove()
a8[bh]=nil
end

local P=o.textTag()
P.Visible=false
P.Center=true
P.Outline=true
P.Font=2
P.Size=C.EspTextSize or 14
P.Text=bh.Name=="FakeGenerator"and"Fake Generator"or"Generator"
P.Color=getGeneratorColor(bh)

a8[bh]=P
end

function RemoveGeneratorDrawing(bh)
if a8[bh]then
a8[bh]:Remove()
a8[bh]=nil
end
if a9[bh]then
a9[bh]=nil
end
end

local bh=function()

local bh=os.clock()
local P=bh>=(o.GeneratorEspNextContentUpdate or 0)
if P then o.GeneratorEspNextContentUpdate=bh+0.1 end
if P and bh>=(a6.__TagNext or 0)then
a6.__TagNext=bh+0.5
refreshGeneratorNetworkCache()
end

local Q=workspace.CurrentCamera
if not Q then return end

for R,S in pairs(a8)do
if R and R.Parent then
local T=a9[R]
if not T then
local U=R:FindFirstChildOfClass"Part"
if U then
T={
MainPart=U,
IsFake=(R.Name=="FakeGenerator"),
Offset=bg(0,U.Size.Y/2+1,0),
LastProgress=-1,
LastPuzzle=nil,
LastAvailability=nil,
LastColor=nil,
LastScreenPosition=nil
}
a9[R]=T
else
if S.Visible then S.Visible=false end
continue
end
end

local U=T.MainPart.Position+T.Offset
local V,W=Q:WorldToViewportPoint(U)

if W then
local X=bf(V.X,V.Y)
if not T.LastScreenPosition or(T.LastScreenPosition-X).Magnitude>0.5 then
T.LastScreenPosition=X
S.Position=X
end

if T.IsFake then
if P and T.LastProgress~=-2 then
S.Text="Fake Generator"
T.LastProgress=-2
end
elseif P then
local Y=getGeneratorProgress(R)
local Z=R:GetAttribute"Puzzle"
local _=T.PuzzleName
if Z~=T.LastPuzzle or not _ then
_=o.GeneratorPuzzleNames[Z]or"Unknown minigame"
T.PuzzleName=_
end
local bi=T.MainPart:FindFirstChildOfClass"ProximityPrompt"
local bj=Y==100 and"Completed"
or bi and bi.Enabled and"Free"or"Occupied"

if Y~=T.LastProgress or Z~=T.LastPuzzle
or bj~=T.LastAvailability then
T.LastProgress=Y
T.LastPuzzle=Z
T.LastAvailability=bj
S.Text=(Y==100)
and(_.." • Completed")
or be("%d%% • %s • %s",Y,_,bj)
end
end

local bi=P and getGeneratorColor(R)or T.LastColor
if P and T.LastColor~=bi then
T.LastColor=bi
S.Color=bi
end

if not S.Visible then
S.Visible=true
end
else
if S.Visible then
S.Visible=false
end
end
else
RemoveGeneratorDrawing(R)
end
end
end

function CleanupGeneratorESP()
if ba then
ba:Disconnect()
ba=nil
end
if bb and not C.GeneratorEsp2 then
bb:Disconnect()
bb=nil
end
if bc then
bc:Disconnect()
bc=nil
end
if bd then
bd:Disconnect()
bd=nil
end

for bi,bj in pairs(a8)do
bj:Remove()
end

table.clear(a8)
table.clear(a9)
end

function SetupGeneratorESP(bi)
for bj,P in pairs(bi:GetChildren())do
if P.Name=="Generator"or P.Name=="FakeGenerator"then
CreateGeneratorDrawing(P)
end
end

bc=bi.ChildAdded:Connect(function(bj)
if bj.Name=="Generator"or bj.Name=="FakeGenerator"then
task.wait(0.5)
CreateGeneratorDrawing(bj)
end
end)

bd=bi.ChildRemoved:Connect(function(bj)
if bj.Name=="Generator"or bj.Name=="FakeGenerator"then
RemoveGeneratorDrawing(bj)
end
end)
end

function CheckAndSetupGeneratorESP()
local bi=B:FindFirstChild"Map"

if bi then
SetupGeneratorESP(bi)
return true
else
return false
end
end

function InitializeGeneratorESP()
CleanupGeneratorESP()

if not C.GeneratorEsp2 then return end

task.defer(function()
if C.GeneratorEsp2 then refreshGeneratorNetworkCache()end
end)

if CheckAndSetupGeneratorESP()then
ba=f.RenderStepped:Connect(bh)
end

bb=B.ChildAdded:Connect(function(bi)
if bi.Name=="Map"then
if ba then
ba:Disconnect()
ba=nil
end

task.wait(1)

CleanupGeneratorESP()
SetupGeneratorESP(bi)
ba=f.RenderStepped:Connect(bh)
end
end)
end

function GeneratorsEsp2()
InitializeGeneratorESP()
end

ag:AddToggle{
Name='Generators Tags',
Callback=function(bi)
C.GeneratorEsp2=bi
GeneratorsEsp2()
end
}

ag:AddColorPicker{
Name="Generators color",
Default=C.GeneratorColor,
Callback=function(bi)
C.GeneratorColor=bi
UpdateGeneratorColors()
end
}

ag:AddColorPicker{
Name="Done Generators color",
Default=C.DoneGeneratorColor,
Callback=function(bi)
C.DoneGeneratorColor=bi
UpdateGeneratorColors()
end
}

ag:AddColorPicker{
Name="Fake Generators color",
Default=C.FakeGeneratorColor,
Callback=function(bi)
C.FakeGeneratorColor=bi
UpdateGeneratorColors()
end
}

local bi={BloxyCola=
{},Medkit=
{},Gear=
{},Fruits=
{},
}

local bj={
BloxyCola=true,Medkit=true,Gear=true,Fruits=true,
}


o.ItemNames={BloxyCola=true,Medkit=true,Gear=true,Fruit=true}

o.ItemsPending={}

local function GetManagedItemKey(P)
if typeof(P)~="Instance"then return nil end
if P:IsA"Tool"and(P.Name=="BloxyCola"or P.Name=="Medkit")then return P.Name end
if(P:IsA"Model"or P:IsA"BasePart")and P.Name=="Gear"
and P:FindFirstAncestor"GearsTest"then return"Gear"end
if P:IsA"Tool"and P.Name=="Fruit"then return"Fruits"end
return nil
end

local function IsManagedItem(P)
return GetManagedItemKey(P)~=nil
end

local function IsItemSelected(P)
local Q=typeof(P)=="Instance"and GetManagedItemKey(P)or P
return Q and bj[Q]==true
end

local function GetManagedItemLabel(P)
local Q=GetManagedItemKey(P)
if Q=="Fruits"then return tostring(P:GetAttribute"Fruit"or"Fruit")end
return Q or P.Name
end

local function GetItemColor()
return C.ItemsColor or Color3.new(0.35,0,1)
end


local function applyEspToItem(P)
if not IsManagedItem(P)then return end
if not(C.ItemsEsp and IsItemSelected(P))then return end

local Q=GetItemColor()
local R=P:FindFirstChild"Highlight"
if R then
R.FillColor=Q
R.OutlineColor=Q
else
createHighlight(P,Q,{FillTransparency=0.5,OutlineTransparency=0.2})
end
end

local function UpdateAllHighlights()
for P,Q in ipairs(B:GetDescendants())do
if IsManagedItem(Q)then
if C.ItemsEsp and IsItemSelected(Q)then
applyEspToItem(Q)
else
local R=Q:FindFirstChild"Highlight"
if R then R:Destroy()end
end
end
end
end

local P

local function ManageHighlightListeners()
local Q=false
if C.ItemsEsp then
for R in pairs(bi)do
if IsItemSelected(R)then Q=true break end
end
end

if Q and not P then
P=B.DescendantAdded:Connect(function(R)
if o.ItemNames[R.Name]then applyEspToItem(R)end
end)
elseif not Q and P then
P:Disconnect()
P=nil
end

UpdateAllHighlights()
end


ag:AddSection"Items"

local Q={}
local R,S,T

local function RemoveItemDrawing(U)
local V=Q[U]
if V then
V.Text:Remove()
Q[U]=nil
end
end

local function CreateItemDrawing(U)
RemoveItemDrawing(U)

local V=o.textTag()
V.Visible=true
V.Center=true
V.Outline=true
V.Font=2
V.Size=C.EspTextSize or 14
V.Color=GetItemColor()
V.Text=GetManagedItemLabel(U)

local W=U:FindFirstChild"ItemRoot"
local X=U:IsA"BasePart"and U
or(W and(W:IsA"BasePart"and W or W:FindFirstChildWhichIsA("BasePart",true)))
or U:FindFirstChild"Handle"
or U:FindFirstChild"Root"
or(U:IsA"Model"and(U.PrimaryPart or U:FindFirstChildWhichIsA("BasePart",true)))
Q[U]={Text=V,Part=X,LastPosition=nil,Visible=false}
end

local U=function()

local U=workspace.CurrentCamera
if not U then return end

local V=os.clock()

if C.ItemsTagsEsp and V>=(o.ItemsTagNextScan or 0)then
o.ItemsTagNextScan=V+10
for W,X in ipairs(B:GetDescendants())do
if o.ItemNames[X.Name]and not Q[X]and IsManagedItem(X)and IsItemSelected(X)then
local Y=X:FindFirstChild"ItemRoot"
local Z=X:IsA"BasePart"or Y
or X:FindFirstChildWhichIsA("BasePart",true)
if Z then CreateItemDrawing(X)end
end
end
end


if next(o.ItemsPending)~=nil and V>=(o.ItemsPendingNext or 0)then
o.ItemsPendingNext=V+0.2
local W=o.ItemsPending
o.ItemsPending={}
for X in pairs(W)do
if X.Parent and not Q[X]and IsManagedItem(X)and IsItemSelected(X)then
CreateItemDrawing(X)
end
end
end

for W,X in pairs(Q)do
if W.Parent and X.Part and X.Part.Parent then
local Y,Z=U:WorldToViewportPoint(X.Part.Position+bg(0,2,0))
if Z then
local _=bf(Y.X,Y.Y)
if not X.LastPosition or(X.LastPosition-_).Magnitude>0.5 then
X.LastPosition=_
X.Text.Position=_
end
if not X.Visible then
X.Visible=true
X.Text.Visible=true
end
elseif X.Visible then
X.Visible=false
X.Text.Visible=false
end
else
RemoveItemDrawing(W)
end
end
end

local function UpdateItemsColors()
local V=GetItemColor()
for W,X in pairs(Q)do
X.Text.Color=V
end
end

local function CleanupItemsESP()
if R then R:Disconnect()R=nil end
if S then S:Disconnect()S=nil end
if T then T:Disconnect()T=nil end

for V,W in pairs(Q)do
W.Text:Remove()
end
table.clear(Q)
end

local function SetupItemsESP(V)
for W,X in ipairs(V:GetDescendants())do
if IsManagedItem(X)and IsItemSelected(X)then
CreateItemDrawing(X)
end
end

R=V.DescendantAdded:Connect(function(W)
if o.ItemNames[W.Name]then o.ItemsPending[W]=true end
end)


S=V.DescendantRemoving:Connect(RemoveItemDrawing)

T=f.RenderStepped:Connect(U)
end


local function RefreshItemsTags()
if not C.ItemsTagsEsp then return end

for V in pairs(Q)do
if not IsItemSelected(V)then
RemoveItemDrawing(V)
end
end
for V,W in ipairs(B:GetDescendants())do
if IsManagedItem(W)and IsItemSelected(W)and not Q[W]then
CreateItemDrawing(W)
end
end
end


local V={}
for W in pairs(bi)do
table.insert(V,W)
end
table.sort(V)

ag:AddToggle{
Name="Items ESP",
Description="Highlights colas, medkits and fruit",
Callback=function(W)
C.ItemsEsp=W
ManageHighlightListeners()
end
}

ag:AddDropdown{
Name="Items",
Options=V,
Default=V,
Multi=true,
Callback=function(W)

W=type(W)=="table"and W or{}
for X in pairs(bi)do
bj[X]=W[X]==true
end
for X,Y in ipairs(W)do
if type(Y)=="string"and bi[Y]then
bj[Y]=true
end
end
ManageHighlightListeners()
RefreshItemsTags()
end
}

ag:AddColorPicker{
Name="Items color",
Default=Color3.new(0.35,0,1),
Callback=function(W)
C.ItemsColor=W
UpdateAllHighlights()
UpdateItemsColors()
end
}

ag:AddToggle{
Name="Items Tags",
Callback=function(W)
C.ItemsTagsEsp=W
if W then
SetupItemsESP(B)
task.defer(RefreshItemsTags)
else
CleanupItemsESP()
end
end
}

ag:AddSection"Map Objectives"

local W={
HighlightEnabled=false,
TagsEnabled=false,
Selected={["Feed the Orange"]=true,["Clean Graffiti"]=true},
Marks=setmetatable({},{__mode="k"}),
Tags=setmetatable({},{__mode="k"}),
Connections={},
Map=nil,
}

local X={
{
Name="Feed the Orange",
Color=Color3.fromRGB(255,145,35),
Match=function(X,Y)
if not X:IsA"Model"or X.Name~="Orange"then return false end
if not X:GetAttribute"__BinderId"then return false end
return X:FindFirstChild("FeedOrange",true)~=nil
end,
Label=function()return"Feed the Orange"end,
},
{
Name="Clean Graffiti",
Color=Color3.fromRGB(70,210,255),
Match=function(X,Y)
local Z=Y:FindFirstChild"Graffiti"
return Z~=nil and X.Name=="Point"and X:IsDescendantOf(Z)
end,
Label=function()return"Clean Graffiti"end,
},
}

local function mapObjectiveConfig(Y,Z)
for _,bk in ipairs(X)do
if bk.Match(Y,Z)then return bk end
end
end

local function mapObjectivePart(bk)
if bk:IsA"BasePart"then return bk end
if bk:IsA"Model"then
return bk.PrimaryPart or bk:FindFirstChildWhichIsA("BasePart",true)
end
end

local function removeMapObjectiveVisual(bk)
local Y=W.Marks[bk]
if Y then W.Marks[bk]=nil;pcall(function()Y:Destroy()end)end
local Z=W.Tags[bk]
if Z then W.Tags[bk]=nil;Z:Remove()end
end

local function updateMapObjectiveVisual(bk,Y)
local Z=mapObjectiveConfig(bk,Y)
if not Z or not W.Selected[Z.Name]then
removeMapObjectiveVisual(bk)
return
end

if W.HighlightEnabled and not W.Marks[bk]then
local _=Instance.new"Highlight"
_.Name="CursedsakenMapObjectiveESP"
_.Adornee=bk
_.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
_.FillColor=Z.Color
_.OutlineColor=Z.Color
_.FillTransparency=C.HFillTransparency or 0.8
_.OutlineTransparency=C.DisableOutline and 1 or 0
_.Parent=bk
W.Marks[bk]=_
elseif not W.HighlightEnabled and W.Marks[bk]then
W.Marks[bk]:Destroy()
W.Marks[bk]=nil
end

if W.TagsEnabled and not W.Tags[bk]then
local _=mapObjectivePart(bk)
if _ then
local bl=o.textTag()
bl.Visible=false
bl.Center=true
bl.Outline=true
bl.Font=2
bl.Size=C.EspTextSize or 14
bl.Color=Z.Color
bl.Text=Z.Label(bk)
W.Tags[bk]={
Drawing=bl,Part=_,Config=Z,
LastPosition=nil,Visible=false
}
end
elseif not W.TagsEnabled and W.Tags[bk]then
W.Tags[bk].Drawing:Remove()
W.Tags[bk]=nil
end
end

local function refreshMapObjectives()
local bk=B and B:FindFirstChild"Map"
if not bk then return end
for bl,Y in ipairs(bk:GetDescendants())do updateMapObjectiveVisual(Y,bk)end
for bl in pairs(W.Marks)do
if not bl.Parent or not bl:IsDescendantOf(bk)then removeMapObjectiveVisual(bl)end
end
end

local function bindMapObjectives(bk)
if not bk or W.Map==bk then return end
W.Map=bk
table.insert(W.Connections,bk.DescendantAdded:Connect(function(bl)
updateMapObjectiveVisual(bl,bk)
end))
table.insert(W.Connections,bk.DescendantRemoving:Connect(removeMapObjectiveVisual))
refreshMapObjectives()
end

bindMapObjectives(B and B:FindFirstChild"Map")
table.insert(W.Connections,B.ChildAdded:Connect(function(bk)
if bk.Name=="Map"then task.defer(bindMapObjectives,bk)end
end))
table.insert(W.Connections,f.RenderStepped:Connect(function()
local bk=b.CurrentCamera
if not bk then return end
for bl,Y in pairs(W.Tags)do
if not bl.Parent or not Y.Part.Parent then
removeMapObjectiveVisual(bl)
else
local Z,_=bk:WorldToViewportPoint(Y.Part.Position+Vector3.new(0,2.5,0))
if Y.Visible~=_ then
Y.Visible=_
Y.Drawing.Visible=_
end
if _ then
local bm=Vector2.new(Z.X,Z.Y)
if not Y.LastPosition or(Y.LastPosition-bm).Magnitude>0.5 then
Y.LastPosition=bm
Y.Drawing.Position=bm
end
end
end
end
end))

ag:AddToggle{
Name="Map Objectives ESP",
Callback=function(bk)
W.HighlightEnabled=bk
refreshMapObjectives()
end
}
ag:AddToggle{
Name="Map Objectives Tags",
Callback=function(bk)
W.TagsEnabled=bk
refreshMapObjectives()
end
}
ag:AddDropdown{
Name="Map Objectives",
Options={"Feed the Orange","Clean Graffiti"},
Default={"Feed the Orange","Clean Graffiti"},
Multi=true,
Callback=function(bk)
for bl,bm in ipairs(X)do
W.Selected[bm.Name]=bk[bm.Name]==true
end
refreshMapObjectives()
end
}

ag:AddSection"Objects"

local bk


local bl={
{
Name='Veeronica Graffiti',
Color="VeeronicaGraffitiEspColor",
ChangeTransparency=true,
Match=function(bl)return bl.Name=="GraffitiCL"end
},
{
Name='Taph Traps',
Color="TaphTrapsEspColor",
ChangeTransparency=false,
Match=function(bl)return bl.Name=="SubspaceTripmine"or bl:FindFirstChild"Wire"~=nil end,
Radius=function(bl)
if bl.Name~="SubspaceTripmine"then return nil end
local bm,Y=pcall(function()
return require(d.Assets.Survivors.Taph.Config)
end)
return bm and tonumber(Y.SubspaceRange)or 16
end,
RadiusPart=function(bl)
return bl:FindFirstChild("SubspaceBox",true)
or(bl:IsA"Model"and(bl.PrimaryPart or bl:FindFirstChildWhichIsA("BasePart",true)))
or(bl:IsA"BasePart"and bl)
end,
RadiusEnabled=function(bl,bm)
return bm==true
end,
},
{
Name='Two Time Rituals',
Color="RespawnLocationEspColor",
ChangeTransparency=true,
Match=function(bl)return string.find(bl.Name,"RespawnLocation")~=nil end
},
{
Name='Builderman Sentry/Dispenser',
Color="BuildermanEspColor",
ChangeTransparency=false,
Match=function(bl)return bl.Name=="BuildermanSentry"or bl.Name=="BuildermanDispenser"end
},
{
Name='Azure Traps',
Color="AzureEspColor",
ChangeTransparency=false,
Match=function(bl)
return bl.Name=="GroundBulbModel"
or string.find(bl.Name,"GroundBulb")~=nil
or bl.Name=="VineModel"
or string.find(bl.Name,"Vine")~=nil
or bl.Name=="MisterBeast"
or bl.Name=="GolemStatue"
or bl.Name=="GolemHoverHitbox"
or string.find(bl.Name,"Golem")~=nil
end,

Radius=function(bl)
if bl.Name=="GroundBulbModel"then return 30 end
if bl.Name=="VineModel"or string.find(bl.Name,"Vine")~=nil then return 20 end
return nil
end,
},
}

local bm={}
for Y,Z in ipairs(bl)do
bm[Z.Name]=true
end

local function GetObjectConfig(Y)
for Z,_ in ipairs(bl)do
if _.Match(Y)then return _ end
end
return nil
end


local Y={}
local Z
local _=0

local function getObjectPart(bn)
if bn:IsA"Model"then
return bn.PrimaryPart or bn:FindFirstChildWhichIsA"BasePart"
elseif bn:IsA"BasePart"then
return bn
end
return nil
end

local function removeObjectTag(bn)
local bo=Y[bn]
if bo then
bo.Drawing:Remove()
Y[bn]=nil
end
end

local function objectTagPriority(bn)
local bo=bn.Name or""
local bp=bn:IsA"Model"and 2 or 1
if bo=="GroundBulbModel"or bo=="VineModel"then bp=bp+3 end
if bo=="GolemStatue"or bo=="MisterBeast"then bp=bp+3 end
if string.find(bo,"Model")then bp=bp+1 end
if string.find(bo,"HoverHitbox")or string.find(bo,"Hitbox")then bp=bp-2 end
return bp
end

local function createObjectTag(bn,bo,bp)
if Y[bn]then return end
local bq=getObjectPart(bn)
if not bq then return end

local br=o.textTag()
Y[bn]={
Drawing=br,
Config=bo,
ConfigName=bo.Name,
ColorKey=bo.Color,
Priority=objectTagPriority(bn),
Part=bq,
LastPosition=nil,
LastColor=nil,
Visible=false,
Loser=false,
Sp=nil,
World=nil,
}
br.Visible=false
br.Center=true
br.Outline=true
br.Font=2
br.Size=C.EspTextSize or 14
br.Color=bp or Color3.new(1,1,1)
br.Text=bo.Name
end



local bn=8


o.ObjectTagVisible=o.ObjectTagVisible or{}
o.ObjectTagDead=o.ObjectTagDead or{}

local function updateObjectTags()
local bo=b.CurrentCamera
if not bo then return end

local bp=os.clock()
local bq=C.ObjectsTagsEsp==true


if bq and B and bp-_>0.5 then
_=bp
for br,bs in ipairs(B:GetChildren())do
local bt=GetObjectConfig(bs)
if bt and bm[bt.Name]and not Y[bs]then
local bu=getObjectPart(bs)
if bu then
createObjectTag(bs,bt,C[bt.Color])
end
end
end
end

local br=o.ObjectTagVisible
local bs=o.ObjectTagDead
table.clear(br)
table.clear(bs)
local bt=0



for bu,bv in pairs(Y)do
if not bu.Parent then
bs[#bs+1]=bu
else
local bw=bv.Part
if not bw or not bw.Parent then
bw=getObjectPart(bu)
bv.Part=bw
end
if not bw or not bq or not bm[bv.ConfigName]then
if bv.Visible then
bv.Visible=false
bv.Drawing.Visible=false
end
else
local bx=bw.Size.Y/2+2
local by=bw.Position+Vector3.new(0,bx,0)
local bz,bA=bo:WorldToViewportPoint(by)
if bA then
bv.World=by
bv.Sp=Vector2.new(bz.X,bz.Y)
bt+=1
br[bt]=bv
elseif bv.Visible then
bv.Visible=false
bv.Drawing.Visible=false
end
end
end
end




if bp>=(o.ObjectTagMergeNext or 0)then
o.ObjectTagMergeNext=bp+0.25
for bu=1,bt do
br[bu].Loser=false
end
for bu=1,bt do
local bv=br[bu]
for bw=1,bt do
if bu~=bw then
local bx=br[bw]
if bv.ConfigName==bx.ConfigName
and(bv.World-bx.World).Magnitude<bn
and bx.Priority>bv.Priority then
bv.Loser=true
break
end
end
end
end
end

for bu=1,bt do
local bv=br[bu]
if bv.Loser then
if bv.Visible then
bv.Visible=false
bv.Drawing.Visible=false
end
else
local bw=bv.Sp
if not bv.LastPosition or(bv.LastPosition-bw).Magnitude>0.5 then
bv.LastPosition=bw
bv.Drawing.Position=bw
end
local bx=C[bv.ColorKey]or Color3.new(1,1,1)
if bv.LastColor~=bx then
bv.LastColor=bx
bv.Drawing.Color=bx
end
if not bv.Visible then
bv.Visible=true
bv.Drawing.Visible=true
end
end
end

for bu=1,#bs do removeObjectTag(bs[bu])end
end

local function HandleESPForObject(bo)
if not bo or not bo.Parent then return end

local bp=GetObjectConfig(bo)
if not bp then return end

local bq=C.ObjectsEsp==true and bm[bp.Name]==true


if bq then
if bp.ChangeTransparency and bo:IsA"BasePart"then bo.Transparency=0 end

local br=C[bp.Color]
local bs=C.HFillTransparency or 0.8
local bt=C.DisableOutline and 1 or 0

local bu=bo:FindFirstChild"Highlight"
if not bu then
createHighlight(bo,br,{CheckWorkspace=true})
bu=bo:FindFirstChild"Highlight"
end
if bu then
bu.FillColor=br
bu.OutlineColor=br
bu.FillTransparency=bs
bu.OutlineTransparency=bt
end
else
if bp.ChangeTransparency and bo:IsA"BasePart"then bo.Transparency=1 end
local br=bo:FindFirstChild"Highlight"
if br then br:Destroy()end
end


local br=C.ObjectsTagsEsp==true and bm[bp.Name]==true
if br then
createObjectTag(bo,bp,C[bp.Color])
else
removeObjectTag(bo)
end


if bp.Radius then
local bs=bp.Radius(bo)
local bt=bo:FindFirstChild"ObjectAttackRadius"or bo:FindFirstChild"AzureAttackRadius"
local bu=bp.RadiusEnabled and bp.RadiusEnabled(bo,bq)
or(bp.Name=="Azure Traps"and C.AzureRadiusEsp==true)

if bs and bu then
local bv=bp.RadiusPart and bp.RadiusPart(bo)
or(bo:IsA"Model"and(bo.PrimaryPart or bo:FindFirstChildWhichIsA"BasePart")or bo)
if bv then
if not bt then
bt=Instance.new"CylinderHandleAdornment"
bt.Name="ObjectAttackRadius"
bt.Color3=Color3.fromRGB(255,30,30)
bt.Transparency=0.75
bt.Height=0.05
bt.AlwaysOnTop=true
bt.Parent=bo
end
bt.CFrame=bv.CFrame:ToObjectSpace(CFrame.new(bv.Position)*CFrame.Angles(math.rad(90),0,0))
bt.Radius=bs
bt.Adornee=bv
end
elseif bt then
bt:Destroy()
end
end
end

local function UpdateConnectionState()
local bo=C.AzureRadiusEsp==true

if C.ObjectsTagsEsp then
bo=true
end

if C.ObjectsEsp then
for bp,bq in ipairs(bl)do
if bm[bq.Name]then
bo=true
break
end
end
end

if bo then
if not bk and B then
bk=B.ChildAdded:Connect(function(bp)
task.wait(0.5)
HandleESPForObject(bp)
end)
end
if not Z then
Z=f.RenderStepped:Connect(updateObjectTags)
end
else
if bk then
bk:Disconnect()
bk=nil
end
if Z then
Z:Disconnect()
Z=nil
end
for bp in pairs(Y)do removeObjectTag(bp)end
end
end

local function RefreshAllESP()
UpdateConnectionState()
if B then
for bo,bp in ipairs(B:GetChildren())do
HandleESPForObject(bp)
end
end
end


local bo={}
for bp,bq in ipairs(bl)do
table.insert(bo,bq.Name)
end

ag:AddToggle{
Name="Objects ESP",
Callback=function(bp)
C.ObjectsEsp=bp
RefreshAllESP()
end
}

ag:AddToggle{
Name="Objects Tags",
Callback=function(bp)
C.ObjectsTagsEsp=bp
RefreshAllESP()
end
}

ag:AddDropdown{
Name="Objects",
Options=bo,
Multi=true,
Callback=function(bp)

for bq,br in ipairs(bl)do
bm[br.Name]=bp[br.Name]==true
end
RefreshAllESP()
end
}

for bp,bq in ipairs(bl)do
ag:AddColorPicker{
Name=bq.Name.." color",
Default=C[bq.Color]or Color3.fromRGB(255,255,255),
Callback=function(br)
C[bq.Color]=br
RefreshAllESP()
end
}
end

ag:AddToggle{
Name="Azure Traps Attack Radius",
Callback=function(bp)
C.AzureRadiusEsp=bp
RefreshAllESP()
end
}



ag:AddSection"Settings"

ag:AddSlider{
Name='Highlight Transparency',
Min=0,
Max=1,
Default=C.HFillTransparency or 0.8,
Callback=function(bp)
C.HFillTransparency=bp
end
}

local function UpdateAllTextSizes(bp)
local bq=bp
local br=math.max(8,bp-1)

for bs,bt in pairs(ao)do
if bt then bt.Size=bq end
end

for bs,bt in pairs(at)do
if bt.MainText then bt.MainText.Size=bq end
if bt.InfoText then bt.InfoText.Size=br end
if bt.StaminaText then bt.StaminaText.Size=br end
end

for bs,bt in pairs(a8)do
if bt then bt.Size=bq end
end

for bs,bt in pairs(Q)do
if bt.Text then bt.Text.Size=bq end
end

for bs,bt in pairs(Y)do
if bt then bt.Size=bq end
end
end

ag:AddSlider{
Name='Text Tags Size',
Min=8,
Max=30,
Default=14,
Callback=function(bp)
C.EspTextSize=bp
UpdateAllTextSizes(bp)
end
}
end

local ah=ad:AddTab('Generators','Generator')

do
local ai,aj,ak,al=false,0,0 local
am, an=false, false local
ao="rbxassetid://80233106875927"local
ap



local aq={
EnableESP=false,AutoComplete=false,ActionDelay=0.05,
ConnectDelay=1.0,ConnectDragDuration=0.65,GearDelay=0.03,
HelperEnabled=false,HelperTransparency=0.55,
ESPTransparency=0.5,CustomGridSizeEnabled=false,GridSize=10
}

local ar={
Settings={AutoEnter=false,AutoExit=false,KillerDist=40},
State={LoopThread=nil}
}

local as={
["Nino Nakano"]="rbxassetid://80233106875927",Ishowspeed=
"rbxassetid://85159980827707",Astolfo=
"rbxassetid://121262699921865",Nyansaken=
"rbxassetid://126404850818879",
["Random Cosplayer"]="rbxassetid://74684171596187"
}


local at={
AutoEnabled=false,
Generation=0,
LockBoard=nil,
Installed=false,
}




local function findPath(au,...)
local av=au
for aw,ax in ipairs{...}do
av=av and av:FindFirstChild(ax)
end
return av
end

local function safeRequire(au)
if not au or not au:IsA"ModuleScript"then return nil end
local av,aw=pcall(require,au)
return av and aw or nil
end

local au=findPath(d,"Systems","Player","Game","Minigames")
local av=findPath(d,"Modules","Minigames")
local aw=safeRequire(av and av:FindFirstChild"FlowBoard")
local ax=safeRequire(av and av:FindFirstChild"LockBoard")
local ay=safeRequire(findPath(au,"FlowClientMinigame","FlowInput"))
local az=safeRequire(findPath(au,"GearClientMinigame","GearInput"))
local aA=safeRequire(findPath(au,"LockClientMinigame","LockInput"))
local aB=safeRequire(findPath(au,"ConnectClientMinigame","ConnectInput"))
local aC=aw and ax and ay
and az and aA and aB

local function solverDelay()


return math.max(0.03,aq.ActionDelay or 0.05)
end

local function connectSolverDelay()
return math.max(0,aq.ConnectDelay or 1)
end

local function solverIsEnabled()
return at.AutoEnabled
end

local function stillSolving(aD,aE)
return solverIsEnabled()and aE and not aE.Ended
end

local function waitForSolver(aD)


while aD and not aD.Ended and not solverIsEnabled()do
task.wait(0.05)
end
return aD and not aD.Ended and solverIsEnabled()
end



local aD=setmetatable({},{__mode="k"})

local function solveFlowBoard(aE)





local aF,aG=aE.Size,aE.Pairs
local aH,aI={},{}
for aJ,aK in pairs(aG)do
aH[#aH+1]=aJ
aI[aK[1] ],aI[aK[2] ]=aJ,aJ
end

local aJ={{-1,0},{0,1},{1,0},{0,-1}}
local function manhattan(aK)
local aL=aG[aK]
local aM,aN=aw.ToRowCol(aF,aL[1])
local aO,aP=aw.ToRowCol(aF,aL[2])
return math.abs(aM-aO)+math.abs(aN-aP)
end

local function shuffledOrder(aK)
local aL=table.clone(aH)
if aK==1 then
table.sort(aL,function(aM,aN)return manhattan(aM)<manhattan(aN)end)
elseif aK==2 then
table.sort(aL,function(aM,aN)return manhattan(aM)>manhattan(aN)end)
else
local aM=aK*1103515245+aF*12345
for aN=#aL,2,-1 do
aM=(aM*48271)%2147483647
local aO=aM%aN+1
aL[aN],aL[aO]=aL[aO],aL[aN]
end
end
return aL
end

local function findPath(aK,aL,aM)
local aN=aG[aK]
local aO,aP=aN[1],aN[2]
local aQ,aR={aO},1
local aS={[aO]=0}
local aT=(aM+(tonumber(aK)or 0))%4
while aR<=#aQ do
local aU=aQ[aR];aR+=1
if aU==aP then break end
local aV,aW=aw.ToRowCol(aF,aU)
for aX=1,4 do
local aY=aJ[(aX+aT-1)%4+1]
local aZ,a_=aV+aY[1],aW+aY[2]
if aZ>=1 and aZ<=aF and a_>=1 and a_<=aF then
local a0=aw.ToIndex(aF,aZ,a_)
local a1=aI[a0]
if aS[a0]==nil and not aL[a0]
and(not a1 or(a1==aK and a0==aP))then
aS[a0]=aU
aQ[#aQ+1]=a0
end
end
end
end
if aS[aP]==nil then return nil end
local aU,aV={},aP
while aV~=0 do
table.insert(aU,1,aV)
aV=aS[aV]
end
return aU
end

for aK=1,180 do
local aL,aM,aN={},{},false
for aO,aP in ipairs(shuffledOrder(aK))do
local aQ=findPath(aP,aL,aK)
if not aQ then aN=true;break end
aM[aP]=aQ
for aR,aS in ipairs(aQ)do aL[aS]=true end
end
if not aN then return aM end
if aK%12==0 then task.wait()end
end
return nil
end

local function getFlowSolution(aE)
local aF=aD[aE]
if aF then
while not aF.Ready do task.wait()end
return aF.Paths
end
aF={Ready=false,Paths=nil}
aD[aE]=aF
local aG,aH=xpcall(function()
return solveFlowBoard(aE)
end,debug.traceback)
aF.Paths=aG and aH or nil
aF.Ready=true
return aF.Paths
end



local aE=setmetatable({},{__mode="k"})

local function destroyGeneratorHelper(aF)
local aG=aE[aF]
if not aG then return end
aE[aF]=nil
if typeof(aG)=="Instance"then
pcall(function()aG:Destroy()end)
elseif type(aG)=="table"then
for aH,aI in ipairs(aG)do
pcall(function()aI:Destroy()end)
end
end
end

local function runFlowHelper(aF,aG,aH)
task.spawn(function()
local aI
while aF and not aF.Ended do
if not aq.HelperEnabled then
destroyGeneratorHelper(aF)
task.wait(0.1)
continue
end

if not aI then aI=getFlowSolution(aG)end
if aI and not aE[aF]
and aH.Grid and aH.Grid.Parent then
local aJ=Instance.new"Folder"
aJ.Name="CursedsakenGeneratorHelper"
aJ.Parent=aH.Grid
aE[aF]=aJ

for aK,aL in pairs(aI)do
local aM=aH.Colors and aH.Colors[aK]
or Color3.fromRGB(90,210,255)
for aN,aO in ipairs(aL)do
local aP=aH.Cells and aH.Cells[aO]
local aQ=aP and aP:FindFirstChild"Button"
if aP then
local aR=Instance.new"Frame"
aR.Name="Hint_"..tostring(aK).."_"..tostring(aN)
aR.BackgroundColor3=aM
aR.BackgroundTransparency=aq.HelperTransparency
aR.BorderSizePixel=0
aR.Size=UDim2.fromScale(1,1)
aR.ZIndex=math.max(1,(aQ and aQ.ZIndex or aP.ZIndex)-1)
aR.Active=false
aR.Parent=aP
aR:SetAttribute("CursedsakenGeneratorHelper",true)
local aS=Instance.new"UICorner"
aS.CornerRadius=UDim.new(0.12,0)
aS.Parent=aR
aR.Parent=aJ

local aT,aU=aw.ToRowCol(aG.Size,aO)
aR.Size=UDim2.fromScale(1/aG.Size,1/aG.Size)
aR.Position=UDim2.fromScale((aU-1)/aG.Size,(aT-1)/aG.Size)
end
end
end
end

local aJ=aE[aF]
if aJ then
for aK,aL in ipairs(aJ:GetChildren())do
if aL:IsA"Frame"then aL.BackgroundTransparency=aq.HelperTransparency end
end
end
task.wait(0.1)
end
destroyGeneratorHelper(aF)
end)
end

local function runConnectHelper(aF,aG,aH)
task.spawn(function()
while aF and not aF.Ended do
if not aq.HelperEnabled then
destroyGeneratorHelper(aF)
task.wait(0.1)
continue
end

local aI=aE[aF]
if not aI and aH.Grid and aH.Grid.Parent then


task.wait(0.75)
local aJ,aK,aL=0
while aJ<6 and aF and not aF.Ended do
f.RenderStepped:Wait()
local aM,aN=aH.Grid.AbsolutePosition,aH.Grid.AbsoluteSize
if aK and(aM-aK).Magnitude<0.1
and(aN-aL).Magnitude<0.1 then
aJ+=1
else
aJ=0
end
aK,aL=aM,aN
end
if aF.Ended or not aq.HelperEnabled then continue end
aI={}
aE[aF]=aI

for aM in pairs(aG.Blobs)do
local aN=aG:GetMate(aM)
if aN and aM<aN then
local aO=aH.Blobs and aH.Blobs[aM]
local aP=aH.Blobs and aH.Blobs[aN]
if aO and aP then
local aQ=aH.Colors[aG:GetColor(aM)]
or Color3.fromRGB(90,210,255)
local aR=aH:__newLine(aQ,aq.HelperTransparency)
aR.Name="CursedsakenPair_"..aM.."_"..aN
aR.Active=false



local aS=aO.AbsolutePosition+aO.AbsoluteSize/2
local aT=aP.AbsolutePosition+aP.AbsoluteSize/2
local aU=aT-aS
local aV=(aS+aT)/2-aH.Grid.AbsolutePosition
aR.Position=UDim2.fromOffset(aV.X,aV.Y)
aR.Size=UDim2.fromOffset(aU.Magnitude,6)
aR.Rotation=math.deg(math.atan2(aU.Y,aU.X))
aI[#aI+1]=aR
end
end
end
end

if aI then
for aJ,aK in ipairs(aI)do
if aK.Parent then aK.BackgroundTransparency=aq.HelperTransparency end
end
end
task.wait(0.1)
end
destroyGeneratorHelper(aF)
end)
end

function o.finishSolvedMinigame(aF,aG,aH,aI,aJ)
if aJ(aF,aG)and aH:IsSolved()then
aG:__finish()
aI.OnSolved()
end
end

local function installMinigameHooks()
if at.Installed then return end
at.Installed=true

local aF=ax.new
ax.new=function(...)
local aG=aF(...)
at.LockBoard=aG
return aG
end

local aG=ay.new
ay.new=function(aH,aI,aJ)
local aK=aG(aH,aI,aJ)
runFlowHelper(aK,aH,aI)
local aL=at.Generation
task.spawn(function()
if not waitForSolver(aK)then return end
task.wait(solverDelay())
local aM=getFlowSolution(aH)
if not aM then
return
end
for aN,aO in pairs(aM)do
if not stillSolving(aL,aK)then return end
local aP=aH:Begin(aO[1])
aI:Render()
task.wait(solverDelay())
for aQ=2,#aO do
if not stillSolving(aL,aK)then return end
aH:Step(aP,aO[aQ],0)
aI:Render()
task.wait(solverDelay())
end
aH:Release(aP,true)
aI:Render()
task.wait(solverDelay())
end
o.finishSolvedMinigame(aL,aK,aH,aJ,stillSolving)
end)
return aK
end

local aH=aB.new
aB.new=function(aI,aJ,aK)
local aL=aH(aI,aJ,aK)
runConnectHelper(aL,aI,aJ)
local aM=at.Generation
task.spawn(function()
if not waitForSolver(aL)then return end
task.wait(connectSolverDelay())
for aN in pairs(aI.Blobs)do
if not stillSolving(aM,aL)then return end
if not aI:GetLink(aN)then
local aO=aI:GetMate(aN)
if aO then
local aP=aJ.Blobs and aJ.Blobs[aN]
local aQ=aJ.Blobs and aJ.Blobs[aO]
if not aP or not aQ then continue end
local aR=aP.AbsolutePosition+aP.AbsoluteSize/2
local aS=aQ.AbsolutePosition+aQ.AbsoluteSize/2
aL:__begin(aN,aR)

local aT=math.max(0.1,aq.ConnectDragDuration or 0.65)
local aU=os.clock()
while stillSolving(aM,aL)and aL.Dragging do
local aV=math.clamp((os.clock()-aU)/aT,0,1)

local aW=aV*aV*(3-2*aV)
aL:__drag(aR:Lerp(aS,aW))
if aV>=1 then break end
f.RenderStepped:Wait()
end

if stillSolving(aM,aL)and aL.Dragging then
aL:__release(aS)
end
task.wait(connectSolverDelay())
end
end
end
o.finishSolvedMinigame(aM,aL,aI,aK,stillSolving)
end)
return aL
end

local aI=az.new
az.new=function(aJ,aK,aL)
local aM=aI(aJ,aK,aL)
local aN=at.Generation
task.spawn(function()
if not waitForSolver(aM)then return end
task.wait(math.max(0.55,solverDelay()))
for aO=1,100 do
if not stillSolving(aN,aM)then return end
aK.OnTurn(90)
task.wait(math.max(0,aq.GearDelay or 0.03))
end
end)
return aM
end

local aJ=aA.new
aA.new=function(aK,aL)
local aM=aJ(aK,aL)
local aN=at.LockBoard
local aO=at.Generation
task.spawn(function()
if not waitForSolver(aM)then return end
while stillSolving(aO,aM)and aN and not aN:IsBroken()do
local aP=workspace:GetServerTimeNow()
if aN:IsOnTarget(aN:AngleAt(aP))then
aL.OnPress()
task.wait(math.max(0.08,solverDelay()))
else
f.Heartbeat:Wait()
end
end
end)
return aM
end
end

if aC then
pcall(installMinigameHooks)
end

local function runRepairLoop()
while ai do
local aF=r.PlayerGui:FindFirstChild"PuzzleUI"
if not aF then
at.AutoEnabled=false
am=false
aj=0
task.wait(0.1)
continue
end

ak=(C and C.AutoGeneratorsTime)or 1.5
am=true
aj=os.clock()+ak
local aG=os.clock()
while ai and r.PlayerGui:FindFirstChild"PuzzleUI"
and os.clock()-aG<ak do
f.Heartbeat:Wait()
end
if not ai then break end
if not r.PlayerGui:FindFirstChild"PuzzleUI"then
at.AutoEnabled=false
am=false
continue
end




at.AutoEnabled=true
at.Generation+=1
am=false
task.wait(0.05)
end
am=false
end

local function manageGeneratorSystem(aF)
ai=aF
at.AutoEnabled=false
if al then task.cancel(al);al=nil end
if aF then al=task.spawn(runRepairLoop)end
end

ah:AddSection"Generator Automation"

ah:AddToggle{
Name="Auto Generator",
Callback=manageGeneratorSystem
}

ah:AddSlider{
Name="Start Delay (seconds)",
Min=0,
Max=10,
Default=1.5,
Callback=function(aF)
C.AutoGeneratorsTime=aF
end
}


ah:AddSlider{
Name="Flow Cell Speed (ms)",
Min=0,
Max=250,
Default=50,
Callback=function(aF)
aq.ActionDelay=aF/1000
end
}


ah:AddSlider{
Name="Connect Pair Delay (ms)",
Min=100,
Max=3000,
Default=1000,
Callback=function(aF)
aq.ConnectDelay=aF/1000
end
}

ah:AddSlider{
Name="Connect Drag Time (ms)",
Min=100,
Max=2000,
Default=650,
Callback=function(aF)
aq.ConnectDragDuration=aF/1000
end
}

ah:AddSlider{
Name="Gear Turn Speed (ms)",
Min=0,
Max=150,
Default=30,
Callback=function(aF)
aq.GearDelay=aF/1000
end
}

ah:AddSection"Generator Helper"
ah:AddToggle{
Name="Generator Helper",
Description="Shows paths for Flow and Connect",
Callback=function(aF)
aq.HelperEnabled=aF
if not aF then
for aG in pairs(aE)do destroyGeneratorHelper(aG)end
end
end
}
ah:AddSlider{
Name="Helper Transparency",
Min=0,
Max=100,
Default=55,
Callback=function(aF)
aq.HelperTransparency=aF/100
end
}

local function applyImage(aF)
if not an or not aF then return end
local aG=aF:FindFirstChild"Container"and aF.Container:FindFirstChild"GridHolder"and aF.Container.GridHolder:FindFirstChild"Background"
if aG and aG:IsA"ImageLabel"then aG.Image=ao end
local aH=aF:FindFirstChild"Container"and aF.Container:FindFirstChild"GridHolder"and aF.Container.GridHolder:FindFirstChild"Grid"
if aH then for aI,aJ in ipairs(aH:GetChildren())do local aK=aJ:FindFirstChild"Button";if aK and aK:IsA"GuiObject"then aK.BackgroundTransparency=0.6 end end end
end

ah:AddSection"Background Changer"
ah:AddToggle{
Name="BG Changer (Image)",
Callback=function(aF)
an=aF
if aF then
local aG=r.PlayerGui:FindFirstChild"PuzzleUI"
if aG then applyImage(aG)end
ap=r.PlayerGui.ChildAdded:Connect(function(aH)if aH.Name=="PuzzleUI"then task.wait(0.1);applyImage(aH)end end)
else
if ap then ap:Disconnect();ap=nil end
end
end
}
ah:AddDropdown{Name="BG image",Options={"Nino Nakano","Ishowspeed","Astolfo","Nyansaken","Random Cosplayer"},Callback=function(aF)ao=as[aF];local aG=r.PlayerGui:FindFirstChild"PuzzleUI";if aG then applyImage(aG)end end}
ah:AddInput{Name="Custom BG image",SaveUserText=true,Callback=function(aF)ao=aF:match"%d+"and"rbxassetid://"..aF:match"%d+"or aF;local aG=r.PlayerGui:FindFirstChild"PuzzleUI";if aG then applyImage(aG)end end}

ah:AddSection"Interact"

local aF=function()

if ar.State.LoopThread then return end

ar.State.LoopThread=task.spawn(function()
while ar.Settings.AutoEnter or ar.Settings.AutoExit do

task.wait(0.2)

local aF=r.Character
local aG=aF and aF:FindFirstChild"HumanoidRootPart"
if not aG then continue end

local aH=aG.Position
local aI=r:FindFirstChild"PlayerGui"
local aJ=aI and aI:FindFirstChild"PuzzleUI"

local aK=z and FindTarget{Folder=z}
local aL=aK and aK:FindFirstChild"HumanoidRootPart"


if ar.Settings.AutoExit and aL then
local aM=aL.Position
local aN=(aM-aH).Magnitude

if aN<(ar.Settings.KillerDist or 30)then
if aJ then
local aO=aF:FindFirstChildOfClass"Humanoid"
if aO then

local aP=aH-aM
local aQ=aP.Magnitude>0.1 and aP.Unit or Vector3.zero
aO:Move(Vector3.new(aQ.X,0,aQ.Z))
task.wait(0.1+math.random(2,5)/100)
aO:Move(Vector3.zero)
end
end
continue
end
end


if ar.Settings.AutoEnter and not aJ then
local aM=B and B:FindFirstChild"Map"
if aM then
for aN,aO in ipairs(aM:GetChildren())do
local aP=aO:FindFirstChild"Main"
local aQ=aP and(aP:FindFirstChildOfClass"ProximityPrompt"or aP:FindFirstChild"Prompt")

if aQ and aQ:IsA"ProximityPrompt"and aQ.Enabled then
if(aH-aP.Position).Magnitude<11.5 then

aQ:InputHoldBegin()

task.wait(aQ.HoldDuration+0.1)
aQ:InputHoldEnd()
break
end
end
end
end
end
end

ar.State.LoopThread=nil
end)
end

ah:AddToggle{
Name='Auto Enter Generator',
Callback=function(aG)
ar.Settings.AutoEnter=aG
if aG then aF()end
end
}

ah:AddToggle{
Name='Auto Exit (when killer is near)',
Callback=function(aG)
ar.Settings.AutoExit=aG
if aG then aF()end
end
}

ah:AddSlider{
Name='Exit Distance',
Min=10,
Max=100,
Default=30,
Callback=function(aG)
ar.Settings.KillerDist=aG
end
}
end

local ai=ad:AddTab('Block','box')
do
local aj="Normal"
local ak="Guest1337"

local al={
Noli=Vector3.new(5,7,8),Slasher=Vector3.new(5,7,8),c00lkidd=Vector3.new(5,7,5.5),
["1x1x1x1"]=Vector3.new(5,7,8),JohnDoe=Vector3.new(5,7,8),Sixer=Vector3.new(5,7,8),
Nosferatu=Vector3.new(5,7,8),Azure=Vector3.new(5,7,8)
}
local am={Noli=-1.7,Slasher=-2.1,c00lkidd=-0.3,["1x1x1x1"]=-2,JohnDoe=-2.5,Sixer=0,Nosferatu=-2}
local an=Vector3.new(4.5,6,7.5)
local ao=Color3.new(1,0,0)local

ap, aq, ar, as={}, {}, {}, {}
local at,au,av

local aw,ax=0.5,120

local ay=RaycastParams.new()
ay.FilterType=Enum.RaycastFilterType.Exclude
local az=OverlapParams.new()
az.FilterType=Enum.RaycastFilterType.Include
local aA=CFrame.new(0,-2.5,0)*CFrame.Angles(0,0,math.rad(90))

local aB,aC,aD,aE=false,false,10,0
local aF,aG,aH

local aI=0.55
local aJ=0.12
local aK=0.04
local aL=0.25
local aM=4
local aN=0.30
local aO=14
local aP=0.35
local aQ=0.30
local aR=2.0
local aS=false

local aT={
Slasher={["112809109188560"]=true,["102228729296384"]=true},
}

local aU={
Slasher={"Slash","EnragedSlash"},
}

local aV={}

local aW,aX=math.sqrt,math.acos
local aY=Vector3.new

local aZ,a_,a0=Color3.new(1,0,0),Color3.new(0,1,0),Color3.new(0,0,1)
local a1=aY(0,1.5,0)

local a2,a3=0
local a4={}

local function extractNumericId(a5)
return a5 and tostring(a5):match"%d+"
end

local function fireRemoteBlock()
FireAbility((ak=="Guest1337")and"Block"or"Clone")
end

local function GetKillerRootPart(a5)
return a5 and(a5:FindFirstChild"HumanoidRootPart"or a5.PrimaryPart or a5:FindFirstChildWhichIsA("BasePart",true))
end

local function CollectKillerM1AnimIds(a5)
local a6={}
local a7={}
local a8=u:FindFirstChild"Killers"
a8=a8 and a8:FindFirstChild(a5)
if a8 then a7[#a7+1]=a8 end
local a9=u:FindFirstChild"Skins"
a9=a9 and a9:FindFirstChild"Killers"
a9=a9 and a9:FindFirstChild(a5)
if a9 then
for ba,bb in ipairs(a9:GetChildren())do a7[#a7+1]=bb end
end

for ba,bb in ipairs(a7)do
local bc=bb:FindFirstChild"Config"or bb:FindFirstChildWhichIsA"ModuleScript"
if bc then
local bd,be=pcall(require,bc)
if bd and type(be)=="table"and type(be.Animations)=="table"then
for bf,bg in ipairs(aU[a5])do
local bh=be.Animations[bg]
if type(bh)=="string"and bh:match"%d+"then
a6[bh:match"%d+"]=true
elseif type(bh)=="table"then
for bi,bj in pairs(bh)do
local bk=type(bj)=="string"and bj:match"%d+"
if bk then a6[bk]=true end
end
end
end
end
end
end
return a6
end

local function StartDragKiller(a5)
if aC or not a5 or not a5.Parent then return end

local a6=r.Character
if not a6 then return end

local a7=a6:FindFirstChild"HumanoidRootPart"
local a8=a6:FindFirstChildOfClass"Humanoid"
local a9=GetKillerRootPart(a5)
if not(a7 and a8 and a9)then return end

aC=true

local ba=a8.WalkSpeed
local bb=a8.JumpPower
local bc=a8.PlatformStand
local bd=a8.AutoRotate

a8.WalkSpeed=0
a8.JumpPower=0
a8.PlatformStand=false
a8.AutoRotate=false

local be=Instance.new"BodyVelocity"
be.MaxForce=aY(1e5,0,1e5)
be.Velocity=Vector3.zero
be.Parent=a7

local bf
bf=f.Heartbeat:Connect(function()

if not aC or not(a6 and a6.Parent and a5 and a5.Parent)then
if bf then bf:Disconnect();bf=nil end
if be and be.Parent then be:Destroy()end
if a8 and a8.Parent then
a8.WalkSpeed=ba
a8.JumpPower=bb
a8.PlatformStand=bc
a8.AutoRotate=bd
end
aC=false
return
end

a9=GetKillerRootPart(a5)
if not a9 then aC=false;return end

local bg,bh=a7.Position,a9.Position
local bi,bj=bh.X-bg.X,bh.Z-bg.Z
local bk=bi*bi+bj*bj

if bk>0.0001 then
local bl=math.sqrt(bk)
be.Velocity=aY(bi/bl*aD,0,bj/bl*aD)
a7.CFrame=CFrame.lookAt(bg,aY(bh.X,bg.Y,bh.Z))
else
be.Velocity=Vector3.zero
end

if(bh-bg).Magnitude<=2.0 then aC=false end
end)

task.delay(0.4,function()aC=false end)
end

local function UpdateAnimatorCache()
local a5=GetMyHumanoid()
aH=a5 and a5:FindFirstChildOfClass"Animator"or nil
end

local function SetupHDTConnections()
if aF then aF:Disconnect();aF=nil end
if aG then aG:Disconnect();aG=nil end
if not aB then return end

local function OnBlockAnimPlayed(a5)
if not aB or aC then return end
local a6=a5.Animation and a5.Animation.AnimationId:match"%d+"
if a6 and I.GuestBlockAnim[a6]then
local a7=FindTarget{Folder=z}
if a7 then
task.spawn(function()
if aE>0 then task.wait(aE)end
StartDragKiller(a7)
end)
end
end
end

local function HookAnimator(a5)
if aG then aG:Disconnect();aG=nil end
if a5 then aG=a5.AnimationPlayed:Connect(OnBlockAnimPlayed)end
end

aF=f.RenderStepped:Connect(function()
if not aB then return end
if not aH or not aH:IsDescendantOf(b)then
UpdateAnimatorCache()
HookAnimator(aH)
end
end)

if not aH or not aH:IsDescendantOf(b)then UpdateAnimatorCache()end
HookAnimator(aH)
end

local function GetInitialHitboxSize(a5)
return C.OverrideHitboxSizes and an or(al[a5]or an)
end

local function ApplyGlobalSizeToAll()
for a5,a6 in pairs(ar)do
a6:SetAttribute("BaseSize",GetInitialHitboxSize(a5.Name))
end
end

local function CreateWallCheckTracer(a5)
local a6=Instance.new"Part"
a6.Name="ForsakenWallTracer"
a6.Anchored,a6.CanCollide,a6.Massless,a6.CastShadow=true,false,true,false
a6.Material=Enum.Material.Neon
a6.Color=Color3.new(0,1,0)
a6.Transparency=1
a6.Size=Vector3.new(0.05,0.05,1)
a6.Parent=b:FindFirstChild"Camera"or b
return a6
end

local function CreateKillerHitbox(a5,a6)
if not a6 then return nil end
local a7=a5:FindFirstChild"ForsakenAttackHitbox"
if a7 then a7:Destroy()end

local a8=GetInitialHitboxSize(a5.Name)
local a9=Instance.new"Part"
a9.Name="ForsakenAttackHitbox"
a9.CanCollide,a9.Massless,a9.Anchored=false,true,true
a9.Material=Enum.Material.ForceField
a9.CastShadow,a9.Transparency=false,1
a9.Size=a8
a9:SetAttribute("BaseSize",a8)

local ba=Instance.new"Highlight"
ba.Name="HitboxHighlight"
ba.FillTransparency,ba.OutlineColor,ba.OutlineTransparency=1,ao,0
ba.Parent=a9

a9.Parent=a5
ar[a5]=a9
return a9
end

local function RemoveKillerHitbox(a5)
if ar[a5]then ar[a5]:Destroy();ar[a5]=nil end
if as[a5]and as[a5].Tracer then as[a5].Tracer:Destroy()end
as[a5]=nil
end

local function FireBlock(a5)
a5.blocked=true
local a6=(C.GlobalDelay or 0)/1000
if a6>0 then task.delay(a6,fireRemoteBlock)else fireRemoteBlock()end
end

local function RebuildWallExcludes(a5)
local a6={a5}
local a7=b.CurrentCamera
if a7 then a6[#a6+1]=a7 end
if z then
for a8,a9 in ipairs(z:GetChildren())do a6[#a6+1]=a9 end
end
for a8,a9 in ipairs(c:GetPlayers())do
if a9~=r and a9.Character then a6[#a6+1]=a9.Character end
end
ay.FilterDescendantsInstances=a6
end

local function IsWalledBetween(a5,a6)
local a7=a5.Position+a1
local a8=(a6.Position+a1)-a7
if a8.X*a8.X+a8.Y*a8.Y+a8.Z*a8.Z<0.01 then return false end
local a9=b:Raycast(a7,a8,ay)
return(a9 and a9.Instance and a9.Instance.CanCollide==true and a9.Instance.Transparency<0.8)or false
end

local function FacingDotNow(a5,a6,a7)
local a8=aW(a6*a6+a7*a7)
if a8<1e-4 then return nil end
local a9=aW(a5.X*a5.X+a5.Z*a5.Z)
if a9<1e-4 then return nil end
return(a5.X*a6+a5.Z*a7)/(a9*a8)
end

local function WillFaceSoon(a5,a6,a7)
if not a6 then return true end
if a6>=a7 then return true end
if not a5 then return false end
local a8=a5.AngVelSmooth or 0
if a8<aR or(a5.DotRateSmooth or 0)<=0 then return false end

local a9=function(a9)return a9>1 and 1 or(a9<-1 and-1 or a9)end
local ba=aX(a9(a6))-aX(a9(a7))
if ba<=0 then return true end
return ba/a8<=aQ
end

local function NewKillerState(a5)
return{
LastPosition=nil,LastLookX=nil,LastLookZ=nil,LastDotVal=nil,
CurrentSpeed=0,AngVelSmooth=0,DotRateSmooth=0,
SpinUntil=0,IsSpinning=false,
ZOffset=am[a5.Name]or 0,
WallCheckedAt=0,IsWalled=false,Tracer=nil,
Animators=nil,AnimatorsAt=0,LastAnimTrack=nil,LastAnimTime=0,
}
end

local function EnsureOverlapFilter(a5)
if a3~=a5 then
a3=a5
az.FilterDescendantsInstances={a5}
end
end

local function ShouldBlock(a5,a6,a7,a8,a9,ba,bb,bc,bd)
if not a5 then
local be=C.AutoBlocStuds or 12
if C.AntiSpin and ba then
be=be+(a6 and a6.CurrentSpeed or 0)*0.15+3
end
if a7*a7+a8*a8>be*be then return false end
if C.WallCheck and bb then return false end
return bd
end
return bc and bd and not(C.WallCheck and bb)
end

local function TryBlockNow(a5)
local a6=aq[a5]
if not a6 or a6.blocked then return end

local a7=r.Character
local a8=a7 and a7:FindFirstChild"HumanoidRootPart"
local a9=a5:FindFirstChild"HumanoidRootPart"
if not(a8 and a9)then return end

local ba=as[a5]
local bb=a9.CFrame.LookVector
local bc=a8.Position.X-a9.Position.X
local bd=a8.Position.Z-a9.Position.Z
local be=FacingDotNow(bb,bc,bd)
local bf=ba and ba.IsSpinning or false
local bg=(aj=="Anti Bait")

local bh,bi=false,true
if bg then
local bj=ar[a5]
if not bj then return end
EnsureOverlapFilter(a7)
bh=#b:GetPartsInPart(bj,az)>0
if(C.FacingCheck or C.VisFacing)and not(C.AntiSpin and bf)then
bi=WillFaceSoon(ba,be,0.2)
end
elseif C.NormalFaceCheck then
bi=WillFaceSoon(ba,be,(C.AntiSpin and bf)and-0.2 or 0.05)
end

local bj=C.WallCheck and IsWalledBetween(a9,a8)or false
if ShouldBlock(bg,ba,bc,bd,be,bf,bj,bh,bi)then
FireBlock(a6)
end
end

local function AttemptBlockForKiller(a5)
if not C.AutoBlockm1c then return end
local a6=tick()
local a7=aq[a5]
if a7 and(a6-a7.createdAt)<aJ then
a7.endTime=a6+aI
return
end
aq[a5]={createdAt=a6,endTime=a6+aI,blocked=false}
end

local function OnSoundPlayed(a5)
if not a5 or not a5.IsPlaying then return end
local a6=extractNumericId(a5.SoundId)
if not a6 or not I.AutoBlockTriggerSounds[a6]then return end

local a7=a5:FindFirstAncestorOfClass"Model"
if not(a7 and a7.Parent and a7.Parent.Name=="Killers")then return end

local a8=aT[a7.Name]
if a8 and a8[a6]then

if not(aS and a6=="112809109188560")then return end
end

if not C.AutoBlockm1c then return end

AttemptBlockForKiller(a7)
pcall(TryBlockNow,a7)
end

local function PollKillerAnims(a5,a6,a7)
local a8=aV[a5.Name]
if not a8 then return end

local a9=a6.Animators
if not a9 or a7-a6.AnimatorsAt>1 then
a9={}
for ba,bb in ipairs(a5:GetDescendants())do
if bb:IsA"Animator"then a9[#a9+1]=bb end
end
a6.Animators,a6.AnimatorsAt=a9,a7
end

for ba=1,#a9 do
local bb=a9[ba]:GetPlayingAnimationTracks()
for bc=1,#bb do
local bd=bb[bc]
local be=bd.Animation
if be and bd.TimePosition<=0.2 then
local bf=extractNumericId(be.AnimationId)
if bf and a8[bf]then
if a6.LastAnimTrack~=bd or a7-a6.LastAnimTime>aJ then
a6.LastAnimTrack,a6.LastAnimTime=bd,a7
if C.AutoBlockm1c then
AttemptBlockForKiller(a5)
pcall(TryBlockNow,a5)
end
end
end
end
end
end
end

local function OnHeartbeat()
local a5=tick()
local a6=a5-(av or a5)
if a6<=0 then a6=1.6666666666666665E-2 end
av=a5

local a7=r.Character
local a8=a7 and a7:FindFirstChild"HumanoidRootPart"
if not a8 or not z then return end

EnsureOverlapFilter(a7)
if a3~=a7 or a5-a2>=aL then
a2=a5
RebuildWallExcludes(a7)
end

if C.VisualizeRadius then
if not au then
au=Instance.new"Part"
au.Shape,au.Material=Enum.PartType.Cylinder,Enum.Material.Neon
au.Color,au.Transparency=aZ,0.8
au.Anchored,au.CanCollide,au.CastShadow=true,false,false
au.Parent=b
end
local a9=C.AutoBlocStuds or 12
au.Size=aY(0.1,a9*2,a9*2)
au.CFrame=a8.CFrame*aA
elseif au then
au:Destroy();au=nil
end

local a9=C.AntiSpin
local ba=C.VisAntiSpin
local bb=a9 or ba
local bc=C.VisWallCheck
local bd=C.WallCheck
local be=C.FacingCheck or C.VisFacing
local bf=C.VisFacing
local bg=C.SpeedPredict
local bh=C.SpeedPredictMultiplier or 0.15
local bi=C.NormalFaceCheck
local bj=(aj=="Anti Bait")

local bk=a4
for bl=1,#bk do
local bm=bk[bl]
local bn=bm:FindFirstChild"HumanoidRootPart"
if not bn then continue end

local bo=as[bm]
if not bo then
bo=NewKillerState(bm)
as[bm]=bo
end

if aU[bm.Name]then PollKillerAnims(bm,bo,a5)end

local bp=bn.Position
local bq=bo.LastPosition
if bq then
local br,bs=bp.X-bq.X,bp.Z-bq.Z
local bt=aW(br*br+bs*bs)/a6
if bt>ax then bt=bo.CurrentSpeed end
bo.CurrentSpeed=bo.CurrentSpeed*(1-aw)+bt*aw
end
bo.LastPosition=bp

local br=bn.CFrame.LookVector
local bs,bt=br.X,br.Z
local bu,bv=bo.LastLookX,bo.LastLookZ
if bu then
local bw=aW(bs*bs+bt*bt)
local bx=aW(bu*bu+bv*bv)
if bw>1e-4 and bx>1e-4 then
local by,bz=bs/bw,bt/bw
local bA,L=bu/bx,bv/bx
local M=by*bA+bz*L
if M>1 then M=1 elseif M<-1 then M=-1 end
local N=aX(M)/a6
if L*by-bA*bz<0 then N=-N end
if bb and(N>=aM or N<=-aM)then
bo.SpinUntil=a5+aN
end
if N>aO then N=aO
elseif N<-aO then N=-aO end
local O=N<0 and-N or N
bo.AngVelSmooth=bo.AngVelSmooth*(1-aP)+O*aP
end
end
bo.LastLookX,bo.LastLookZ=bs,bt
local bw=(bb and a5<bo.SpinUntil)or false
bo.IsSpinning=bw

local bx=a8.Position.X-bp.X
local by=a8.Position.Z-bp.Z
local bz=FacingDotNow(br,bx,by)
if bz and bo.LastDotVal then
local bA=(bz-bo.LastDotVal)/a6
if bA>30 then bA=30 elseif bA<-30 then bA=-30 end
bo.DotRateSmooth=bo.DotRateSmooth*(1-aP)+bA*aP
elseif not bz then
bo.DotRateSmooth=0
end
bo.LastDotVal=bz

local bA=aq[bm]

local L=false
if bd or bc then
if bc or(bA and not bA.blocked)then
if a5-bo.WallCheckedAt>=aK then
bo.WallCheckedAt=a5
bo.IsWalled=IsWalledBetween(bn,a8)
end
L=bo.IsWalled
end
local M=bo.Tracer
if bc then
if not M then
M=CreateWallCheckTracer(bm)
bo.Tracer=M
end
local N=a8.Position+a1
local O=bp+a1
local P=(O-N).Magnitude
M.Size=aY(0.05,0.05,P)
M.CFrame=CFrame.lookAt(N,O)*CFrame.new(0,0,-P*0.5)
M.Color=L and aZ or a_
M.Transparency=0
elseif M then
M.Transparency=1
end
elseif bo.Tracer then
bo.Tracer.Transparency=1
end

local M,N=false,true
local O=bj and ar[bm]or nil
if O then
local P=O:GetAttribute"BaseSize"or an
local Q,R=P.X,P.Z
if bg then R=R+bo.CurrentSpeed*bh end

local S
if a9 and bw then
Q,R=Q+12,R+4
S=bo.ZOffset*0.2+R*0.15
N=true
else
S=bo.ZOffset+R*0.5
if be and not WillFaceSoon(bo,bz,0.2)then N=false end
end

O.Size=aY(Q,P.Y,R)
O.CFrame=CFrame.lookAt(bp+br*S,bp+br*(S+1))

local T=O:FindFirstChild"HitboxHighlight"
if T then
T.OutlineColor=(ba and bw)and a0
or((bf and N)and a_ or ao)
end

if bA and not bA.blocked then
M=#b:GetPartsInPart(O,az)>0
end
O.Transparency,O.Color=0.5,M and a_ or ao
end

if bA then
if a5>bA.endTime then
aq[bm]=nil
elseif not bA.blocked then
local P=true
if not bj then
if bi then
P=WillFaceSoon(bo,bz,(a9 and bw)and-0.2 or 0.05)
end
else
P=N
end
if ShouldBlock(bj,bo,bx,by,bz,bw,L,M,P)then
FireBlock(bA)
end
end
end
end
end

local function SetupKiller(a5)
task.spawn(function()
if aU[a5.Name]then
aV[a5.Name]=CollectKillerM1AnimIds(a5.Name)
end
local a6=a5:WaitForChild("HumanoidRootPart",5)
if not a6 then return end
if aj=="Anti Bait"then CreateKillerHitbox(a5,a6)end
end)
end

o.sounds.on(OnSoundPlayed)

local function AutoBlock()
o.disconnectAll(ap);table.clear(aq)
for a5 in pairs(as)do RemoveKillerHitbox(a5)end
table.clear(ar);table.clear(as);table.clear(a4);table.clear(aV)

if at then at:Disconnect();at=nil end
if au then au:Destroy();au=nil end
if not C.AutoBlockm1c then return end

a3=nil
a2=0

at=f.Heartbeat:Connect(OnHeartbeat)

if z then
for a5,a6 in ipairs(z:GetChildren())do
a4[#a4+1]=a6
SetupKiller(a6)
end
table.insert(ap,z.ChildAdded:Connect(function(a5)
a4[#a4+1]=a5
SetupKiller(a5)
end))
table.insert(ap,z.ChildRemoved:Connect(function(a5)
for a6=#a4,1,-1 do
if a4[a6]==a5 then table.remove(a4,a6);break end
end
aq[a5]=nil
RemoveKillerHitbox(a5)
end))
end
end

local a5=ai:AddDropdown{
Name="Block Mode",Description='Normal (radius); Anti Bait (hitbox)',
Options={"Normal","Anti Bait"},Default=aj,
Callback=function(a5)aj=a5;AutoBlock()end
}

local a6=ai:AddDropdown{
Name="Auto Block Character",Options={"Guest1337","007n7"},Default="Guest1337",
Callback=function(a6)ak=a6 end
}

local a7
local a8={mobileButtonCreated=false,screenGui=nil,MobileButton=nil}

function createMobileAutoBlockButton()
if a8.mobileButtonCreated then return end
local a9=createMobileButton{
name="MobileAutoBlock",text=C.AutoBlockm1c and"BLOCK ON"or"BLOCK OFF",
position=UDim2.new(0.8,0,0.8,0),backgroundColor3=Color3.fromRGB(30,30,30),borderColor3=Color3.fromRGB(255,0,0),
onClick=function(a9)
C.AutoBlockm1c=not C.AutoBlockm1c
AutoBlock()
a9.Text=C.AutoBlockm1c and"BLOCK ON"or"BLOCK OFF"
if a7 then a7:SetState(C.AutoBlockm1c)end
end,
onClose=function()
a8.mobileButtonCreated=false
if a8.screenGui then a8.screenGui:Destroy();a8.screenGui=nil end
end
}
if a9 then
a8.screenGui,a8.MobileButton,a8.mobileButtonCreated=a9.gui,a9.button,true
end
end

a7=ai:AddToggle{
Name='Auto block',Description='Auto block when killer attacks',Default=C.AutoBlockm1c,
Callback=function(a9)
C.AutoBlockm1c=a9;AutoBlock()
if pcall(function()return k.TouchEnabled end)then
if a9 and not a8.mobileButtonCreated then createMobileAutoBlockButton()
elseif a8.mobileButtonCreated and a8.MobileButton then
a8.MobileButton.Text=a9 and"BLOCK ON"or"BLOCK OFF"
end
end
end
}

local a9=ai:AddKeybind{
Name="Auto Block Keybind",
Callback=function()
if a7 then a7:Toggle()end
end
}

local ba=ai:AddToggle{Name='Visualize Auto Block Radius',Default=C.VisualizeRadius,Callback=function(ba)C.VisualizeRadius=ba end}
local bb=ai:AddSlider{
Name='Auto block Radius (studs)',Min=5,Max=20,Default=C.AutoBlocStuds or 12,
Callback=function(bb)
C.AutoBlocStuds=bb
if au then au.Size=Vector3.new(0.1,bb*2,bb*2)end
end
}

local bc=ai:AddToggle{Name='Normal Mode Face Check',Default=C.NormalFaceCheck,Callback=function(bc)C.NormalFaceCheck=bc end}
local bd=ai:AddSlider{Name='Global Auto Block Delay (ms)',Min=0,Max=200,Default=C.GlobalDelay or 0,Callback=function(bd)C.GlobalDelay=bd end}

function FAKEblock_FUNC()
local be=r.Character or r.CharacterAdded:Wait()
local bf="rbxassetid://72722244508749"

if be.Name=="Guest1337"and be:GetAttribute"SkinNameDisplay"and be:GetAttribute"SkinNameDisplay"~=""then
local bg=be:GetAttribute"SkinNameDisplay"
local bh=u and u:FindFirstChild"Skins"and u.Skins:FindFirstChild"Survivors"and u.Skins.Survivors:FindFirstChild"Guest1337"
if bh then
for bi,bj in pairs(bh:GetChildren())do
if bj:FindFirstChild"Config"then
local bk,bl=pcall(require,bj.Config)
if bk and bl and bl.DisplayName==bg and bl.Animations and bl.Animations.Block then
bf=bl.Animations.Block
break
end
end
end
end
end

local bg=be:WaitForChild"Humanoid":WaitForChild"Animator"
local bh=Instance.new"Animation"
bh.AnimationId=bf
local bi=bg:LoadAnimation(bh)
if bi then bi:Play()end
end

local be=ai:AddButton{Name="Fake Block",Callback=FAKEblock_FUNC}
local bf=ai:AddKeybind{Name="Fake Block Keybind",Callback=FAKEblock_FUNC}

local bg,bh=false
function createMobileFakeBlockButton()
if bg then return end
local bi=createMobileButton{
name="MobileFakeBlock",text="BLOCK",position=UDim2.new(0.8,0,0.6,0),
backgroundColor3=Color3.fromRGB(30,30,30),borderColor3=Color3.fromRGB(255,120,0),
onClick=FAKEblock_FUNC,
onClose=function()bg=false;bh=nil;C.MobileFakeBlockEnabled=false end
}
if bi then bh,bg=bi.button,true end
end

local bi=ai:AddToggle{
Name='Mobile Fake Block Button',Default=C.MobileFakeBlockEnabled,
Callback=function(bi)
C.MobileFakeBlockEnabled=bi
if bi and k.TouchEnabled then createMobileFakeBlockButton()
elseif bh and bh.Parent then bh.Text="BLOCK"end
end
}

ai:AddList{Name="Main Settings",Elems={a5,a6,a7,a9,ba,bb,bc,bd,be,bf,bi}}

local bj={}
for bk,bl in ipairs{
{"Speed Predict (Z-Expansion)","SpeedPredict"},{"Wall Check","WallCheck"},{"Vis Wall Check","VisWallCheck"},
{"Facing Check","FacingCheck"},{"Vis Facing Check","VisFacing"},{"Anti Spin","AntiSpin"},{"Vis Anti Spin","VisAntiSpin"}
}do
bj[bk]=ai:AddToggle{Name=bl[1],Default=C[bl[2] ],Callback=function(bm)C[bl[2] ]=bm end}
end
local bk=ai:AddSlider{Name='Speed Predict Multiplier',Min=0.1,Max=2.00,Default=C.SpeedPredictMultiplier,Callback=function(bk)C.SpeedPredictMultiplier=bk end}

ai:AddList{Name="Anti Bait Protection",Elems={bj[1],bk,bj[2],bj[3],bj[4],bj[5],bj[6],bj[7]}}

local bl=ai:AddToggle{Name='Override Default Sizes',Callback=function(bl)C.OverrideHitboxSizes=bl;ApplyGlobalSizeToAll()end}
local bm=ai:AddColorPicker{
Name="Outline Color",Default=ao,
Callback=function(bm)
ao=bm
for bn,bo in pairs(ar)do
local bp=bo:FindFirstChild"HitboxHighlight"
if bp then bp.OutlineColor=bm end
end
end
}

local bn=ai:AddSlider{Name="Width (X) - Global",Min=1,Max=20,Default=an.X,Callback=function(bn)an=Vector3.new(bn,an.Y,an.Z);if C.OverrideHitboxSizes then ApplyGlobalSizeToAll()end end}
local bo=ai:AddSlider{Name="Height (Y) - Global",Min=1,Max=20,Default=an.Y,Callback=function(bo)an=Vector3.new(an.X,bo,an.Z);if C.OverrideHitboxSizes then ApplyGlobalSizeToAll()end end}
local bp=ai:AddSlider{Name="Length (Z) - Global",Min=1,Max=20,Default=an.Z,Callback=function(bp)an=Vector3.new(an.X,an.Y,bp);if C.OverrideHitboxSizes then ApplyGlobalSizeToAll()end end}

ai:AddList{Name="HitBox Settings",Elems={bl,bm,bn,bo,bp}}


local bq=ai:AddToggle{
Name="Hitbox Dragging Tech",CurrentValue=aB,
Callback=function(bq)
aB=bq
if bq then
SetupHDTConnections()
HDT_CharAddedConn=r.CharacterAdded:Connect(function()task.wait(0.5);SetupHDTConnections()end)
else
if aF then aF:Disconnect();aF=nil end
if HDT_CharAddedConn then HDT_CharAddedConn:Disconnect();HDT_CharAddedConn=nil end
aC=false
end
end,
}
local br=ai:AddSlider{Name="Dragging Speed",Min=5,Max=20,Default=aD,Callback=function(br)aD=br end}
local bs=ai:AddSlider{Name="Start Delay (Seconds)",Min=0,Max=2,Default=aE,Callback=function(bs)aE=bs end}

ai:AddList{Name="Hitbox Dragging",Elems={bq,br,bs}}

local bt=false

local function isPunchAnimPlaying()
local bu=r.Character
local bv=bu and bu:FindFirstChildOfClass"Humanoid"
local bw=bv and bv:FindFirstChildOfClass"Animator"
if not bw then return false end

for bx,by in ipairs(bw:GetPlayingAnimationTracks())do
local bz=by.Animation
local bA=bz and bz.AnimationId:match"%d+$"
if bA and I.GuestPunchAnim[bA]then return true end
end
return false
end

local function CHECK_KILLER_DISTANCE()
local bu=GetMyRoot()
if not bu or not z then return false end
for bv,bw in ipairs(o.Roster.killers())do
local bx=bw:FindFirstChild"HumanoidRootPart"
if bx and(bx.Position-bu.Position).Magnitude<(C.AutoPunchStuds or 15)then
return true
end
end
return false
end

local function executePunchRemote()
FireAbility"Punch"
task.spawn(function()
startUnifiedRotation("Punch",C.AutoPunch_method)
task.wait(0.45)
stopUnifiedRotation"Punch"
end)
end

function ManageCombatLoop()
if not C.AutoParry and not C.AnimCheck then
bt=false
stopUnifiedRotation"Punch"
return
end

if bt then return end
bt=true

task.spawn(function()
local bu,bv,bw

while bt and(C.AutoParry or C.AnimCheck)do
local bx=r.Character

if not(bu and bu.Parent)then
local by=r.PlayerGui:FindFirstChild"MainUI"
local bz=by and by:FindFirstChild"AbilityContainer"
bu=bz and bz:FindFirstChild"Punch"
bv=bu and bu:FindFirstChild"AbilityName"
bw=bu and bu:FindFirstChild"CooldownTime"
end

if bx and bu and bv then

if C.AnimCheck then
if isPunchAnimPlaying()then
task.spawn(function()
startUnifiedRotation("Punch",C.AutoPunch_method)
task.wait(0.45)
stopUnifiedRotation"Punch"
end)
task.wait(0.45)
end
end

if C.AutoParry then
if bw and bw.Text==""then
local by=bv:FindFirstChildOfClass"UIStroke"
if by and CHECK_KILLER_DISTANCE()then
task.spawn(function()
if C.PunchDelay and C.PunchDelay>0 then
task.wait(C.PunchDelay/1000)
end
if bt and C.AutoParry and CHECK_KILLER_DISTANCE()then
executePunchRemote()
end
end)
task.wait(0.5)
end
end
end

end
task.wait(0.05)
end
bt=false
end)
end

local bu=ai:AddDropdown{
Name='Aim method',
Options={"HumanoidRoot Lock","HumanoidRoot Lock + Camera Lock"},
Default=C.AutoPunch_method,
Callback=function(bu)C.AutoPunch_method=bu end
}

local bv=ai:AddToggle{
Name='Auto Parry',
Callback=function(bv)
C.AutoParry=bv
ManageCombatLoop()
end
}

local bw=ai:AddToggle{
Name='Aim On Punch',
Description='Aim activates only when you punch manually',
Callback=function(bw)
C.AnimCheck=bw
ManageCombatLoop()
end
}

local bx
local by
local function setupSuperPunch(bz)
if bx then bx:Disconnect();bx=nil end
if not C.SuperPunch or not bz or bz.Name~="Guest1337"then return end
local bA=bz:WaitForChild("Humanoid",5)
local L=bA and(bA:FindFirstChildOfClass"Animator"or bA:WaitForChild("Animator",3))
if not L then return end
bx=L.AnimationPlayed:Connect(function(M)
local N=M.Animation
local O=N and N.AnimationId:match"%d+$"
if not O or not I.GuestPunchAnim[O]then return end
task.delay(0.62,function()
if not C.SuperPunch or r.Character~=bz then return end
local P=bz:FindFirstChild"HumanoidRootPart"
local Q=P and(P:FindFirstChild"RootAttachment"or P:FindFirstChildWhichIsA"Attachment")
if not P or not Q then return end
local R=Instance.new"LinearVelocity"
R.Name="CursedsakenSuperPunch"
R.Attachment0=Q
R.RelativeTo=Enum.ActuatorRelativeTo.World
R.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane
R.PrimaryTangentAxis=Vector3.xAxis
R.SecondaryTangentAxis=Vector3.zAxis
R.MaxForce=math.huge
local S=os.clock()+0.22
R.Parent=P
while R.Parent and os.clock()<S do
local T=P.CFrame.LookVector
R.PlaneVelocity=Vector2.new(T.X,T.Z)*100
f.Heartbeat:Wait()
end
if R then R:Destroy()end
end)
end)
end

local bz=ai:AddToggle{
Name="Super Punch",
Description="Fixed medium forward lunge during Guest punch",
Default=C.SuperPunch,
Callback=function(bz)
C.SuperPunch=bz
if bx then bx:Disconnect();bx=nil end
if by then by:Disconnect();by=nil end
if bz then
setupSuperPunch(r.Character)
by=r.CharacterAdded:Connect(function(bA)
task.wait(0.5)
setupSuperPunch(bA)
end)
end
end
}

local bA=ai:AddSlider{
Name='Auto Parry Studs',
Min=5,
Max=20,
Default=C.AutoPunchStuds,
Callback=function(bA)C.AutoPunchStuds=bA end
}

local L=ai:AddSlider{
Name='Parry Delay (ms)',
Min=0,
Max=1000,
Callback=function(L)C.PunchDelay=L end
}

ai:AddList{
Name="Auto Parry",
Elems={bu,bv,bw,bz,bA,L}
}

local M,N,O=false
local P,Q

local function setupCharacter(R)
P=R:WaitForChild"Humanoid"
Q=R:WaitForChild"HumanoidRootPart"
end

local function getNearestKiller()
if not Q or not z then return nil end
local R,S=math.huge
for T,U in ipairs(o.Roster.killers())do
local V=U:FindFirstChild"HumanoidRootPart"
if V then
local W=(V.Position-Q.Position).Magnitude
if W<R then R,S=W,V end
end
end
return S
end

local function chargeUpdateLoop()
if not r.Character or not P or not Q then return end
if r.Character:FindFirstChild"SpeedMultipliers"and r.Character.SpeedMultipliers:FindFirstChild"Guest1337Charge"then
M=true
if C.ChargeControl or C.ChargeAim then f:UnbindFromRenderStep"GuestCharging"end
local R=false

if C.ChargeAim then
local S=getNearestKiller()
if S then
P.AutoRotate=true
local T=Vector3.new(S.Position.X,Q.Position.Y,S.Position.Z)
Q.CFrame=CFrame.new(Q.Position,T)
local U=T-Q.Position
if U.Magnitude>0.05 then
P:Move(U.Unit)
end
R=true
end
end

if not R and C.ChargeControl then
P.AutoRotate=true
local S=workspace.CurrentCamera and workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0,0,-1)
local T=Vector3.new(S.X,0,S.Z)
T=T.Magnitude>0 and T.Unit or Q.CFrame.LookVector
P:Move(P.MoveDirection.Magnitude>0 and P.MoveDirection or T)
R=true
end
if not R then P.AutoRotate=true end
else
if M then
M=false
if P then
P.AutoRotate=true
P:Move(Vector3.zero)
end
end
end
end

local function updateConnections()
if C.ChargeControl or C.ChargeAim then
if r.Character then setupCharacter(r.Character)end
if not O then O=r.CharacterAdded:Connect(setupCharacter)end
if not N then N=f.RenderStepped:Connect(chargeUpdateLoop)end
else
if N then N:Disconnect()N=nil end
if O then O:Disconnect()O=nil end
if M and P then P.AutoRotate=true P:Move(Vector3.zero)end
M,P,Q=false,nil,nil
end
end

local R=ai:AddToggle{Name='Charge Control',Callback=function(R)C.ChargeControl=R updateConnections()end}
local S=ai:AddToggle{Name='Charge Aim',Callback=function(S)C.ChargeAim=S updateConnections()end}
ai:AddList{Name="Charge",Elems={R,S}}

local T,U,V=false,Color3.new(1,0,0),Color3.new(0,1,0)local
W, X, Y, Z={}, {}, {}

local function OnVisSoundPlayed(_)
if not _ or not _.IsPlaying then return end
if extractNumericId(_.SoundId)and I.AutoBlockTriggerSounds[extractNumericId(_.SoundId)]then
local bB=_:FindFirstAncestorOfClass"Model"
if bB and bB.Parent and bB.Parent.Name=="Killers"then X[bB]=tick()+0.55 end
end
end

o.sounds.on(OnVisSoundPlayed)

local function ToggleVisualizer()
for bB,_ in ipairs(Y)do pcall(function()_:Disconnect()end)end
table.clear(Y)
for bB,_ in pairs(W)do if _ and _.Parent then pcall(function()_:Destroy()end)end end
table.clear(W)table.clear(X)
if Z then Z:Disconnect()Z=nil end
if not T then return end

Z=f.Heartbeat:Connect(function()
if not z then return end
for bB,_ in ipairs(z:GetChildren())do
local bC=_:FindFirstChild"HumanoidRootPart"
if not bC or not bC.Parent then continue end
local bD=W[_]
if bD and not bD.Parent then W[_]=nil bD=nil end

if not bD then
bD=Instance.new"Part"
bD.Name,bD.CanCollide,bD.Massless,bD.Anchored="VisIndicatorHitbox",false,true,true
bD.Material,bD.CastShadow,bD.Transparency=Enum.Material.ForceField,false,0.6
local bE=Instance.new"Highlight"
bE.Name,bE.FillTransparency,bE.OutlineTransparency,bE.Parent="VisHighlight",1,0,bD
bD.Parent=_ W[_]=bD
end

pcall(function()
local bE=al[_.Name]or Vector3.new(4.5,6,7.5)
bD.Size=bE
local bF=(am[_.Name]or 0)+(bE.Z/2)
bD.CFrame=CFrame.lookAt(bC.Position+bC.CFrame.LookVector*bF,bC.Position+bC.CFrame.LookVector*(bF+1))
local bG=(X[_]and tick()<X[_])and V or U
bD.Color=bG
if bD:FindFirstChild"VisHighlight"then bD.VisHighlight.OutlineColor=bG end
end)
end
end)

if z then
table.insert(Y,z.ChildRemoved:Connect(function(bB)if W[bB]then pcall(function()W[bB]:Destroy()end)W[bB]=nil end X[bB]=nil end))
end
end

ai:AddToggle{Name='Enable Attack Visualizer (Legit)',Default=T,Callback=function(bB)T=bB ToggleVisualizer()end}

local bB,bC
local function togglePingChecker(bD)
if not bD then
if bB then bB:Disconnect()bB=nil end
if bC then bC:Destroy()bC=nil end
return
end
if bC then return end

bC=Instance.new("ScreenGui",e)
bC.Name,bC.ResetOnSpawn="PingChecker",false
local bE=Instance.new("Frame",bC)
bE.Size,bE.Position,bE.BackgroundColor3,bE.BackgroundTransparency,bE.BorderSizePixel=UDim2.new(0,140,0,45),UDim2.new(1,-160,0,20),Color3.fromRGB(15,15,15),0.1,0
Instance.new("UICorner",bE).CornerRadius=UDim.new(0,16)
Instance.new("UIStroke",bE).Color=Color3.fromRGB(10,200,80)

local bF=Instance.new("TextLabel",bE)
bF.Size,bF.BackgroundTransparency,bF.TextColor3,bF.TextSize,bF.Font=UDim2.new(1,0,1,0),1,Color3.fromRGB(30,230,110),20,Enum.Font.GothamBold

local bG=0
bB=f.Heartbeat:Connect(function()
if os.clock()-bG>=1 then
bG=os.clock()
local _,bH=pcall(function()return math.round(r:GetNetworkPing()*1000)end)
bF.Text="Ping: "..(_ and bH or"0").." ms"
end
end)
end

ai:AddToggle{Name="Show Ping Checker",Callback=function(bD)togglePingChecker(bD)end}
end

local aj=ad:AddTab('Survivors','Survivor')

local ak=function()end

do

local al={
AutoLMS=false,
AutoInvis=false,
LMSConnections={},
InvisConnections={},
Zero007Ability="c00lgui"
}

local function checkSurvivors()
if not al.AutoLMS then return end

local am=workspace.Players.Survivors:GetChildren()
if#am~=1 then return end

local an=am[1]

if an.Name=="007n7"then
FireAbility(al.Zero007Ability)
elseif an.Name=="Noob"then
FireAbility"Ghostburger"
end
end

local function connectLMS()
if next(al.LMSConnections)then return end

al.LMSConnections.Added=workspace.Players.Survivors.ChildAdded:Connect(checkSurvivors)
al.LMSConnections.Removed=workspace.Players.Survivors.ChildRemoved:Connect(checkSurvivors)
end

local function disconnectLMS()
for am,an in pairs(al.LMSConnections)do
an:Disconnect()
end
table.clear(al.LMSConnections)
end

local am=aj:AddToggle{
Name='LMS auto ability',
Description='Noob, 007n7',
Callback=function(am)
al.AutoLMS=am
if am then
connectLMS()
checkSurvivors()
else
disconnectLMS()
end
end
}

local an=aj:AddDropdown{
Name='007n7 ability',
Options={"Clone","c00lgui"},
Default="c00lgui",
Callback=function(an)
al.Zero007Ability=an
end
}

local function HandleUndetectable(ao)
if not ao then return end

if al.InvisConnections.Attribute then
al.InvisConnections.Attribute:Disconnect()
al.InvisConnections.Attribute=nil
end

al.InvisConnections.Attribute=ao:GetAttributeChangedSignal"Undetectable":Connect(function()
if PlayerTeam()=="Killers"then return end
if not al.AutoInvis then return end

local ap=ao:GetAttribute"Undetectable"==true

C.Invisibility=ap
invisibility()
end)

if al.AutoInvis then
C.Invisibility=(ao:GetAttribute"Undetectable"==true)
invisibility()
end
end

local function ToggleAutoInvis(ao)
al.AutoInvis=ao

if ao then
if r.Character then
HandleUndetectable(r.Character)
end
al.InvisConnections.CharacterAdded=r.CharacterAdded:Connect(HandleUndetectable)
else
for ap,aq in pairs(al.InvisConnections)do
aq:Disconnect()
al.InvisConnections[ap]=nil
end

C.Invisibility=false
invisibility()
end
end

local ao=aj:AddToggle{
Name='Auto Invis when ability (Rage)',
Callback=function(ao)
ToggleAutoInvis(ao)
end
}

aj:AddList{
Name="Auto undetect",
Elems={an,am,ao}
}

local ap={
Play=function()end,
Stop=function()end,
AdjustSpeed=function()end,
Length=1
}

local aq={
Shoot=false,
Punch=false,
Block=false,
Cola=false,
Sentry=false,
Dispenser=false,
Crystal=false,
Axe=false
}

local function applyGhostToAnimations(ar,as,at)
if not ar.Animations then return end
if not ar._realAnims then
ar._realAnims={}
for au,av in pairs(ar.Animations)do
ar._realAnims[au]=av
end
end
if at then
for au,av in ipairs(as)do
if ar.Animations[av]then ar.Animations[av]=ap end
end
else
for au,av in pairs(ar._realAnims)do
ar.Animations[au]=av
end
end
end

local function initAbilityHook(ar,as,at,au)
if aq[as]then return end

local av=o.tryRequire(ar)

if av and type(av)=="table"and av.Abilities and av.Abilities[as]then
local aw=av.Abilities[as]
local ax=aw.Callback

if type(ax)~="function"then return end

local ay
ay=hookfunction(ax,function(az,...)
if not f:IsServer()then
applyGhostToAnimations(az,at,C[au])
end
if type(ay)=="function"then
return ay(az,...)
end
end)

if type(ay)=="function"then
aq[as]=true
end
end
end

local ar
pcall(function()
ar=u.Survivors.Guest1337.Behavior
end)

local as=aj:AddToggle{Name="Ghost Punch",Callback=function(as)C.GhostPunch=as if as then initAbilityHook(ar,"Punch",{"Punch","ParryPunch"},"GhostPunch")end end}
local at=aj:AddToggle{Name="Ghost Block",Callback=function(at)C.GhostBlock=at if at then initAbilityHook(ar,"Block",{"Block"},"GhostBlock")end end}

local au

pcall(function()
au=u.Survivors.JaneDoe.Behavior
end)

local av=aj:AddToggle{
Name="Ghost Crystal Pitch",
Callback=function(av)
C.GhostCrystalPitch=av
if au then
initAbilityHook(au,"Crystal",{"CrystalThrowCharge","CrystalThrow"},"GhostCrystalPitch")
end
end
}

local aw=aj:AddToggle{
Name="Ghost Hatchet",
Callback=function(aw)
C.GhostHatchet=aw
if au then
initAbilityHook(au,"Axe",{"Axe"},"GhostHatchet")
end
end
}

local ax

pcall(function()
ax=u.Survivors.Chance.Behavior
end)

local ay=aj:AddToggle{
Name="Ghost Shoot",
Callback=function(ay)
C.GhostShoot=ay
if ay then initAbilityHook(ax,"Shoot",{"AimGun","GunFire","GunExplode","GunFail"},"GhostShoot")end
end
}

aj:AddList{
Name="Ghost abilities",
Elems={as,at,av,aw,ay}
}

local az=false
local aA,aB

local function isMobileDevice()
return r:GetAttribute"Device"=="Mobile"or(k.TouchEnabled and not k.KeyboardEnabled)
end

local function getClosestKiller(aC)
local aD=r.Character and r.Character:FindFirstChild"HumanoidRootPart"
if not aD then return nil end
local aE,aF=aC or math.huge

for aG,aH in ipairs(z:GetChildren())do
local aI=aH:FindFirstChild"HumanoidRootPart"
local aJ=aH:FindFirstChild"Humanoid"
if aI and aJ and aJ.Health>0 then
local aK=(aI.Position-aD.Position).Magnitude
if aK<aE then
aE=aK
aF=aI
end
end
end
return aF
end

local function HookJaneDoe()
if az then return end

local aC,aD=pcall(require,au)

if aC and type(aD)=="table"then

if aD.Abilities and aD.Abilities.Crystal then
aA=hookfunction(aD.Abilities.Crystal.Callback,function(aE,aF)
if aE and aE.Config and aE.Config.Crystal then
aE.Config.Crystal.MaximumHoldTime=C.JaneInfHold and math.huge or 3
aE.Config.Crystal.MaxChargeTime=C.JaneAutoMaxCharge and 0.01 or 2
aE.Config.Crystal.MinChargeTime=C.JaneAutoMaxCharge and 0.01 or 0.5
end

if aF==true then
if C.JaneCrystalAim and not K.CrystalAim then
K.CrystalAim=f.RenderStepped:Connect(function()
if not aE.State or not aE.State.IsCrystalEquipped then
stopUnifiedRotation"CrystalAim"
return
end

local aG=r.Character and r.Character:FindFirstChild"HumanoidRootPart"
local aH=getClosestKiller(150)

if aG and aH then
local aI=(aH.Position-aG.Position)
local aJ=Vector3.new(aI.X,0,aI.Z)
if aJ.Magnitude>0.05 then
local aK=aJ.Unit
aG.CFrame=aG.CFrame:Lerp(CFrame.lookAt(aG.Position,aG.Position+aK),0.3)

if isMobileDevice()or(C.JaneAimMethod and C.JaneAimMethod:find"Camera")then
local aL=workspace.CurrentCamera
if aL then
aL.CFrame=aL.CFrame:Lerp(CFrame.lookAt(aL.CFrame.Position,aH.Position),0.3)
end
end
end
end
end)
end
else
stopUnifiedRotation"CrystalAim"
end

if type(aA)=="function"then
return aA(aE,aF)
end
end)
end

if aD.Abilities and aD.Abilities.Axe then
aB=hookfunction(aD.Abilities.Axe.Callback,function(aE,...)
if C.JaneAxeAim then
local aF=tick()
local aG
aG=f.RenderStepped:Connect(function()
if tick()-aF>0.6 then
if aG then aG:Disconnect()end
return
end

local aH=r.Character and r.Character:FindFirstChild"HumanoidRootPart"
local aI=getClosestKiller(60)
if aH and aI then
local aJ=(aI.Position-aH.Position)
local aK=Vector3.new(aJ.X,0,aJ.Z)
if aK.Magnitude>0.05 then
local aL=aK.Unit
aH.CFrame=aH.CFrame:Lerp(CFrame.lookAt(aH.Position,aH.Position+aL),0.4)

if isMobileDevice()or(C.JaneAimMethod and C.JaneAimMethod:find"Camera")then
local aM=workspace.CurrentCamera
if aM then
aM.CFrame=aM.CFrame:Lerp(CFrame.lookAt(aM.CFrame.Position,aI.Position),0.4)
end
end
end
end
end)
end
if type(aB)=="function"then
return aB(aE,...)
end
end)
end

az=true
end
end

local aC=aj:AddToggle{
Name='Infinite Crystal Hold',
Callback=function(aC)
C.JaneInfHold=aC
HookJaneDoe()
end
}

local aD=aj:AddToggle{
Name='Instant max Charge Crystal',
Callback=function(aD)
C.JaneAutoMaxCharge=aD
HookJaneDoe()
end
}

local aE=aj:AddDropdown{
Name='Jane Doe Aim Method',
Options={"HumanoidRoot Lock","Camera Lock","HumanoidRoot Lock + Camera Lock"},
Default="HumanoidRoot Lock + Camera Lock",
Callback=function(aE)C.JaneAimMethod=aE end
}

local aF=aj:AddToggle{
Name='Crystal Pitch Aimbot',
Callback=function(aF)
C.JaneCrystalAim=aF
if aF then
ak()
else
stopUnifiedRotation"CrystalAim"
end
end
}

local aG=aj:AddToggle{
Name='Hatchet Aimbot',
Callback=function(aG)
C.JaneAxeAim=aG
if aG then
HookJaneDoe()
end
end
}

aj:AddList{
Name="Jane Doe",
Elems={aC,aD,aE,aF,aG}
}

local aH=0
local aI
local aJ=false

local aK
local aL

local function getPizzaTarget(aM)
local aN
local aO=C.PizzaTargetLowestHP and math.huge or math.huge
local aP=50

for aQ,aR in ipairs(A:GetChildren())do
if aR~=aM then
local aS=aR:FindFirstChild"HumanoidRootPart"
local aT=aR:FindFirstChild"Humanoid"

if aS and aT and aT.Health>0 then
local aU=(aM.HumanoidRootPart.Position-aS.Position).Magnitude

if aU<=aP then
if C.PizzaTargetLowestHP then
local aV=aT.Health/aT.MaxHealth
if aV<aO then
aO=aV
aN=aS
end
else
if aU<aO then
aO=aU
aN=aS
end
end
end
end
end
end
return aN
end

local aM

local function ToggleElliotHook(aN)
if aN then
if not aK then
local aO,aP=pcall(function()
return require(d.Assets.Survivors.Elliot.Behavior)
end)
if aO and aP then
aK=aP
end
end

if aK
and aK.Abilities
and aK.Abilities.ThrowPizza
and aK.Abilities.ThrowPizza.Callback then

if not aM then
aM=hookfunction(
aK.Abilities.ThrowPizza.Callback,
function(aO,aP)
local aQ=r.Character
if aQ then
aL=getPizzaTarget(aQ)
if aL then
aH=tick()+0.6
end
end

if type(aM)=="function"then
return aM(aO,aP)
end
end
)
end
end
else
aL=nil
end
end

local function StartPizzaAimbot()
if aI then
aI:Disconnect()
end

aI=f.RenderStepped:Connect(function()
if tick()>aH or not aL or not aL.Parent then
aL=nil
return
end

local aN=r.Character
if not aN or aN.Name~="Elliot"then return end

local aO=aN:FindFirstChild"HumanoidRootPart"
if not aO then return end

local aP=aL.Parent:FindFirstChild"Humanoid"
local aQ=aP and(aP.MoveDirection*aP.WalkSpeed)or Vector3.new(0,0,0)

local aR=(aO.Position-aL.Position).Magnitude

local aS=C.PizzaSpeed
local aT=aR/aS

local aU=aT+C.PizzaPrediction

local aV=aL.Position+(aQ*aU)

local aW=workspace.Gravity or 196.2
local aX=0.5*aW*(aT^2)*0.2
aV=aV+Vector3.new(0,aX,0)

local aY=C.PizzaSmoothness

if C.PizzaLockMode=="Camera Lock"or C.PizzaLockMode=="HumanoidRoot Lock + Camera Lock"then
t.CFrame=t.CFrame:Lerp(CFrame.lookAt(t.CFrame.Position,aV),aY)
end

if C.PizzaLockMode=="HumanoidRoot Lock"or C.PizzaLockMode=="HumanoidRoot Lock + Camera Lock"then
local aZ=(aV-aO.Position)
aZ=Vector3.new(aZ.X,0,aZ.Z)
if aZ.Magnitude>=0.1 then
local a_=CFrame.lookAt(aO.Position,aO.Position+aZ.Unit)
aO.CFrame=aO.CFrame:Lerp(a_,aY)
end
end
end)
end

local function StopPizzaAimbot()
if aI then
aI:Disconnect()
aI=nil
end
end

function o.elliotSpeedMetadata()
return{
NoStack={buffer.fromstring"\x03\r\x00\x00\x00HitSpeedBonus"},
MaxLevel=buffer.fromstring"\x02\x00\x00\x00\x00\x00\x00$@",
Description=buffer.fromstring"\x03Q\x00\x00\x00Increases your movement speed.\nEvery level of this status increases speed by 10%.",
Duration=buffer.fromstring"\x02\x00\x00\x00\x00\x00\x00\b@",
Stackable=buffer.fromstring"\x01\x00",
Level=buffer.fromstring"\x02\x00\x00\x00\x00\x00\x00\b@"
}
end

local function StartInfRushHour()
if aJ then return end
aJ=true

task.spawn(function()
while aJ do
local aN=r.Character
if aN and aN.Name=="Elliot"then
pcall(function()
firesignal(x.OnClientEvent,
3,
{
buffer.fromstring"\x03\x05\x00\x00\x00Speed",
{
Removed=buffer.fromstring"\x00",
Data=o.elliotSpeedMetadata(),
Character=aN,
Player=r,
TimePast=buffer.fromstring"\x02\x00\x00\x00\x00\x00\x00\x00\x00",
Applied=buffer.fromstring"\x00",
Level=buffer.fromstring"\x02\x00\x00\x00\x00\x00\x00\b@",
AppliedFrom=buffer.fromstring"\x03\x04\x00\x00\x00None",
TimeRequired=buffer.fromstring"\x02\x00\x00\x00\x00\x00\x00\b@"
},
o.elliotSpeedMetadata()
}
)
end)
end

local aO=C.RushHourCD
task.wait(aO>0 and aO or 3)
end
end)
end

local function StopInfRushHour()
aJ=false
end

local aN=aj:AddToggle{
Name='Pizza Aimbot',
Callback=function(aN)
C.PizzaAimbot=aN
ToggleElliotHook(aN)

if aN then
StartPizzaAimbot()
else
StopPizzaAimbot()
end
end
}

local aO=aj:AddToggle{
Name='Target Lowest HP',
Callback=function(aO)
C.PizzaTargetLowestHP=aO
end
}

local aP=aj:AddDropdown{
Name='Lock mode',
Options={"HumanoidRoot Lock","Camera Lock","HumanoidRoot Lock + Camera Lock"},
Default=C.PizzaLockMode,
Callback=function(aP)
C.PizzaLockMode=aP
end
}

local aQ=aj:AddSlider{
Name='Extra Prediction (Ping)',
Min=0,Max=2,Default=C.PizzaPrediction,
Callback=function(aQ)
C.PizzaPrediction=aQ
end
}

local aR=aj:AddSlider{
Name='Smoothness',
Min=0.1,Max=1,Default=C.PizzaSmoothness,
Callback=function(aR)
C.PizzaSmoothness=aR
end
}

local aS=aj:AddSlider{
Name='Pizza Speed (Calculate Aim)',
Min=40,Max=150,Default=C.PizzaSpeed or 80,
Callback=function(aS)
C.PizzaSpeed=aS
end
}

local aT=aj:AddToggle{
Name='Inf Rush Hour (Local Buff)',
Callback=function(aT)
C.InfRushHour=aT
if aT then
StartInfRushHour()
else
StopInfRushHour()
end
end
}

local aU=aj:AddInput{
Name="Rush Hour Apply Rate (sec)",
Default=tostring(C.RushHourCD),
SaveUserText=true,
Callback=function(aU)
C.RushHourCD=tonumber(aU)or 3
end
}

aj:AddList{
Name="Elliot",
Elems={
aN,
aO,
aP,
aQ,
aR,
aS,
aT,
aU
}
}

p={
Enabled=false,
Distance=7,
Target="Killer",
Behavior="Normal",
Prediction=15
}

local function getEntities(aV)
local aW=b.Players:FindFirstChild(aV)
local aX={}

if aW then
for aY,aZ in ipairs(aW:GetChildren())do
local a_=aZ:FindFirstChild"HumanoidRootPart"
local a0=aZ:FindFirstChild"Humanoid"
if a_ and a0 and a0.Health>0 then
table.insert(aX,aZ)
end
end
end
return aX
end

function getTarget()
if p.Target=="Yourself"then
return r.Character
end

if p.Target=="Killer"then
local aV=getEntities"Killers"
return aV[1]
end

local aV=getEntities"Survivors"

if p.Target=="Survivor"then
return aV[1]
end

if p.Target=="Nearest Survivor"then
local aW=r.Character
if not aW or not aW:FindFirstChild"HumanoidRootPart"then return nil end

local aX=aW.HumanoidRootPart.Position
local aY,aZ=math.huge

for a_,a0 in ipairs(aV)do
if a0~=aW then
local a1=(a0.HumanoidRootPart.Position-aX).Magnitude
if a1<aY then
aY=a1
aZ=a0
end
end
end
return aZ
end

if p.Target=="Lowest HP"then
local aW,aX=math.huge
for aY,aZ in ipairs(aV)do
local a_=aZ.Humanoid.Health
if a_<aW then
aW=a_
aX=aZ
end
end
return aX
end

return nil
end

function calculateBehaviorPosition(aV)
local aW=aV:FindFirstChild"HumanoidRootPart"
if not aW then return nil end

local aX=aW.AssemblyLinearVelocity
local aY=aX.Magnitude>1 and aX.Unit or aW.CFrame.LookVector

local aZ=aW.Position+(aX*(p.Prediction/100))

local a_=p.Distance
local a0=tick()

if p.Behavior=="Normal"then
return aZ

elseif p.Behavior=="Front"then
return aZ+(aY*a_)

elseif p.Behavior=="Back"then
return aZ-(aY*a_)

elseif p.Behavior=="Orbit"then
local a1=4
local a2=math.sin(a0*a1)*a_
local a3=math.cos(a0*a1)*a_
return aZ+Vector3.new(a2,0,a3)

elseif p.Behavior=="Strafe"then
local a1=6
local a2=a_/1.5
local a3=aW.CFrame.RightVector

local a4=aZ+(aY*a_)
local a5=a3*(math.sin(a0*a1)*a2)
return a4+a5

elseif p.Behavior=="Run Away"then
local a1=r.Character
if a1 and a1:FindFirstChild"HumanoidRootPart"then
local a2=a1.HumanoidRootPart
local a3=a2.CFrame.LookVector
return a2.Position+(a3*(a_*1.5))
end
return aZ
end

return aZ
end

local aV=aj:AddToggle{
Name='BodyBlock Enabled',
Callback=function(aV)
p.Enabled=aV

if aV then
ak()
end
end,
}

local aW=aj:AddDropdown{
Name="BodyBlock Target",
Options={"Yourself","Killer","Survivor","Nearest Survivor","Lowest HP"},
Callback=function(aW)
p.Target=aW
end
}

local aX=aj:AddDropdown{
Name="BodyBlock Behavior",
Options={"Normal","Orbit","Front","Back","Run Away","Strafe"},
Callback=function(aX)
p.Behavior=aX
end
}

local aY=aj:AddSlider{
Name='BodyBlock Prediction',
Min=0,
Max=30,
Default=15,
Callback=function(aY)
p.Prediction=aY
end
}



local aZ={Connections={},Busy=false}

local function clearC00GuiButtons()
for a_,a0 in ipairs{"CursedsakenTr0llGui","CursedsakenC00lCancel"}do
local a1=s:FindFirstChild(a0,true)
if a1 then a1:Destroy()end
end
end

local function preventC00GuiTeleport(a_)
if aZ.Busy then return end
aZ.Busy=true
local a0,a1=(os.clock())
local a2
a2=f.Heartbeat:Connect(function()
local a3=r.Character
local a4=a3 and a3:FindFirstChildOfClass"Humanoid"
local a5=a3 and a3:FindFirstChild"HumanoidRootPart"
if not a5 or not a4 or a4.Health<=0 or os.clock()-a0>7 then
a2:Disconnect();aZ.Busy=false;return
end
local a6=a3:FindFirstChild"c00lgui"
if a6 and a_ then
local a7=s:FindFirstChild("TemporaryUI",true)
local a8=a7 and a7:FindFirstChild"ProgressBar"
if a8 then a8:Destroy()end
local a9=a3:FindFirstChild"SpeedMultipliers"
local ba=a9 and a9:FindFirstChild"c00lgui"
if ba then ba:Destroy()end
local bb=a4:FindFirstChildOfClass"Animator"
if bb then
for bc,bd in ipairs(bb:GetPlayingAnimationTracks())do
local be=bd.Animation
if bd.Name:lower():find("c00lgui",1,true)
or be and be.Name:lower():find("c00lgui",1,true)then
bd:Stop()
end
end
end
if af then af.CanSprint=true end
a_=false
end
if not a1 then a1=a5.CFrame end
if a1 and(a5.Position-a1.Position).Magnitude>=40 then
a5.CFrame=a1
a2:Disconnect();aZ.Busy=false
elseif a6 then
a1=a5.CFrame
end
end)
end

local function refreshC00GuiButtons()
clearC00GuiButtons()
local a_=r.Character
if not a_ or a_.Name~="007n7"then return end
local a0=s:FindFirstChild"MainUI"
local a1=a0 and a0:FindFirstChild"AbilityContainer"
local a2=a1 and a1:FindFirstChild"c00lgui"
if not a2 then return end

if C.TrollC00lGui then
local a3=a2:Clone()
a3.Name="CursedsakenTr0llGui"
local a4=a3:FindFirstChild"AbilityName"
if a4 then a4.Text="tr0llgui"end
local a5=a3:FindFirstChild"KeybindName"
if a5 then a5:Destroy()end
local a6=a3:FindFirstChild"DropButton"
if a6 then a6:Destroy()end
a3.Parent=a1
a3.MouseButton1Click:Connect(function()
local a7=getNetworkLibrary()
if a7 then
a7:FireServerConnection("UseActorAbility","REMOTE_EVENT","c00lgui")
preventC00GuiTeleport(false)
end
end)
end

if C.CancellableC00lGui then
local a3=d:FindFirstChild("DropButton",true)
if a3 and a3:IsA"GuiButton"then
local a4=a3:Clone()
a4.Name="CursedsakenC00lCancel"
a4.Parent=a2
a4.MouseButton1Click:Connect(function()
if r.Character and r.Character:FindFirstChild"c00lgui"then
preventC00GuiTeleport(true)
end
end)
end
end
end

aZ.Connections[#aZ.Connections+1]=r.CharacterAdded:Connect(function()
task.delay(1,refreshC00GuiButtons)
end)
local a_=s:FindFirstChild"MainUI"
local a0=a_ and a_:FindFirstChild"AbilityContainer"
if a0 then
aZ.Connections[#aZ.Connections+1]=a0.ChildAdded:Connect(function(a1)
if a1.Name=="c00lgui"then task.defer(refreshC00GuiButtons)end
end)
end

local a1=aj:AddToggle{
Name="Troll c00lgui",
Default=C.TrollC00lGui,
Callback=function(a1)
C.TrollC00lGui=a1
refreshC00GuiButtons()
end
}

local a2=aj:AddToggle{
Name="Cancellable c00lgui",
Default=C.CancellableC00lGui,
Callback=function(a2)
C.CancellableC00lGui=a2
refreshC00GuiButtons()
end
}

aj:AddList{
Name="007n7",
Elems={
a1,a2,
aV,aW,aX,aY
}
}

do

local a3,a4,a5

pcall(function()
a3=d.Assets.Survivors.Veeronica.Behavior
a4=require(a3)
a5=require(d.Modules.Utilities.Util)
end)

local function SetVeeronicaStat(a6,a7)
if a4 then
a4[a6]=a7
end

for a8,a9 in pairs(getgc(true))do
if type(a9)=="table"and rawget(a9,"DisplayName")=="Veeronica"then
a9[a6]=a7
end
end
end

local function SetControl(a6)
a4.Sk8TurnControl=a6

for a7,a8 in pairs(getgc(true))do
if type(a8)=="table"and rawget(a8,"Sk8TurnControl")then
a8.Sk8TurnControl=a6
end
end
end

local a6

function AutoTrick_FUNC()
if a6 then
task.cancel(a6)
a6=nil
end

if not C.AutoTrick then
return
end

local function performTrick()
if not k.TouchEnabled or k.MouseEnabled then
i:SendKeyEvent(true,Enum.KeyCode.Space,false,game)
task.wait(0.05)
i:SendKeyEvent(false,Enum.KeyCode.Space,false,game)
else
local a7=r:FindFirstChild"PlayerGui"
local a8=a7 and a7:FindFirstChild"MainUI"
local a9=a8 and a8:FindFirstChild"SprintingButton"

if a9 then
local ba=getconnections(a9.MouseButton1Down)
local bb=getconnections(a9.MouseButton1Up)
local bc=getconnections(a9.Activated)

for bd,be in pairs(ba)do be:Fire()end
task.wait(0.05)
for bd,be in pairs(bb)do be:Fire()end
for bd,be in pairs(bc)do be:Fire()end
end
end
end

a6=task.spawn(function()
while task.wait()do
if not C.AutoTrick then break end

local a7=r.Character
if a7 and a7.Name=="Veeronica"then
local a8=a3 and a3:FindFirstChild"Highlight"
if a8 and a8.Adornee==a7 then
performTrick()
task.wait(0.1)
end
end
end
end)
end

local a7=aj:AddToggle{
Name='Auto Trick',
Callback=function(a7)
C.AutoTrick=a7
AutoTrick_FUNC()
end
}

local a8=aj:AddToggle{
Name='Skate Control',
Callback=function(a8)
C.VeeronicaControl=a8
SetControl(a8 and 6.5 or 0.65)
end
}

local a9=false

local ba=false
local function ApplySkateReboundHook()
if ba then return end
ba=true

o.namecall.add(function(bb,bc,bd)
if a9 and bc=="FireServer"and bb==x then
local be=tostring(bd[1])
local bf=r.Name

if be==bf.."SkateRebound"then
return false
end

if be==bf.."StopSkate"and type(bd[2])=="table"then
for bg,bh in ipairs(bd[2])do
if typeof(bh)=="Instance"then
x:FireServer(bf.."StopSkate",{
buffer.fromstring"\"Manual\""
})
return false
end
end
end
end
return true
end)
end


local bb=aj:AddToggle{
Name="Anti Rebound",
Callback=function(bb)
a9=bb
if bb then
ApplySkateReboundHook()
end
end
}

local bc=false
local bd=false

local function ApplyUnlimitedSkateLoop()
if bd then return end
bd=true

f.Heartbeat:Connect(function()
if not bc then return end

local be=r.Character
if not be then return end

local bf=be:FindFirstChild"HumanoidRootPart"
if not bf then return end

local bg=bf:FindFirstChild"SkatePointer"~=nil

if bg and af then
af.Stamina=af.MaxStamina
end
end)
end

local be=aj:AddToggle{
Name="Unlimited Sk8",
Callback=function(be)
bc=be
if be then
ApplyUnlimitedSkateLoop()
end
end
}

local bf=false
local bg=false

local function ApplyAutoFarmSkateLoop()
if bg then return end
bg=true

task.spawn(function()
while true do
if bf then
x:FireServer(r.Name.."SkateTrick",{})
task.wait(0.5)
else
task.wait(0.1)
end
end
end)
end

local bh=aj:AddToggle{
Name="Auto Farm sk8",
Callback=function(bh)
bf=bh
if bh then
ApplyAutoFarmSkateLoop()
end
end
}

local bi=false

local function ApplyVeeronicaProportions()
if bi then
SetVeeronicaStat("Sk8Speed",C.Sk8Speed or 1.15)
SetVeeronicaStat("Sk8SpeedExhaust",C.Sk8Speed or 1.15)
SetVeeronicaStat("Sk8TrickAirborneSpeed",C.Sk8TrickAirborneSpeed or 1.42)
SetVeeronicaStat("Sk8BumpPower",C.Sk8BumpPower or 11.9)
SetVeeronicaStat("Sk8BumpChargedPower",C.Sk8BumpPower or 15)
SetVeeronicaStat("Sk8TrickStamina",C.Sk8TrickStamina or 10)
SetVeeronicaStat("Sk8TrickStaminaNerfed",C.Sk8TrickStamina or 4)
SetVeeronicaStat("Sk8TrickCooldown",C.Sk8TrickCooldown or 1)
else
SetVeeronicaStat("Sk8Speed",1.15)
SetVeeronicaStat("Sk8SpeedExhaust",1.15)
SetVeeronicaStat("Sk8TrickAirborneSpeed",1.42)
SetVeeronicaStat("Sk8BumpPower",11.9)
SetVeeronicaStat("Sk8BumpChargedPower",15)
SetVeeronicaStat("Sk8TrickStamina",10)
SetVeeronicaStat("Sk8TrickStaminaNerfed",4)
SetVeeronicaStat("Sk8TrickCooldown",1)
end
end

local bj=aj:AddToggle{
Name="Enable Custom Stats",
Callback=function(bj)
bi=bj
ApplyVeeronicaProportions()
end
}

local bk=aj:AddSlider{
Name="Skate Speed",
Min=1,
Max=10,
Default=1.15,
Decimals=2,
Callback=function(bk)
C.Sk8Speed=bk
if bi then
SetVeeronicaStat("Sk8Speed",bk)
SetVeeronicaStat("Sk8SpeedExhaust",bk)
end
end
}

local bl=aj:AddSlider{
Name="Trick Boost Speed",
Min=1,
Max=15,
Default=1.42,
Decimals=2,
Callback=function(bl)
C.Sk8TrickAirborneSpeed=bl
if bi then
SetVeeronicaStat("Sk8TrickAirborneSpeed",bl)
end
end
}

local bm=aj:AddSlider{
Name="Bumper Knockback Power",
Min=10,
Max=150,
Default=11.9,
Decimals=1,
Callback=function(bm)
C.Sk8BumpPower=bm
if bi then
SetVeeronicaStat("Sk8BumpPower",bm)
SetVeeronicaStat("Sk8BumpChargedPower",bm)
end
end
}

local bn=aj:AddSlider{
Name="Stamina Per Trick",
Min=0,
Max=100,
Default=4,
Decimals=0,
Callback=function(bn)
C.Sk8TrickStamina=bn
if bi then
SetVeeronicaStat("Sk8TrickStamina",bn)
SetVeeronicaStat("Sk8TrickStaminaNerfed",bn)
end
end
}

local bo=aj:AddSlider{
Name="Trick Cooldown",
Min=0,
Max=5,
Default=1,
Decimals=1,
Callback=function(bo)
C.Sk8TrickCooldown=bo
if bi then
SetVeeronicaStat("Sk8TrickCooldown",bo)
end
end
}

local bp
local bq

local function Sk8HookAbilities(br)
if type(br)~="table"then return end
local bs=br.Sk8
if type(bs)~="table"or bs.__bypassed then return end
local bt=bs.Callback
if type(bt)~="function"then return end
bs.__origCallback=bt
bs.__bypassed=true
bs.Callback=function(bu,bv)
if bv=="BAD"then
bv=nil
end
return bt(bu,bv)
end
end

local function Sk8UnhookAbilities(br)
if type(br)~="table"then return end
local bs=br.Sk8
if type(bs)~="table"or not bs.__bypassed then return end
if bs.__origCallback then
bs.Callback=bs.__origCallback
bs.__origCallback=nil
end
bs.__bypassed=nil
end

local function Sk8GetActor()
if not a5 or type(a5.GetActor)~="function"then return nil end
local br,bs=pcall(a5.GetActor,a5,r)
if br and type(bs)=="table"then
return bs
end
return nil
end

local function setSk8EverywhereEnabled(br)
br=br and true or false

if br then
if a4.Abilities then
Sk8HookAbilities(a4.Abilities)
end
local bs=Sk8GetActor()
if bs then
if bs.Behavior and bs.Behavior.Abilities then
Sk8HookAbilities(bs.Behavior.Abilities)
end
if bs.State then
bs.State.InZone=true
end
end
pcall(function()
a5:ToggleLockForAbilityIcon("Sk8","NoCharges",false)
end)
if bp then
task.cancel(bp)
bp=nil
end
bp=task.spawn(function()
while task.wait(0.5)do
if a4.Abilities then
Sk8HookAbilities(a4.Abilities)
end
local bt=Sk8GetActor()
if bt then
if bt.Behavior and bt.Behavior.Abilities then
Sk8HookAbilities(bt.Behavior.Abilities)
end
if bt.State then
bt.State.InZone=true
end
end
pcall(function()
a5:ToggleLockForAbilityIcon("Sk8","NoCharges",false)
end)
end
end)
else
if bp then
task.cancel(bp)
bp=nil
end
if a4 and a4.Abilities then
Sk8UnhookAbilities(a4.Abilities)
end
local bs=Sk8GetActor()
if bs and bs.Behavior and bs.Behavior.Abilities then
Sk8UnhookAbilities(bs.Behavior.Abilities)
end
if a5 and bq then
a5.ToggleLockForAbilityIcon=bq
bq=nil
end
end
end

local br=aj:AddToggle{
Name="Sk8 Everywhere (rage 100% ban)",
Callback=setSk8EverywhereEnabled
}

local bs

function AutoPhase_FUNC()
if bs then
task.cancel(bs)
bs=nil
end

if not C.AutoPhase then
return
end

local bt=getNetworkLibrary()

local bu=false

bs=task.spawn(function()
while task.wait(0.5)do
if not C.AutoPhase then break end

if not bt then
bt=getNetworkLibrary()
end

local bv=r.Character
if bt and bv and bv.Name=="Veeronica"and z then
local bw=true
if bu then
local bx=Sk8GetActor()
bw=bx and bx.State and bx.State.isSkating
end
if bw then
for bx,by in ipairs(z:GetChildren())do
if not C.AutoPhase then break end
local bz=by:FindFirstChildOfClass"Humanoid"
if bz and bz.Health>0 then
pcall(function()
bt:FireServerConnection(r.Name.."SkatePhase","REMOTE_EVENT",by)
end)
local bA=(a4 and a4.Sk8PhaseTime or 3)+0.6
task.wait(bA)
end
end
end
end
end
end)
end

local bt=aj:AddToggle{
Name="Auto Phase",
Callback=function(bt)
C.AutoPhase=bt
AutoPhase_FUNC()
end
}

aj:AddList{
Name="Veeronica",
Elems={
a7,
a8,
bb,
bt,
bh,
be,
br,
bj,
bk,
bl,
bm,
bn,
bo
}
}

end

local a3={
Enabled=false,
Type="Teleport",
LerpSpeed=0.37,
MaxDist=8,
BehindDist=1.7,
DelayStab=0.08,
Duration=0.7,
RangeMode="Around",
DirectBehind=false,

Prediction=false,
PredStrength=0.6,
PredTime=0.12,

GlideStab=false,
GlideStabType="Legit",
AimingMode="Character",
TargetAnimID="89448354637442",

KillerNoclip=false
}

local a4={}
local a5=false
local a6=0
local a7
local a8

local function isAbilityReady(a9)
local ba=s:FindFirstChild"MainUI"
local bb=ba and ba:FindFirstChild"AbilityContainer"
local bc=bb and bb:FindFirstChild(a9)
if not bc then return false end
local bd=bc:FindFirstChild"CooldownTime"
return bd and(bd.Text==""or bd.Text==" ")
end

local function isPlayingTargetAnim(a9)
local ba=a9:FindFirstChildWhichIsA"Humanoid"
if not ba then return false end
for bb,bc in ipairs(ba:GetPlayingAnimationTracks())do
if bc.Animation and string.find(tostring(bc.Animation.AnimationId),a3.TargetAnimID)then
return true
end
end
return false
end

local function checkRange(a9,ba)
local bb=(a9.Position-ba.Position).Magnitude
if a3.RangeMode=="Around"then
return bb<=a3.MaxDist
else
local bc=a9.Position-ba.Position
local bd=bc:Dot(ba.CFrame.LookVector)
local be=bc.Magnitude>0 and(bc.Unit):Dot(ba.CFrame.LookVector)or 0
local bf=a3.DirectBehind and(be<=-0.85)or(bd<0.3)
return bf and bb<=a3.MaxDist
end
end

local function updateTracker()
if not z then return end
local a9=os.clock()
for ba,bb in pairs(z:GetChildren())do
local bc=bb:FindFirstChild"HumanoidRootPart"
if bc then
local bd=a4[bc]
local be=bc.Position
local bf=bc.CFrame.LookVector
if bd and bd.t and bd.pos then
local bg=a9-bd.t
if bg>0 then
local bh=(be-bd.pos)/bg
local bi=bd.vel and(bd.vel:Lerp(bh,math.clamp(bg*10,0,1)))or bh
a4[bc]={pos=be,look=bf,vel=bi,t=a9,prevLook=bd.look}
else
a4[bc]={pos=be,look=bf,vel=Vector3.new(0,0,0),t=a9,prevLook=bd and bd.look or bf}
end
else
a4[bc]={pos=be,look=bf,vel=Vector3.new(0,0,0),t=a9,prevLook=bf}
end
end
end
end

local function computeDesiredCFrame(a9,ba)
local bb=ba.CFrame
local bc=bb.Position-(bb.LookVector.Unit*a3.BehindDist)
bc=Vector3.new(bc.X,bb.Position.Y,bc.Z)

if not a3.Prediction then
return CFrame.new(bc,bc+bb.LookVector.Unit)
end

local bd=a4[ba]
local be=(bd and bd.vel)or ba.Velocity or Vector3.new(0,0,0)
local bf=Vector3.new(be.X,0,be.Z)

local bg=bf*a3.PredTime*a3.PredStrength
local bh=bb.LookVector
local bi=bb.RightVector

local bj=bh*(bg:Dot(bh))
local bk=bi*(bg:Dot(bi))

local bl=Vector3.new(0,0,0)
if bd and bd.prevLook then
local bm=bd.prevLook
local bn=bh-bm
local bo=bn:Dot(bi)
bl=bi*(bo*3.0*a3.PredStrength)
end

local bm=bj+bk+bl
local bn=bc+Vector3.new(bm.X,0,bm.Z)

return CFrame.new(bn,bn+bb.LookVector.Unit)
end

local function executeAttack(a9,ba,bb)
a5=true
a9.Humanoid.AutoRotate=false

task.spawn(function()
task.wait(a3.DelayStab)
pcall(function()
FireAbility"Dagger"
end)
end)

local bc=os.clock()
local bd
bd=f.Heartbeat:Connect(function()
if os.clock()-bc>=a3.Duration or not ba or not bb then
bd:Disconnect()
a5=false
if a9:FindFirstChild"Humanoid"then a9.Humanoid.AutoRotate=true end
return
end

if a3.Type=="just auto stab (if its on)"then
local be=bb.CFrame.LookVector
local bf=ba.Position
ba.CFrame=CFrame.new(bf,bf+be)
else
local be=computeDesiredCFrame(ba,bb)
if a3.Type=="Lerp"then
ba.CFrame=ba.CFrame:Lerp(be,a3.LerpSpeed)
else
ba.CFrame=be
end
end
end)
end

local function mainCombatLoop()
if a5 then return end

local a9=r.Character
local ba=a9 and a9:FindFirstChild"HumanoidRootPart"
if not ba then return end

local bb,bc=a3.MaxDist
if z then
for bd,be in ipairs(z:GetChildren())do
local bf=be:FindFirstChild"HumanoidRootPart"
local bg=be:FindFirstChildWhichIsA"Humanoid"
if bf and bg and bg.Health>0 and checkRange(ba,bf)then
local bh=(ba.Position-bf.Position).Magnitude
if bh<=bb then bb=bh;bc=be end
end
end
end

if not bc then return end
local bd=bc:FindFirstChild"HumanoidRootPart"

if bc~=a9 then
for be,bf in ipairs(bc:GetDescendants())do
if bf:IsA"BasePart"or bf:IsA"MeshPart"then
bf.CanCollide=not a3.KillerNoclip
end
end
end

if a3.GlideStab and isPlayingTargetAnim(a9)then
if a3.GlideStabType=="Teleport"then
ba.CFrame=computeDesiredCFrame(ba,bd)
else
if a3.AimingMode=="Character"then
ba.CFrame=CFrame.lookAt(ba.Position,bd.Position)
elseif a3.AimingMode=="Camera"and t then
t.CFrame=CFrame.new(t.CFrame.Position,bd.Position)
end
end
return
end

if a3.Enabled and isAbilityReady"Dagger"then
if os.clock()-a6<5 then return end
a6=os.clock()
executeAttack(a9,ba,bd)
end
end

local function updateLoopState()
local a9=a3.Enabled or a3.GlideStab

if a9 and not a7 then
a8=f.Heartbeat:Connect(updateTracker)
a7=f.Heartbeat:Connect(mainCombatLoop)
elseif not a9 and a7 then
a7:Disconnect()
a8:Disconnect()
a7=nil
a8=nil
a4={}
end
end

local a9={
aj:AddToggle{
Name='Auto Backstab',
Callback=function(a9)
a3.Enabled=a9
updateLoopState()
end
},
aj:AddDropdown{
Name='Backstab Type',
Options={"Teleport","Lerp","just auto stab (if its on)"},
Default="Teleport",
Callback=function(a9)a3.Type=a9 end
},
aj:AddSlider{
Name='Trigger Distance',
Min=3,Max=30,Default=8,
Callback=function(a9)a3.MaxDist=a9 end
},
aj:AddToggle{
Name='Enable Prediction',
Callback=function(a9)a3.Prediction=a9 end
},
aj:AddToggle{
Name='GlideStab',
Callback=function(a9)
a3.GlideStab=a9
updateLoopState()
end
},
aj:AddToggle{
Name='Killer Noclip',
Callback=function(a9)
a3.KillerNoclip=a9
end
}
}

aj:AddList{
Name="Two Time",
Elems=a9
}

local ba
local bb

function Auto_CoinFlip_FUNC()
if ba then
ba:Disconnect()
ba=nil
end
if bb then
task.cancel(bb)
bb=nil
end

local bc=false
local bd

local function Auto_Flip()
if bb then
task.cancel(bb)
end

bb=task.spawn(function()
while task.wait(1.85)do
if not C.AutoCoinFlip then break end
if not bc then break end



if bd and bd.Text~='3'then
FireAbility"CoinFlip"
end
end
end)
end

if C.AutoCoinFlip then
if r.Character and r.Character.Name=="Chance"then
bc=true
bd=r.PlayerGui.MainUI.AbilityContainer.Shoot.Charges
Auto_Flip()
end

ba=r.CharacterAdded:Connect(function(be)
bc=false
if bb then
task.cancel(bb)
bb=nil
end

if be.Name=="Chance"then
bc=true
task.wait(2)
local bf=c:GetPlayerFromCharacter(be)
bd=bf.PlayerGui.MainUI.AbilityContainer.Shoot.Charges
Auto_Flip()
end
end)
end
end

local bc
local bd
local be

function Shoot_Aim_helper_FUNC()
local bf={}

local bg,bh=pcall(function()
return require(u.Survivors.Chance.Config)
end)
if not bg or not bh then return end

table.insert(bf,bh.Animations.AimGun)

local bi=u.Skins.Survivors:FindFirstChild"Chance"

if bi then
for bj,bk in pairs(bi:GetChildren())do
if bk:FindFirstChild"Config"then
local bl=require(bk.Config)

if bl and bl.Animations then
table.insert(bf,bl.Animations.AimGun)
end
end
end
end

if bc then bc:Disconnect();bc=nil end
if bd then bd:Disconnect();bd=nil end
if be then be:Disconnect();be=nil end

if not C.Shoot_Aim_helper then
stopUnifiedRotation"Shoot"
return
end

local function connectAnimations()
local bj=r.Character and r.Character:FindFirstChild"Humanoid"
if bj then
bc=bj.AnimationPlayed:Connect(function(bk)
if bk.Animation and table.find(bf,bk.Animation.AnimationId)then
task.spawn(function()
if C.Shoot_360_Spin then
local bl=r.Character and r.Character:FindFirstChild"HumanoidRootPart"
if bl then
local bm=0.5
local bn=tick()
local bo

bo=f.RenderStepped:Connect(function()
if not bl or not bl.Parent then
bo:Disconnect()
return
end
local bp=tick()-bn
if bp<=bm then
local bq=bp/bm
local br=math.rad(360*bq)
bl.CFrame=CFrame.new(bl.Position)*CFrame.Angles(0,br,0)
else
bo:Disconnect()
end
end)
task.wait(bm)
end
end

startUnifiedRotation("Shoot",C.Shoot_Aim_helper_method or"HumanoidRoot Lock")
task.wait(C.Shoot_Aim_helper_look_loock)
stopUnifiedRotation"Shoot"
end)
end
end)
end
end

connectAnimations()

bd=r.CharacterAdded:Connect(function()
task.wait(1)
connectAnimations()
end)

be=r.CharacterRemoving:Connect(function()
if bc then
bc:Disconnect()
bc=nil
end
stopUnifiedRotation"Shoot"
end)
end

local bf=false

local bg=false
local bh=2

local bi=false
local function ApplyStoringHook()
if bi then return end
bi=true

o.namecall.add(function(bj,bk,bl)
if bg and not bf and bk=="FireServer"and bj==x then
local bm=bl[1]
local bn=r.Name.."ChanceFireShot"

if type(bm)=="string"and bm==bn then
task.delay(bh,function()
local bo=r.Character
local bp=bo and bo:FindFirstChild"HumanoidRootPart"

if bp then
bf=true

local bq=bp.CFrame.LookVector
local br={
Vector3.new(bq.X,bq.Y,bq.Z)
}

x:FireServer(bm,br)

bf=false
end
end)

return false
end
end
return true
end)
end


local bj={
aj:AddDropdown{
Name='Aim method',
Options={"HumanoidRoot Lock","HumanoidRoot Lock + Camera Lock"},
Default=C.Shoot_Aim_helper_method,
Callback=function(bj)
C.Shoot_Aim_helper_method=bj
end
},
aj:AddToggle{
Name='Shoot Aim helper',
Callback=function(bj)
C.Shoot_Aim_helper=bj
Shoot_Aim_helper_FUNC()
end
},
aj:AddSlider{
Name='Lock Aim (seconds)',
Min=1,
Max=2,
Default=C.Shoot_Aim_helper_look_loock,
Callback=function(bj)
C.Shoot_Aim_helper_look_loock=bj
end
},
aj:AddToggle{
Name='Shoot 360 Spin',
Callback=function(bj)
C.Shoot_360_Spin=bj
end
},
aj:AddToggle{
Name='Auto Coin Flip',
Callback=function(bj)
C.AutoCoinFlip=bj
Auto_CoinFlip_FUNC()
end
},
aj:AddToggle{
Name='Chance Hitbox Storing',
Callback=function(bj)
bg=bj
if bj then
ApplyStoringHook()
end
end
},
aj:AddInput{
Name="Storing Delay (seconds)",
Default=tostring(bh),
SaveUserText=true,
Callback=function(bj)
bh=tonumber(bj)or 2
end
}
}

aj:AddList{
Name="Chance",
Elems=bj
}

local bk
local bl
local bm

local bn=0
C.Auto_Slash_Delay=C.Auto_Slash_Delay or 0.1
C.Auto_Slash_TP=C.Auto_Slash_TP or false
C.Auto_Slash_TP_Dist=C.Auto_Slash_TP_Dist or 3.5

function Shedletsky_Auto_Slash_FUNC()
if bk then bk:Disconnect();bk=nil end
if bl then bl:Disconnect();bl=nil end
if bm then bm:Disconnect();bm=nil end

if not C.Auto_Slash_Shad then
if stopUnifiedRotation then stopUnifiedRotation"Slash"end
return
end

local bo
local bp=false

local function startSlashCheck()
bm=f.Heartbeat:Connect(function()
if bp then return end

local bq=GetMyRoot()
if not bq then return end

if bo and bo.Text~=""then return end

if tick()-bn<C.Auto_Slash_Delay then return end

local br
local bs=C.Auto_Slash_Shad_Dis

for bt,bu in pairs(z:GetChildren())do
if bu:IsA"Model"then
local bv=bu:FindFirstChild"HumanoidRootPart"
local bw=bu:FindFirstChild"Humanoid"

if bv and bw and bw.Health>0 then
local bx=(bq.Position-bv.Position).Magnitude

if bx<bs then
bs=bx
br=bv
end
end
end
end

if br then
bp=true
bn=tick()

local bt=br.Parent
if C.ShedSlashAimbot and startUnifiedRotation then


startUnifiedRotation("Slash","HumanoidRoot Lock",bt)
end

if C.Auto_Slash_TP then
local bu=C.Auto_Slash_TP_Dist
local bv=br.AssemblyLinearVelocity
if bv.Magnitude>100 then bv=Vector3.zero end
local bw=br.Position+bv*0.12
local bx=bw-br.CFrame.LookVector*bu
bq.CFrame=CFrame.lookAt(bx,bw)
end

FireAbility"Slash"

task.delay(1,function()
if stopUnifiedRotation then stopUnifiedRotation"Slash"end
bp=false
end)
end
end)
end

local function stopSlashCheck()
if bm then
bm:Disconnect()
bm=nil
end
if stopUnifiedRotation then stopUnifiedRotation"Slash"end
end

if r.Character and r.Character.Name=="Shedletsky"then
bo=r.PlayerGui.MainUI.AbilityContainer.Slash.CooldownTime
startSlashCheck()
end

bk=r.CharacterAdded:Connect(function(bq)
task.wait(0.5)
if bq.Name=="Shedletsky"then
task.wait(1)
bo=r.PlayerGui.MainUI.AbilityContainer.Slash.CooldownTime
stopSlashCheck()
startSlashCheck()
end
end)

bl=r.CharacterRemoving:Connect(function()
stopSlashCheck()
end)
end








































function o.buildSlashControls(bo)
local bp={}

bp[#bp+1]=bo:AddToggle{
Name="Auto Slash 360",
Description="Spins your character on hit",
Default=C.AutoSlash360,
Callback=function(bq)
C.AutoSlash360=bq
if o.RefreshSlashEffects then o.RefreshSlashEffects()end
end
}

bp[#bp+1]=bo:AddSlider{
Name="360 Duration",
Min=0.1,
Max=1.5,
Default=C.AutoSlash360_Duration or 0.35,
Callback=function(bq)
C.AutoSlash360_Duration=bq
end
}

bp[#bp+1]=bo:AddSlider{
Name="360 Delay",
Min=0,
Max=1.5,
Default=C.AutoSlash360_Delay or 0.55,
Callback=function(bq)
C.AutoSlash360_Delay=bq
end
}

bp[#bp+1]=bo:AddToggle{
Name="Slash Lunge",
Description="Pulls you forward on hit",
Default=C.SlashLunge,
Callback=function(bq)
C.SlashLunge=bq
if o.RefreshSlashEffects then o.RefreshSlashEffects()end
end
}

bp[#bp+1]=bo:AddSlider{
Name="Lunge Power",
Min=10,
Max=120,
Default=C.SlashLungePower or 45,
Callback=function(bq)
C.SlashLungePower=bq
end
}

return bp
end


function o.buildOverrideHitControls(bo)
local bp={}

bp[#bp+1]=bo:AddToggle{
Name="Walkspeed Override TP Hit",
Description="Jumps behind survivor on override",
Default=C.OverrideTPHit,
Callback=function(bq)
if o.SetOverrideTPHit then o.SetOverrideTPHit(bq)end
end
}

bp[#bp+1]=bo:AddSlider{
Name="Override TP Range",
Min=5,
Max=60,
Default=C.OverrideTP_Range or 30,
Callback=function(bq)C.OverrideTP_Range=bq end
}

bp[#bp+1]=bo:AddSlider{
Name="Min Speed To Trigger",
Min=20,
Max=120,
Default=C.OverrideTP_MinSpeed or 45,
Callback=function(bq)C.OverrideTP_MinSpeed=bq end
}

return bp
end


function o.buildM1VisualizerControls(bo)
local bp={}

bp[#bp+1]=bo:AddToggle{
Name="M1 Hitbox Visualizer",
Description="Shows your M1 hitbox",
Default=C.M1Visualizer,
Callback=function(bq)
if o.SetM1Visualizer then o.SetM1Visualizer(bq)end
end
}

bp[#bp+1]=bo:AddDropdown{
Name="M1 Hitbox Material",
Options={"ForceField","Neon","Plastic","Glass","SmoothPlastic"},
Default="ForceField",
Callback=function(bq)
C.M1VisualizerMaterial=Enum.Material[bq]or Enum.Material.ForceField
end
}

bp[#bp+1]=bo:AddSlider{
Name="M1 Hitbox Transparency",
Min=0.1,
Max=1,
Default=C.M1VisualizerTransparency or 0.7,
Callback=function(bq)C.M1VisualizerTransparency=bq end
}

return bp
end



















































































local bo={
aj:AddToggle{
Name='Auto Slash',
Callback=function(bo)
C.Auto_Slash_Shad=bo
Shedletsky_Auto_Slash_FUNC()
end
},
aj:AddToggle{
Name="Slash Aimbot",
Default=C.ShedSlashAimbot,
Callback=function(bo)
C.ShedSlashAimbot=bo
if not bo and stopUnifiedRotation then stopUnifiedRotation"Slash"end
end
},
aj:AddSlider{
Name="Auto Slash Delay",
Min=0,
Max=3,
Default=C.Auto_Slash_Delay,
Callback=function(bo)
C.Auto_Slash_Delay=bo
end
},
aj:AddSlider{
Name="Auto Slash Distance(studs)",
Min=1,
Max=30,
Default=C.Auto_Slash_Shad_Dis,
Callback=function(bo)
C.Auto_Slash_Shad_Dis=bo
end
},
aj:AddToggle{
Name='TP Slash (Teleport Behind)',
Default=C.Auto_Slash_TP,
Callback=function(bo)
C.Auto_Slash_TP=bo
end
},
aj:AddSlider{
Name="TP Behind Distance",
Min=1,
Max=10,
Default=C.Auto_Slash_TP_Dist,
Callback=function(bo)
C.Auto_Slash_TP_Dist=bo
end
}
}

for bp,bq in ipairs(o.buildSlashControls(aj))do
bo[#bo+1]=bq
end

aj:AddList{
Name="Shedletsky",
Elems=bo
}

local bp={
isActive=false,
oldIsOnScreen=nil,
oldIsCharWithinRadius=nil,
targetRadiusFunc=nil
}

local function ProtectionWallbang()



local bq,br=pcall(function()
return require(d.Modules.Utilities.Util)
end)
if not bq and v then
local bs=v:FindFirstChild("Util",true)
if bs then bq,br=pcall(require,bs)end
end

local bs,bt=pcall(function()
return require(u.Survivors.Dusekkar.Behavior)
end)
if not bs then
local bu=u.Survivors:FindFirstChild"Dusekkar"
local bv=bu and bu:FindFirstChild"Behavior"
if bv then bs,bt=pcall(require,bv)end
end

if not(bq and bs and br and bt)then return end

if not bp.targetRadiusFunc then
bp.targetRadiusFunc=debug.getupvalue(bt.Created,3)
end

if not bp.isActive then
bp.oldIsOnScreen=hookfunction(br.IsOnScreen,function()
return true
end)

bp.oldIsCharWithinRadius=hookfunction(bp.targetRadiusFunc,function()
return true,0
end)
else
if bp.oldIsOnScreen then
hookfunction(br.IsOnScreen,bp.oldIsOnScreen)
bp.oldIsOnScreen=nil
end

if bp.oldIsCharWithinRadius then
hookfunction(bp.targetRadiusFunc,bp.oldIsCharWithinRadius)
bp.oldIsCharWithinRadius=nil
end
end

bp.isActive=not bp.isActive
end

local bq=not k.MouseEnabled
local br="Killer"
local bs=true
local bt=0.2

local bu={
["77894750279891"]=true,
["118933622288262"]=true
}

local bv={
enabled=false,
isUsingPlasmaBeam=false,
conns={}
}

local function getBestTarget()
if not bv.enabled then return nil end

local bw=r.Character
if not bw or not bw.PrimaryPart then return nil end

local bx=workspace.CurrentCamera
local by
local bz=math.huge
local bA={}

if br~="Survivor"then
for bB,bC in ipairs(z:GetChildren())do
table.insert(bA,bC)
end
end

if br~="Killer"then
for bB,bC in ipairs(A:GetChildren())do
table.insert(bA,bC)
end
end

local bB=RaycastParams.new()
bB.FilterType=Enum.RaycastFilterType.Blacklist
bB.FilterDescendantsInstances={bw}
bB.IgnoreWater=true

for bC,bD in ipairs(bA)do
if bD.Name=="Dusekkar"and bw.Name=="Dusekkar"then
continue
end

if bD and bD.PrimaryPart then local
bE, bF=bx:WorldToViewportPoint(bD.PrimaryPart.Position)

if bF then
local bG=(bx.CFrame.Position-bD.PrimaryPart.Position).Magnitude
local bH=bD.PrimaryPart.Position-bx.CFrame.Position
if bH.Magnitude>0.05 then
local L=bH.Unit*500
local M=workspace:Raycast(bx.CFrame.Position,L,bB)

if M and M.Instance:IsDescendantOf(bD)and bG<bz then
bz=bG
by=bD
end
end
end
end
end

return by
end

local function getPredictedPosition(bw,bx)
if not bw or not bw.PrimaryPart then return nil end

local by=bw.PrimaryPart.Position
if not bs or bt<=0 then
return by
end

local bz=Vector3.new()
if bw.PrimaryPart:IsA"BasePart"then
bz=bw.PrimaryPart.Velocity
end

local bA=bw:FindFirstChildOfClass"Humanoid"
if bA and bA.MoveDirection then
bz+=(bA.MoveDirection*bA.WalkSpeed)
end

local bB=(by-bx).Magnitude/500
local bC=by+(bz*bB*bt)

if bw.PrimaryPart.Velocity.Y<0 then
bC+=Vector3.new(0,-2*bt,0)
end

return bC
end

local function aimLoop()
if not(bv.enabled and bv.isUsingPlasmaBeam)then return end

local bw=r.Character
if not bw or bw.Name~="Dusekkar"then return end

local bx=bw:FindFirstChild"HumanoidRootPart"
if not bx then return end

local by=getBestTarget()
if not by then return end

local bz=workspace.CurrentCamera
local bA=getPredictedPosition(by,bz.CFrame.Position)
if not bA then return end

local bB=bA+Vector3.new(0,1.5,0)
bz.CFrame=CFrame.new(bz.CFrame.Position,bB)
bx.CFrame=CFrame.new(
bx.Position,
Vector3.new(bB.X,bx.Position.Y,bB.Z)
)
end

local function setupPlasmaBeamTracking(bw)
local bx=bw:WaitForChild("Humanoid",5)
if not bx then return end

local by=bx:FindFirstChildOfClass"Animator"
if not by then return end

if bv.conns.anim then
bv.conns.anim:Disconnect()
end

bv.conns.anim=by.AnimationPlayed:Connect(function(bz)
for bA in pairs(bu)do
if tostring(bz.Animation.AnimationId):find(bA)then
if bv.enabled then
bv.isUsingPlasmaBeam=true

local function stopAnim()
bv.isUsingPlasmaBeam=false
end

bz.Stopped:Once(stopAnim)
bz.Ended:Once(stopAnim)
end
break
end
end
end)
end

local function hookGetMousePosition()
local bw,bx=pcall(require,w)
if not(bw and bx and bx.SetConnection)then return end

bx:SetConnection("GetMousePosition","REMOTE_FUNCTION",function()
local by=getBestTarget()

if by and by.PrimaryPart then
local bz=getPredictedPosition(by,workspace.CurrentCamera.CFrame.Position)
if bz then
return bz
end
return by.PrimaryPart.Position
end

return r:GetMouse().Hit.Position
end)
end

local function initializeForCharacter(bw)
if bw.Name=="Dusekkar"then
task.wait(1)

if not bq then
hookGetMousePosition()
else
setupPlasmaBeamTracking(bw)
if not bv.conns.render then
bv.conns.render=f.RenderStepped:Connect(aimLoop)
end
end
else
bv.isUsingPlasmaBeam=false
if bv.conns.render then
bv.conns.render:Disconnect()
bv.conns.render=nil
end
end
end

local function toggleSilentAim(bw)
bv.enabled=bw

if bw then
if not bv.conns.charAdded then
bv.conns.charAdded=r.CharacterAdded:Connect(initializeForCharacter)
end

if r.Character then
initializeForCharacter(r.Character)
end

if k.TouchEnabled then
createMobileButton{
name="DusekkarAimTarget",
text="Target: "..br,
size=UDim2.new(0,150,0,40),
position=UDim2.new(0.5,-75,0.8,0),
backgroundColor3=Color3.fromRGB(20,20,20),
onClick=function(bx)
if br=="Killer"then
br="Survivor"
else
br="Killer"
end
bx.Text="Target: "..br
end
}
end
else
for bx,by in pairs(bv.conns)do
by:Disconnect()
end
bv.conns={}
bv.isUsingPlasmaBeam=false

removeMobileButton"DusekkarAimTarget"
end
end

local bw={
aj:AddToggle{
Name='Plasma Beam Aim',
Callback=toggleSilentAim
},
aj:AddDropdown{
Name='Aim Target',
Options={'Killer','Survivor','Nearest'},
Callback=function(bw)
br=bw
local bx=getMobileButton"DusekkarAimTarget"
if bx then
bx.updateText("Target: "..bw)
end
end
},
aj:AddSlider{
Name='Prediction (seconds)',
Min=0,Max=1,Default=0.2,
Callback=function(bw)bt=bw end
},
aj:AddToggle{
Name='Protection Wallbang (rage use on own risk)',
Callback=ProtectionWallbang
}
}

aj:AddList{
Name="Dusekkar",
Elems=bw
}
end

local al=ad:AddTab('Killers','Killer')

local function getKillerAttackName(am)
if am=="Noli"then return"Stab"
elseif am=="c00lkidd"then return"Punch"
elseif am=="Sixer"then return"Carving Slash"
else return"Slash"end
end

do

local function getKillerAttackBuffer(am)
local an=getKillerAttackName(am)
return buffer.fromstring(string.pack("<Bi4",3,#an)..an)
end

local am={
Enabled=false,
Distance=15,
FacingCheck=false,
AutoLock=false,
Prediction=0.1,
AimMethod="HRP + Camera Lock",
LockDuration=0.7,
Smoothness=0.08,
HumanizeRadius=1.2
}

local an
local ao=0
local ap=0
local aq

local function AutoM1_FUNC()
if an then
an:Disconnect()
an=nil
end

if not am.Enabled then return end

an=f.Heartbeat:Connect(function()
if PlayerTeam()~="Killers"then return end

local ar=r.Character
if not ar then return end

local as=ar:FindFirstChild"HumanoidRootPart"
if not as then return end

local at=os.clock()

if am.AutoLock and at<ap and aq and aq.Parent then
local au=aq.Position
local av=aq.AssemblyLinearVelocity or Vector3.zero

local aw=at*2.5
local ax=Vector3.new(
math.noise(aw,0,0),
math.noise(0,aw,0),
math.noise(0,0,aw)
)*am.HumanizeRadius

local ay=au+(av*am.Prediction)+ax

local az=am.AimMethod
local aA=am.Smoothness

if az=="HRP"or az=="HRP + Camera Lock"then
local aB=CFrame.lookAt(as.Position,Vector3.new(ay.X,as.Position.Y,ay.Z))
as.CFrame=as.CFrame:Lerp(aB,aA)
end

if az=="Camera Lock"or az=="HRP + Camera Lock"then
local aB=CFrame.lookAt(t.CFrame.Position,ay)
t.CFrame=t.CFrame:Lerp(aB,aA)
end
end

if at-ao<1.9 then return end

local au
local av=am.Distance
local aw=as.Position

for ax,ay in pairs(A:GetChildren())do
local az=ay:FindFirstChild"HumanoidRootPart"
local aA=ay:FindFirstChild"Humanoid"

if az and aA and aA.Health>0 then
local aB=(az.Position-aw).Magnitude
if aB<=av then
av=aB
au=az
end
end
end

if au then
local ax=true

if am.FacingCheck then
local ay=au.Position.X-aw.X
local az=au.Position.Z-aw.Z
local aA=math.sqrt(ay*ay+az*az)

if aA>0 then
local aB=as.CFrame.LookVector
local aC=((ay/aA)*aB.X)+((az/aA)*aB.Z)

if aC<0.4 then
ax=false
end
end
end

if ax then
ao=at
x:FireServer("UseActorAbility",{getKillerAttackBuffer(ar.Name)})

if am.AutoLock then
aq=au
ap=at+am.LockDuration
end
end
end
end)
end

al:AddSection'Auto M1'

al:AddToggle{
Name='Enable Auto M1',
Callback=function(ar)
am.Enabled=ar
AutoM1_FUNC()
end
}

al:AddToggle{
Name='Facing Check',
Callback=function(ar)
am.FacingCheck=ar
end
}

al:AddToggle{
Name='Auto Lock (On Attack)',
Callback=function(ar)
am.AutoLock=ar
end
}

al:AddDropdown{
Name='Aim Method',
Description='Choose aim method',
Options={"HRP","Camera Lock","HRP + Camera Lock"},
Default=am.AimMethod,
Callback=function(ar)
am.AimMethod=ar
end
}

al:AddSlider{
Name='Aim Lock Duration',
Min=0.1,
Max=3,
Default=0.7,
Callback=function(ar)
am.LockDuration=ar
end
}

al:AddSlider{
Name='Aim Smoothness (Legit)',
Min=0.01,
Max=0.15,
Default=0.05,
Callback=function(ar)
am.Smoothness=ar
end
}

al:AddSlider{
Name='Auto Lock Prediction',
Min=0,
Max=1,
Default=0.1,
Callback=function(ar)
am.Prediction=ar
end
}

al:AddSlider{
Name='Attack Distance',
Min=5,
Max=30,
Default=15,
Callback=function(ar)
am.Distance=ar
end
}

end

do
local am={
Enabled=false,
Radius=18,
Cooldown=0.8
}

local an={JohnDoe='\3\b\0\0\000404Error'
,Slasher=
"\3\n\0\0\0RagingPace"
}


local ao={}
local ap=0

local function FireDodge()
if not am.Enabled then return end
if tick()-ap<am.Cooldown then return end

local aq=r.Character
if not aq then return end

local ar=an[aq.Name]

if ar and x then
x:FireServer("UseActorAbility",{buffer.fromstring(ar)})
ap=tick()
end
end

local function OnSoundPlayed(aq)
local ar=tostring(aq.SoundId):match"%d+"
if ar and I.TriggerSounds[ar]then
local as=I.ChanceSounds[ar]and 75 or am.Radius
local at=FindTarget{Folder=A,MaxDist=as,IgnoreSelf=true}

if at then
FireDodge()
end
end
end

o.sounds.on(OnSoundPlayed)

local function AutoDodge_FUNC(aq)
o.disconnectAll(ao)


end

al:AddSection'Auto Dodge'

al:AddToggle{
Name='Auto Raging Pace/404',
Description='Punch/Slash/Dagger/Shoot/Axe',
Callback=function(aq)
am.Enabled=aq
AutoDodge_FUNC(aq)
end
}

al:AddSlider{
Name='Dodge Radius',
Min=5,
Max=40,
Default=18,
Callback=function(aq)
am.Radius=aq
end
}

al:AddSection'Anti Backstab'

end

do
local am={
Enabled=false,
ShowCone=false,
Mode="Behind",
Range=10,
Angle=90
}


local an={
["99820161736138"]=true,
["86710781315432"]=true,
["144352131"]=true
}

local ao={}
local ap={}
local aq

local ar={}

local as=function(as,at)
if not ar[as]then
local au=Instance.new"Part"
au.Anchored=true
au.CanCollide=false
au.CanTouch=false
au.CanQuery=false
au.CastShadow=false
au.Material=Enum.Material.Neon
au.Shape=at and Enum.PartType.Cylinder or Enum.PartType.Block
au.Parent=workspace
ar[as]=au
end
return ar[as]
end

local at=function()
for at,au in pairs(ar)do
au.Transparency=1
end
end

local au=function(au,av,aw,ax)
local ay=as(au,false)
local az=(aw-av).Magnitude
ay.Size=Vector3.new(0.08,0.08,az)
ay.CFrame=CFrame.lookAt(av,aw)*CFrame.new(0,0,-az/2)
ay.Color=ax
ay.Transparency=0
end

local av=function(av,aw,ax,ay)
local az=as(av,true)
az.Size=Vector3.new(0.05,ax*2,ax*2)
az.CFrame=CFrame.new(aw)*CFrame.Angles(0,0,math.rad(90))
az.Color=ay
az.Transparency=0.7
end

local aw=function(aw,ax,ay)
local az=as(aw,false)
az.Size=Vector3.new(0.5,0.5,0.5)
az.CFrame=CFrame.new(ax)
az.Color=ay
az.Transparency=0
return az
end

local ax=function()
local ax={}

for ay,az in ipairs(A:GetChildren())do
if az:IsA"Model"then
local aA=string.lower(az.Name):gsub("%s+","")
if aA=="twotime"and az:FindFirstChild"HumanoidRootPart"then
table.insert(ax,az)
end
end
end

return ax
end

local ay=false
local az

local aA=function()
local aA=r.Character
local aB=aA and aA:FindFirstChild"HumanoidRootPart"
if not aB then return end

local aC=ax()
ay=false
az=nil
local aD=math.huge

for aE,aF in ipairs(aC)do
local aG=aF:FindFirstChild"HumanoidRootPart"
if aG then
local aH=(aG.Position-aB.Position).Magnitude
local aI=false

if am.Mode=="Around"then
if aH<=am.Range then
aI=true
end
elseif am.Mode=="Behind"then
if aH<=am.Range then
local aJ=aB.CFrame.LookVector
local aK=aG.Position-aB.Position
local aL=aK.Magnitude>0.05 and aK.Unit or(-aJ)
local aM=-aJ
local aN=aM:Dot(aL)
local aO=math.deg(math.acos(math.clamp(aN,-1,1)))

if aO<=am.Angle/2 then
aI=true
end
end
end

if aI then
ay=true
if aH<aD then
aD=aH
az=aF
end
elseif not az then
az=aF
end
end
end

if am.ShowCone then
local aE=az and az:FindFirstChild"HumanoidRootPart"
local aF=aE and aE.Position or nil

if am.Mode=="Around"then
as"FrameCenterToLeft".Transparency=1
as"FrameCenterToRight".Transparency=1
as"CP_Center".Transparency=1
as"CP_Left".Transparency=1
as"CP_Right".Transparency=1
as"LineToT_Center".Transparency=1
as"LineToT_Left".Transparency=1
as"LineToT_Right".Transparency=1

local aG=ay and Color3.fromRGB(50,255,50)or Color3.fromRGB(255,50,50)
av("MainCircle",aB.Position-Vector3.new(0,0.8,0),am.Range,aG)

elseif am.Mode=="Behind"then
as("MainCircle",true).Transparency=1

local aG=-aB.CFrame.LookVector
local aH=aB.CFrame.LookVector
local aI=math.rad(am.Angle/2)

local aJ=aB.Position+aG*am.Range-Vector3.new(0,0.8,0)

local aK=(CFrame.new(Vector3.zero,aH)*CFrame.Angles(0,aI,0)).LookVector
local aL=(CFrame.new(Vector3.zero,aH)*CFrame.Angles(0,-aI,0)).LookVector

local aM=am.Range*(90/math.max(am.Angle,10))
local aN=aJ+aK*aM
local aO=aJ+aL*aM

local aP=Color3.fromRGB(255,255,0)
au("FrameCenterToLeft",aJ,aN,aP)
au("FrameCenterToRight",aJ,aO,aP)

local aQ=Color3.fromRGB(150,255,0)
aw("CP_Center",aJ,aQ)
aw("CP_Left",aN,aQ)
aw("CP_Right",aO,aQ)

if ay and aF then
au("LineToT_Center",aJ,aF,Color3.fromRGB(255,0,0))
au("LineToT_Left",aN,aF,Color3.fromRGB(255,0,0))
au("LineToT_Right",aO,aF,Color3.fromRGB(255,0,0))
else
as"LineToT_Center".Transparency=1
as"LineToT_Left".Transparency=1
as"LineToT_Right".Transparency=1
end
end
else
at()
end
end

local aB=function()
if am.Enabled or am.ShowCone then
if not aq then
aq=f.Heartbeat:Connect(aA)
end
else
if aq then
aq:Disconnect()
aq=nil
at()
end
end
end

local aC=function(aC)
if not am.Enabled then return end

local aD=tostring(aC.SoundId):match"%d+"
if not aD then return end

if an[aD]then
if ay and az then
local aE=r.Character
local aF=aE and aE:FindFirstChild"HumanoidRootPart"
local aG=aE and aE:FindFirstChild"Humanoid"
local aH=az:FindFirstChild"HumanoidRootPart"

if aF and aH and aG then
aG.AutoRotate=false

local aI=aH.Position
local aJ=CFrame.lookAt(aF.Position,Vector3.new(aI.X,aF.Position.Y,aI.Z))

local aK=Instance.new"BodyGyro"
aK.MaxTorque=Vector3.new(0,math.huge,0)
aK.D=500
aK.P=50000
aK.CFrame=aJ
aK.Parent=aF

task.delay(0.2,function()
if aK then aK:Destroy()end
if aG then aG.AutoRotate=true end
end)
end
end
end
end

local aD
aD=function(aE)
if not aE:IsA"Sound"or ao[aE]then return end

local aF=aE.Played:Connect(function()aC(aE)end)
local aG=aE:GetPropertyChangedSignal"IsPlaying":Connect(function()
if aE.IsPlaying then aC(aE)end
end)

local aH
aH=aE.Destroying:Connect(function()
aF:Disconnect();aG:Disconnect();aH:Disconnect()
ao[aE]=nil
end)

ao[aE]=true
if aE.IsPlaying then aC(aE)end
end

local function AntiBackstab_FUNC(aE)
o.disconnectAll(ap)

if aE then
for aF,aG in ipairs(workspace:GetDescendants())do
if aG:IsA"Sound"then aD(aG)end
end

table.insert(ap,workspace.DescendantAdded:Connect(function(aF)
if aF:IsA"Sound"then aD(aF)end
end))
end
end

al:AddToggle{
Name='Anti Backstab',
Callback=function(aE)
am.Enabled=aE
AntiBackstab_FUNC(aE)
aB()
end
}

al:AddToggle{
Name='Show cone checking',
Callback=function(aE)
am.ShowCone=aE
aB()
end
}

al:AddDropdown{
Name="Checking Area",
Options={"Behind","Around"},
Callback=function(aE)
am.Mode=aE
end
}

al:AddSlider{
Name='Cone / Circle Range',
Min=5,
Max=30,
Default=10,
Callback=function(aE)
am.Range=aE
end
}

al:AddSlider{
Name='Cone Angle',
Min=10,
Max=180,
Default=90,
Callback=function(aE)
am.Angle=aE
end
}

end

do
al:AddSection'Killers'

local am={
AutoQTE=false,
Method="Instance",
Infinite=false
}

local an=0.12
local ao=0.04
local ap=false
local aq
local ar=0
local as=k.TouchEnabled and not k.MouseEnabled

local function getQTEUI()
if not s then return nil end
for at,au in ipairs{"TemporaryUI","MainUI"}do
local av=s:FindFirstChild(au)
if av then
local aw=av:FindFirstChild"QTE"
if aw then return aw end
end
end
return s:FindFirstChild"QTE"
end

local function clickQTE(at)
local au=at:FindFirstChild("ClickArea",true)
if not au then
for av,aw in ipairs(at:GetDescendants())do
if(aw:IsA"ImageButton"or aw:IsA"TextButton")and aw.Visible then
au=aw
break
end
end
end
if not au and at:IsA"GuiObject"and at.Visible then
au=at
end
if not au then return end
local av=au.AbsolutePosition
local aw=au.AbsoluteSize
local ax=av.X+aw.X/2
local ay=av.Y+aw.Y/2
if as then
i:SendTouchEvent(1,0,ax,ay)
task.wait(0.01)
i:SendTouchEvent(1,2,ax,ay)
else
i:SendMouseButtonEvent(ax,ay,0,true,game,1)
task.wait(0.01)
i:SendMouseButtonEvent(ax,ay,0,false,game,1)
end
end

local function manualLoop()
local at=getQTEUI()
if not at or not at.Visible then return end
local au=at:FindFirstChild("Line",true)
if not au then return end
local av=au.Position.X.Scale
for aw,ax in ipairs(at:GetDescendants())do
if ax.Name:find"Zone"and ax:IsA"GuiObject"and ax.Visible then
local ay=ax.Position.X.Scale-ax.Size.X.Scale/2
local az=ax.Position.X.Scale+ax.Size.X.Scale/2
if av>=ay and av<=az then
if os.clock()-ar>=ao then
ar=os.clock()
clickQTE(at)
end
return
end
end
end
end

local function startManual()
if aq then return end
aq=f.Heartbeat:Connect(manualLoop)
end

local function stopManual()
if aq then
aq:Disconnect()
aq=nil
end
end

local function HookAzureMinigame()
if ap then return true end
local at,au=pcall(function()
return require(u.Killers.Azure.Config.cl_WorkaroundModules.cl_ConstructQTE)
end)
if not at or not au or type(au.new)~="function"then
return false
end
local av=au.new
au.new=function(aw,ax)
local ay=av(aw,ax)
if ay then
if am.Infinite then
ay.FailedAttempts=-math.huge
end
if am.AutoQTE and am.Method=="Instance"then
task.defer(function()
task.wait(an)
if am.AutoQTE and am.Method=="Instance"and ay and type(ay.AddProgress)=="function"then
ay:AddProgress(100)
end
end)
end
end
return ay
end
ap=true
return true
end

local at=al:AddToggle{
Name='Auto Trap minigame',
Default=am.AutoQTE,
Callback=function(at)
am.AutoQTE=at
if at then
if am.Method=="Manual"then
startManual()
elseif not HookAzureMinigame()then
am.AutoQTE=false
end
else
stopManual()
end
end
}

local au=al:AddDropdown{
Name='QTE Method',
Options={"Manual","Instance"},
Default=am.Method,
Callback=function(au)
am.Method=au
if am.AutoQTE then
stopManual()
if au=="Manual"then
startManual()
else
HookAzureMinigame()
end
end
end
}

local av=al:AddToggle{
Name='Infinite Attempts',
Callback=function(av)
am.Infinite=av
if av then
HookAzureMinigame()
end
end
}








local aw={
Settings={
Enabled=false,
TentaclesEnabled=false,
SpikesEnabled=false,
AimSmoothness=0.15,
VelocitySmoothFactor=0.15,
SearchType="World_3D",
MaxDistance=math.huge,
FOVRadius=360,
AdditionalLeadTime=0.05,
MaxPredictTime=1.25,
MaxTargetSpeed=120,
TargetRefresh=0.1,
GrabWallCheck=true,
SpikesWallCheck=true,
},
State={CurrentTarget=nil,Actor=nil,Mode=nil,AimEndTime=0,
VelocityTable={},Status="Disabled"},
}


local ax="AzureAimV2_BeforeGameAim"
local ay,az,aA
local aB,aC,aD=0,0,0 local
aE, aF=-math.huge, -math.huge
local aG,aH=aw.Settings,aw.State

local function folder()
if A and A:IsDescendantOf(b)then
return A
end

local aI=b:FindFirstChild"Players"
return aI and aI:FindFirstChild"Survivors"
end

local function alpha(aI,aJ)
return 1-(1-math.clamp(aI,0,1))^(math.max(aJ,0)*60)
end

local function clearAim()
aH.CurrentTarget=nil
aH.Mode=nil
aH.AimEndTime=0
aH.SpikeTrack=nil
aD=0
end

local function restorePatch()
if aA then
if aA.Entry.Callback==aA.Wrapper then aA.Entry.Callback=aA.Original end
aA=nil
end
end

local function isLocalActor(aI)
return type(aI)=="table"and not aI.Destroyed
and typeof(aI.Rig)=="Instance"and aI.Rig:IsA"Model"and aI.Rig.Parent
and(aI.Player==r or aI.Rig==r.Character)
and type(aI.Config)=="table"and type(aI.Config.Grab)=="table"
and type(aI.Config.GolemFissure)=="table"and type(aI.State)=="table"
end

local function getActor()
if not az and os.clock()-aE>=2 then
aE=os.clock()
local aI,aJ=pcall(function()
return require(d.Modules.Gameplay.Actors)
end)
if aI and type(aJ)=="table"then az=aJ end
end
local aI=az and az.CurrentActors
if type(aI)~="table"then return nil end
local aJ=aI[r]
if isLocalActor(aJ)then return aJ end
for aK,aL in pairs(aI)do
if isLocalActor(aL)then return aL end
end
return nil
end

local function patchBlossom(aI)
local aJ=aI.Behavior
local aK=aJ and aJ.Abilities and aJ.Abilities.Blossom
if type(aK)~="table"or type(aK.Callback)~="function"then return end
if aA and aA.Entry==aK and aK.Callback==aA.Wrapper then return end
restorePatch()
local aL=aK.Callback
local function wrapper(aM,aN,...)

local aO=table.pack(aL(aM,aN,...))
if aM==aH.Actor then
if aN=="Plant"then
clearAim()
local aP=aM.Config.Blossom or{}
aH.SuppressUntil=os.clock()+(aP.Windup or 0.8)+(aP.Endlag or 0.5)
elseif aN=="Golem"and aG.Enabled and aG.SpikesEnabled and isLocalActor(aM)then
aH.SuppressUntil=nil
local aP=aM.Config.GolemFissure
aH.Mode="Spikes"
aH.AimEndTime=os.clock()+(aP.Windup or 0.8)
aH.SpikeTrack=aM.Animations and aM.Animations.GolemFissure
aH.CurrentTarget=nil
aD=aG.TargetRefresh
end
end
return table.unpack(aO,1,aO.n)
end
aK.Callback=wrapper
aA={Entry=aK,Original=aL,Wrapper=wrapper}
end

local function updateVelocities(aI)
local aJ=folder()
if not aJ then table.clear(aH.VelocityTable);return end
local aK={}
for aL,aM in ipairs(aJ:GetChildren())do
local aN=aM:FindFirstChild"HumanoidRootPart"
local aO=aM:FindFirstChildOfClass"Humanoid"
if aN and aN:IsA"BasePart"and aO and aO.Health>0 then
aK[aM]=true
local aP=aN.Position
local aQ=aH.VelocityTable[aM]
if not aQ or aQ.Root~=aN then
aH.VelocityTable[aM]={Root=aN,Position=aP,Velocity=Vector3.zero}
else
local aR=aI>0 and(aP-aQ.Position)/aI or Vector3.zero
if aI>0.25 or aR.Magnitude>aG.MaxTargetSpeed then
aQ.Velocity=Vector3.zero
else
aQ.Velocity=aQ.Velocity:Lerp(aR,alpha(aG.VelocitySmoothFactor,aI))
end
aQ.Position=aP
end
end
end
for aL in pairs(aH.VelocityTable)do
if not aK[aL]then aH.VelocityTable[aL]=nil end
end
end

local function selectTarget(aI,aJ,aK,aL)
local aM,aN=folder(),b.CurrentCamera
if not aM or not aN then return nil end
local aO,aP=math.huge
local aQ=(aL=="Grab"and aG.GrabWallCheck)or(aL=="Spikes"and aG.SpikesWallCheck)
local aR=aQ and o.killerRayParams(aI.Rig)
for aS,aT in ipairs(aM:GetChildren())do
local aU=o.liveTargetRoot(aT,aM,aJ,aK,false,aL=="Grab")
if aU then
local aV=aU.Position-aJ
local aW=aV.Magnitude
local aX=true
if aG.SearchType=="Screen_2D"then
local aY,aZ=aN:WorldToViewportPoint(aU.Position)
aW=(Vector2.new(aY.X,aY.Y)-aN.ViewportSize/2).Magnitude
aX=aZ and aY.Z>0 and aW<=aG.FOVRadius
end
if aX and aW<aO and(not aR or aV.Magnitude<0.001
or not b:Raycast(aJ,aV,aR))then
aP,aO=aT,aW
end
end
end
return aP
end

local function predict(aI,aJ,aK,aL,aM)
local aN=aH.VelocityTable[aI]
local aO=aN and aN.Velocity or aJ.AssemblyLinearVelocity
if aO.Magnitude>aG.MaxTargetSpeed then aO=Vector3.zero end
local aP,aQ
if aM=="Grab"then
aP=aL.Config.Grab.HookSpeed or 270

aQ=aG.AdditionalLeadTime
else
local aR=aL.Config.GolemFissure

aP=(aR.StudInterval or 5)/math.max(0.001,aR.TimeInterval or 0.07)
aQ=math.max(0,aH.AimEndTime-os.clock())+aG.AdditionalLeadTime
aO=aO*Vector3.new(1,0,1)
end
local aR=aJ.Position+aO*aQ
local aS=o.interceptTime(aR-aK,aO,aP)
return aJ.Position+aO*math.clamp(aQ+aS,0,aG.MaxPredictTime)
end

local function render(aI)
local aJ=aH.Actor
if not aG.Enabled or not isLocalActor(aJ)then clearAim();return end
if aH.SuppressUntil and os.clock()<aH.SuppressUntil then
clearAim();aH.Status="Stigmatize: aim suppressed";return
end
local aK=aJ.Rig.PrimaryPart or aJ.Rig:FindFirstChild"HumanoidRootPart"
local aL=aJ.Rig:FindFirstChildOfClass"Humanoid"
local aM=b.CurrentCamera
if not aK or not aL or aL.Health<=0 or not aM then clearAim();return end
local aN
if aH.Mode=="Spikes"and aG.SpikesEnabled and os.clock()<aH.AimEndTime
and(not aH.SpikeTrack or aH.SpikeTrack.IsPlaying)then
aN="Spikes"
elseif aG.TentaclesEnabled and aJ.State.GrabAimingSequence==true then
aN="Grab"
end
if not aN then clearAim();aH.Status="Waiting for ability";return end
if aN~=aH.Mode then clearAim();aH.Mode=aN;aD=aG.TargetRefresh end
local aO=math.min(aG.MaxDistance,aN=="Grab"and(aJ.Config.Grab.HookRange or 60)
or(aJ.Config.GolemFissure.Distance or 85))
aD=aD+aI
if aD>=aG.TargetRefresh then
aD=0
aH.CurrentTarget=selectTarget(aJ,aK.Position,aO,aN)
end
local aP=o.liveTargetRoot(aH.CurrentTarget,folder(),aK.Position,aO,false,aN=="Grab")
if not aP then aH.CurrentTarget=nil;aH.Status="No eligible target";return end
local aQ=predict(aH.CurrentTarget,aP,aK.Position,aJ,aN)
if(aQ-aM.CFrame.Position).Magnitude<0.001 then return end
local aR=alpha(aG.AimSmoothness,aI)

aM.CFrame=aM.CFrame:Lerp(CFrame.lookAt(aM.CFrame.Position,aQ),aR)
if aN=="Spikes"then
local aS=Vector3.new(aQ.X,aK.Position.Y,aQ.Z)
if(aS-aK.Position).Magnitude>0.001 then
local aT=CFrame.lookAt(aK.Position,aS)
aK.CFrame=CFrame.new(aK.Position)*aK.CFrame.Rotation:Lerp(aT.Rotation,aR)
end
end

aH.Status=aN..": "..aH.CurrentTarget.Name
end

function aw.UpdateState()
aG.Enabled=aG.TentaclesEnabled or aG.SpikesEnabled
if not aG.Enabled then
if ay then ay:Disconnect();ay=nil end
f:UnbindFromRenderStep(ax)
restorePatch()
clearAim()
aH.Actor=nil
table.clear(aH.VelocityTable)
aH.Status="Disabled"
return
end
if aH.Mode=="Spikes"and not aG.SpikesEnabled then clearAim()end
if aH.Mode=="Grab"and not aG.TentaclesEnabled then clearAim()end
if ay then return end
aB,aC=0.2,0
ay=f.Heartbeat:Connect(function(aI)
aC=aC+aI
if aC>=3.333333333333333E-2 then updateVelocities(aC);aC=0 end
aB=aB+aI
if aB<0.2 then return end
aB=0
local aJ=getActor()
if aJ~=aH.Actor then
restorePatch();clearAim();aH.Actor=aJ
end
if aJ then
patchBlossom(aJ)
else
aH.Status="Local Azure actor not found"
end
end)
f:BindToRenderStep(ax,Enum.RenderPriority.Camera.Value+1,render)
end

function aw.Destroy()
aG.TentaclesEnabled,aG.SpikesEnabled=false,false
aw.UpdateState()
end



local aI=math.clamp(tonumber(C.AzureLaunchBoostPercent)or 0,0,200)
local aJ=false
local aK

local function installAzureLaunchHook()
if aJ then return end
local aL=getNetworkLibrary()
if type(aL)~="table"or type(aL.FireServerConnection)~="function"then return end
aJ=true
aK=hookfunction(aL.FireServerConnection,function(aM,aN,aO,...)
local aP={...}
if aI>0
and aN==r.Name.."AzureUpdateMouse"
and r.Character and r.Character.Name=="Azure"
and typeof(aP[1])=="Vector3"then
aP[1]=aP[1]*(1+aI/100)
end
return aK(aM,aN,aO,unpack(aP))
end)
end

local aL=al:AddSlider{
Name="Launch Velocity Boost (%)",
Min=0,
Max=200,
Default=aI,
Decimals=0,
Callback=function(aL)
aI=math.clamp(math.floor((tonumber(aL)or 0)+0.5),0,200)
C.AzureLaunchBoostPercent=aI
if aI>0 then installAzureLaunchHook()end
end,
}

local aM=al:AddToggle{
Name="Aim on Tentacles (Grab)",
Default=false,
Callback=function(aM)
aw.Settings.TentaclesEnabled=aM
aw.UpdateState()
end,
}

local aN=al:AddToggle{
Name="Aim on Unearthing (Golem only)",
Default=false,
Callback=function(aN)
aw.Settings.SpikesEnabled=aN
aw.UpdateState()
end,
}

local aO=false
local aP=false
local aQ
local aR=-math.huge

local function installAzureKickHook()
if aP then return end
local aS=getNetworkLibrary()
if type(aS)~="table"or type(aS.FireServerConnection)~="function"then return end
aP=true
aQ=hookfunction(aS.FireServerConnection,function(aT,aU,aV,...)
local aW={...}
local aX=r.Character
if aO
and aX and aX.Name=="Azure"
and aU==r.Name.."AzureUpdateMouse"then
local aY=aX:FindFirstChild"HumanoidRootPart"
if aY and typeof(aW[1])=="Vector3"then
aY.Anchored=true
task.spawn(function()
task.wait(2)
if tick()-aR>=1 and aY.Parent then
aY.Anchored=false
end
end)
aR=tick()
aW[1]=aY.Position-Vector3.new(0,7000,0)
end
end
return aQ(aT,aU,aV,unpack(aW))
end)
end

local aS=al:AddToggle{
Name="Azure Exploit kick",
Description="Breaks the grabbed character (rage)",
Callback=function(aS)
aO=aS
if aS then installAzureKickHook()end
end,
}



al:AddList{
Name="Azure",
Elems={
au,
at,
av,
aM,
aN,
aL,
aS
}
}

end

do
local am

function Auto_Nosferatu_Hook_FUNC()

if am then
am:Disconnect()
am=nil
end

if not C.ANosferatuHook then return end

local an=r.PlayerGui:WaitForChild("TemporaryUI",5)
if not an then return end

local function fireLoop(ao)
local ap=ao
task.spawn(function()
while true do
if not C.ANosferatuHook then break end
if not ap or not ap:IsDescendantOf(game)then break end

local aq=workspace.Players:FindFirstChild"Killers"
local ar=aq and aq:FindFirstChild"Nosferatu"
local as=ar and c:GetPlayerFromCharacter(ar)

if as and x then
x:FireServer(as.Name.."NosHookQTE",{buffer.fromstring"\1\1"})
end

task.wait(C.ANosferatuHookCoolDown)
end
end)
end

local ao=an:FindFirstChild"QTE"
if ao and ao:IsA"Frame"then
fireLoop(ao)
end

am=an.ChildAdded:Connect(function(ap)
if ap.Name=="QTE"then
task.wait(1)
fireLoop(ap)
end
end)
end

local an=al:AddToggle{
Name='Auto Hook minigame',
Callback=function(an)
C.ANosferatuHook=an
Auto_Nosferatu_Hook_FUNC()
end
}

local ao=al:AddSlider{
Name='Minigame CoolDown',
Min=0.1,
Max=1,
Default=C.ANosferatuHookCoolDown,
Callback=function(ao)
C.ANosferatuHookCoolDown=ao
end
}

local ap={}

local function modifyNosConfig(aq)
local ar,as=pcall(function()
return require(u.Killers.Nosferatu.Config)
end)
if ar and type(as)=="table"then
aq(as)
end

pcall(function()
for at,au in pairs(getgc(true))do
if type(au)=="table"then
if rawget(au,"AscentFlight")or rawget(au,"AscentBite")or rawget(au,"Spire")then
aq(au)
elseif rawget(au,"Config")and type(au.Config)=="table"and(au.Config.AscentFlight or au.Config.Spire)then
aq(au.Config)
end
end
end
end)
end

local aq=al:AddToggle{
Name='Unlimited fly',
Callback=function(aq)
modifyNosConfig(function(ar)
if ar.AscentFlight then
if ap.Duration==nil then
ap.Duration=ar.AscentFlight.Duration or 10
end
ar.AscentFlight.Duration=aq and 999999 or ap.Duration
end
end)
end
}

local ar=al:AddToggle{
Name='Dive Control',
Callback=function(ar)
modifyNosConfig(function(as)
if as.AscentBite then
if ap.TurnSpeed==nil then
ap.TurnSpeed=as.AscentBite.TurnSpeed or 4
end
as.AscentBite.TurnSpeed=ar and 999999 or ap.TurnSpeed
end

if as.Ascent then
if ap.CanTurn==nil then
ap.CanTurn=as.Ascent.CanTurn or false
end
as.Ascent.CanTurn=ar and true or ap.CanTurn
end
end)
end
}

local as=al:AddToggle{
Name='Cataclysm Control',
Callback=function(as)
modifyNosConfig(function(at)
if at.Spire then
if ap.TurnControl==nil then
ap.TurnControl=at.Spire.TurnControl or 10
end
at.Spire.TurnControl=as and 999999 or ap.TurnControl
end
end)
end
}

local at={
Settings={
Enabled=false,
AimSmoothness=0.5,
},
State={
CurrentTarget=nil,
}
}

local function HandleDiveAim(au)
if not at.Settings.Enabled then return end

local av=GetMyRoot()
if not av then return end

local aw=av:FindFirstChildWhichIsA"BodyVelocity"
local ax=aw and aw.MaxForce.X==10000000
and aw.MaxForce.Y==10000000

if not ax then
at.State.CurrentTarget=nil
return
end

local ay=at.State.CurrentTarget
local az=ay and ay:FindFirstChildOfClass"Humanoid"
local aA=ay and ay:FindFirstChild"HumanoidRootPart"
if not aA or not az or az.Health<=0
or not A or not ay:IsDescendantOf(A)then
ay=FindTarget{Folder=A,Screen2D=true}
at.State.CurrentTarget=ay
aA=ay and ay:FindFirstChild"HumanoidRootPart"
end
if not aA then return end




local aB=aA.AssemblyLinearVelocity
if aB.Magnitude>100 then aB=Vector3.zero end
local aC=aA.Position+aB*0.08
local aD=aC-av.Position
if aD.Magnitude<=0.05 then return end

local aE=1-math.exp(-18*math.min(tonumber(au)or 1.6666666666666665E-2,0.1))
t.CFrame=t.CFrame:Lerp(CFrame.lookAt(t.CFrame.Position,aC),aE)

local aF=aw.Velocity
local aG=math.max(aF.Magnitude,av.AssemblyLinearVelocity.Magnitude)
if aG>5 then
local aH=aD.Unit*aG
aw.Velocity=aF:Lerp(aH,aE)
end
end

local function ToggleNosferatuMain(au)
at.Settings.Enabled=au

if au then
f:BindToRenderStep("NosDiveAimbot",Enum.RenderPriority.Camera.Value+1,HandleDiveAim)
else
f:UnbindFromRenderStep"NosDiveAimbot"
at.State.CurrentTarget=nil
end
end

local au=al:AddToggle{
Name="Nosferatu Dive Aimbot",
Callback=ToggleNosferatuMain
}

local av={
Settings={
Smoothness=1,
AdditionalLead=0.03,
MaxLeadTime=1.25,
TargetRefresh=0.1,
WallCheck=false,
MaxTargetSpeed=120,
},
State={Actor=nil,Target=nil,Status="Disabled"},
}

local aw
do
local ax=av.Settings
local ay=av.State
local az="NosferatuBloodhookBodyAim"
local aA,aB
local aC=0 local
aD, aE=-math.huge, -math.huge
local aF,aG,aH
local aI=0
local aJ,aK
local aL=setmetatable({},{__mode="k"})

local function restoreRotation()
if aJ and aJ.Parent then
aJ.AutoRotate=aK
end
aJ,aK=nil,nil
end

local function clearCast()
restoreRotation()
aF,aG,aH=nil,nil,nil
ay.Target=nil
aI=ax.TargetRefresh
end

local function survivors()
if A and A:IsDescendantOf(b)then return A end
local aM=b:FindFirstChild"Players"
return aM and aM:FindFirstChild"Survivors"
end

local function lookupActor()
if not aB and os.clock()-aD>=2 then
aD=os.clock()
local aM,aN=pcall(function()
return require(d.Modules.Gameplay.Actors)
end)
if aM and type(aN)=="table"then aB=aN end
end
local aM=aB and aB.CurrentActors
if type(aM)~="table"then return nil end
local function valid(aN)
return type(aN)=="table"and not aN.Destroyed
and(aN.ActorName=="Nosferatu")
and(aN.Player==r or aN.Rig==r.Character)
and typeof(aN.Rig)=="Instance"and aN.Rig.Parent
and type(aN.Config)=="table"and type(aN.Config.Uppercut)=="table"
end
if valid(aM[r])then return aM[r]end
if r.Character and valid(aM[r.Character])then return aM[r.Character]end
for aN,aO in pairs(aM)do
if valid(aO)then return aO end
end
return nil
end

local function findTarget(aM,aN,aO)
local aP=survivors()
if not aP then return nil end
local aQ,aR=math.huge
local aS=ax.WallCheck and o.killerRayParams(aM)
for aT,aU in ipairs(aP:GetChildren())do
if aU:IsA"Model"then
local aV=o.liveTargetRoot(aU,aP,aN,aO,true,false)
if aV then
local aW=aV.Position-aN
local aX=aW.Magnitude
if aX<aQ and(not aS or aX<0.001
or not b:Raycast(aN,aW,aS))then
aR,aQ=aU,aX
end
end
end
end
return aR
end

local function predict(aM,aN,aO,aP)
local aQ=os.clock()
local aR=aM.AssemblyLinearVelocity
if aR.Magnitude>ax.MaxTargetSpeed then aR=Vector3.zero end

aR=aR*Vector3.new(1,0,1)
local aS=aL[aM]
if aS and aQ-aS.Time<0.5 then
aR=aS.Velocity:Lerp(aR,1-math.exp(-14*math.max(0,aQ-aS.Time)))
end
aL[aM]={Time=aQ,Velocity=aR}
local aT=aP+ax.AdditionalLead
local aU=aM.Position+aR*aT-aN
local aV=math.clamp(aT+o.interceptTime(aU,aR,aO),0,ax.MaxLeadTime)
return aM.Position+aR*aV
end

local function render(aM)
if not C.NosferatuBloodhookAim then clearCast();return end
local aN=ay.Actor
if not aN or aN.Destroyed or not aN.Rig or not aN.Rig.Parent
or(aN.Player~=r and aN.Rig~=r.Character)then
clearCast();return
end
local aO=aN.Rig
local aP=aO.PrimaryPart or aO:FindFirstChild"HumanoidRootPart"
local aQ=aO:FindFirstChildOfClass"Humanoid"
if not aP or not aQ or aQ.Health<=0 or aP.Anchored then clearCast();return end

local aR=aN.Animations and aN.Animations.Uppercut
local aS=aN.Animations and aN.Animations.UppercutPullingLoop
local aT=aN.Animations and aN.Animations.UppercutWinner
if not aR or not aR.IsPlaying or aR.WeightTarget<=0
or(aS and aS.IsPlaying and aS.WeightTarget>0)
or(aT and aT.IsPlaying and aT.WeightTarget>0)then
clearCast();ay.Status="Waiting for Bloodhook";return
end
local aU=os.clock()
local aV=aR.TimePosition
if aR~=aF or(aG and aV<aG-0.1)then
clearCast()
aF=aR
local aW=math.abs(aR.Speed)

aH=aU-aV/(aW>0.001 and aW or 1)
end
aG=aV
local aW=aN.Config.Uppercut
local aX=aW.Windup or(0.8333333333333334)
local aY=aX-(aU-aH)
if aY<=0 then

restoreRotation();ay.Target=nil;ay.Status="Released: body aim stopped";return
end
local aZ=aW.ProjectileSpeed or 330
local a_=aW.ProjectileLifetime or(0.3333333333333333)
if aZ<=0 or a_<=0 then clearCast();return end
local a0=aZ*a_
aI=aI+aM
if aI>=ax.TargetRefresh then
aI=0
ay.Target=findTarget(aO,aP.Position,a0)
end
local a1=o.liveTargetRoot(ay.Target,survivors(),aP.Position,a0,true,false)
if not a1 then
ay.Target=nil;restoreRotation();ay.Status="No target in reach";return
end
local a2=predict(a1,aP.Position,aZ,aY)
local a3=Vector3.new(a2.X,aP.Position.Y,a2.Z)
if(a3-aP.Position).Magnitude<0.001 then return end
if aJ~=aQ then
restoreRotation()
aJ,aK=aQ,aQ.AutoRotate
aQ.AutoRotate=false
end
local a4=1-(1-math.clamp(ax.Smoothness,0,1))^(math.max(0,aM)*60)
local a5=CFrame.lookAt(aP.Position,a3)
aP.CFrame=CFrame.new(aP.Position)*aP.CFrame.Rotation:Lerp(a5.Rotation,a4)
ay.Status="Aiming at "..ay.Target.Name
end

function av.SetEnabled(aM)
C.NosferatuBloodhookAim=aM==true
if aA then aA:Disconnect();aA=nil end
f:UnbindFromRenderStep(az)
clearCast()
ay.Actor=nil
if not aM then
table.clear(aL)
ay.Status="Disabled"
return
end
aC=0.2
aA=f.Heartbeat:Connect(function(aN)
aC=aC+aN
if aC<0.2 then return end
aC=0
local aO=lookupActor()
if aO~=ay.Actor then clearCast();ay.Actor=aO end
if not aO then
ay.Status="Local Nosferatu actor unavailable"
end
end)
f:BindToRenderStep(az,Enum.RenderPriority.Camera.Value+2,render)
end
end

aw=al:AddToggle{
Name="Bloodhook Aim",
Callback=function(ax)
av.SetEnabled(ax)
end,
}

local ax=al:AddToggle{
Name="Infinite Dive Hitbox Trail",
Description="Keeps the dive hitbox active",
Default=C.NosferatuInfiniteDive,
Callback=function(ax)
C.NosferatuInfiniteDive=ax
InstallSixerInfinitePursuitHook()
end
}

al:AddList{
Name="Nosferatu",
Elems={
an,
ao,
aq,
ar,
as,
au,
aw,
ax
}
}
end

do
local am="ForsakenNoliRushControl"
local an=false
local ao=false
local ap=0
local aq=false
local ar=false
local as=false
local at=false

local au=0
local av={}
local aw=1
local ax=false
local ay
local az
local aA

local aB=60
local aC=1



local aD=1
local aE=1.5
local aF=6.6

local aG=4

local aH=8

local aI=0.4
local aJ=14
local aK=22
local aL=8
local aM=math.rad(0.25)
o.NoliCollisionRayParams=RaycastParams.new()
o.NoliCollisionRayParams.FilterType=Enum.RaycastFilterType.Exclude
o.NoliCollisionRayParams.IgnoreWater=true



local function noliTurnRate(aN)
local aO=math.clamp(
(aE-aN)/aE,0,1)
local aP=1-math.cos(aO*math.pi/2)
return aD*(aF*aP+1)
end



local function noliShortestTurn(aN,aO,aP,aQ)
if not aQ or aQ<=0 then return aN end
if not aO then return aN end
local aR,aS=aO.X,aO.Z
if aR~=aR or aS~=aS then return aN end
local aT=math.sqrt(aR*aR+aS*aS)
if aT<1e-3 then return aN end
aR,aS=aR/aT,aS/aT
if not aN or aN.Magnitude<1e-3 then
return Vector3.new(aR,0,aS)
end
local aU,aV=aN.X,aN.Z
if aU~=aU or aV~=aV then return Vector3.new(aR,0,aS)end
local aW=math.sqrt(aU*aU+aV*aV)
if aW<1e-3 then return Vector3.new(aR,0,aS)end
aU,aV=aU/aW,aV/aW
local aX=math.clamp(aU*aR+aV*aS,-1,1)
local aY=math.acos(aX)
local aZ=math.min(aQ*aP,0.5)
local a_=2*math.asin(math.clamp(aZ/2,0,1))
if aY<=a_ then return Vector3.new(aR,0,aS)end
local a0=aV*aR-aU*aS
local a1=(a0<-1E-5)and-1 or 1
local a2=a_*a1
local a3,a4=math.cos(a2),math.sin(a2)
return Vector3.new(aU*a3+aV*a4,0,-aU*a4+aV*a3)
end

local function GetClosestPlayer(aN)
local aO
local aP=aN or math.huge
local aQ=GetMyRoot()
if not aQ then return nil end
local aR=aQ.Position

for aS,aT in pairs(c:GetPlayers())do
if aT~=r and aT.Character and aT.Character:FindFirstChild"HumanoidRootPart"and aT.Character:FindFirstChild"Humanoid"then
if aT.Character.Humanoid.Health>0 then
local aU=aT.Character.HumanoidRootPart.Position
local aV=(aU-aR).Magnitude

if aV<aP then
aP=aV
aO=aT
end
end
end
end

return aO
end


local function noliHasLOS(aN,aO,aP,aQ)
local aR=RaycastParams.new()
aR.FilterType=Enum.RaycastFilterType.Exclude
aR.FilterDescendantsInstances={aO,aP}
aR.IgnoreWater=true
local aS=aN.Position+Vector3.new(0,1.5,0)
return workspace:Raycast(aS,aQ-aS,aR)==nil
end

local function noliClearPath()
av={}
aw=1
ay=nil
au=0
end




local function noliRequestPath(aN,aO)
if ax then return end
local aP=os.clock()
local aQ=ay
and(Vector2.new(aO.X-ay.X,aO.Z-ay.Z).Magnitude>8)
if not aQ and(aP-au)<aI then return end

ax=true
task.spawn(function()
local aR=h:CreatePath{
AgentRadius=2,
AgentHeight=5,
AgentCanJump=false,
WaypointSpacing=3
}
local aS=pcall(function()
aR:ComputeAsync(aN.Position,aO)
end)
if aS and aR.Status==Enum.PathStatus.Success then
local aT=aR:GetWaypoints()
if#aT>0 then
local aU=1
for aV=1,#aT do
local aW=aT[aV].Position
local aX=Vector2.new(aW.X-aN.Position.X,aW.Z-aN.Position.Z).Magnitude
if aX>4 then aU=aV break end
end
av=aT
aw=math.min(aU,#aT)
ay=aT[#aT].Position
end
else
noliClearPath()
end
au=os.clock()
ax=false
end)
end

local function noliDirectDir(aN,aO)
local aP=Vector3.new(aO.X-aN.Position.X,0,aO.Z-aN.Position.Z)
if aP.Magnitude<0.5 then return nil end
return aP.Unit
end




local function noliSteerDirection(aN,aO,aP)
local aQ=aP and aP.Character
local aR=aQ and aQ:FindFirstChild"HumanoidRootPart"
if not aR then return nil end
local aS=aR.Position
local aT=aN.Position
local aU=Vector2.new(aS.X-aT.X,aS.Z-aT.Z).Magnitude

if aU<=aK
or noliHasLOS(aN,aO,aQ,aS+Vector3.new(0,1.5,0))then
noliClearPath()
return noliDirectDir(aN,aS)
end

noliRequestPath(aN,aS)

local aV=av
if not aV or#aV==0 then
return noliDirectDir(aN,aS)
end

local aW,aX=aT.X,aT.Z
local function d2(aY,aZ)
return math.sqrt((aY-aW)*(aY-aW)+(aZ-aX)*(aZ-aX))
end

while aw<#aV
and d2(aV[aw].Position.X,aV[aw].Position.Z)<5 do
aw=aw+1
end
local aY=aw

local aZ,a_=aW,aX
local a0=aJ
local a1,a2
for a3=aY,#aV do
local a4=aV[a3].Position
local a5=math.sqrt((a4.X-aZ)^2+(a4.Z-a_)^2)
if a5>=a0 then
local a6=a0/a5
a1=aZ+(a4.X-aZ)*a6
a2=a_+(a4.Z-a_)*a6
break
end
a0=a0-a5
aZ,a_=a4.X,a4.Z
end
if a1==nil then
return noliDirectDir(aN,aV[#aV].Position)
end

local a3=Vector3.new(a1,aT.Y+1.5,a2)
if not noliHasLOS(aN,aO,aQ,a3)then
local a4=aV[aY]
if not a4 then return noliDirectDir(aN,aS)end
local a5=Vector3.new(a4.Position.X-aW,0,a4.Position.Z-aX)
if a5.Magnitude<0.5 then return nil end
return a5.Unit
end

local a4=Vector3.new(a1-aW,0,a2-aX)
if a4.Magnitude<0.5 then return nil end
return a4.Unit
end

local function resetDashRuntime()
if ao then
ao=false
local aN=r.Character
local aO=aN and aN:FindFirstChildOfClass"Humanoid"
if aO then
aO.WalkSpeed=16
aO.AutoRotate=true
aO:Move(Vector3.new(0,0,0))
end
end
av={}
aw=1
ay=nil
az=nil
aA=nil
ap=0
aq=false
ar=false
as=false
end

local function stopNoliLogic()
resetDashRuntime()
if an then
pcall(function()
f:UnbindFromRenderStep(am)
end)
an=false
end
end




local function noliRender(aN)

local aO=r.Character
if not aO or aO.Name~="Noli"then
if as or aq then resetDashRuntime()end
return
end
local aP=aO:FindFirstChild"Humanoid"
local aQ=aO:FindFirstChild"HumanoidRootPart"
if not aP or not aQ or aP.Health<=0 then
if as or aq then resetDashRuntime()end
return
end

local aR=aO:GetAttribute"VoidRushState"
if aR~="Charging"and aR~="Dashing"then
if as or aq then resetDashRuntime()end
return
end

local aS=workspace.CurrentCamera
local aT=GetClosestPlayer(200)

local function horizontalCameraDir()
local aU=aS.CFrame.LookVector
local aV=Vector3.new(aU.X,0,aU.Z)
return aV.Magnitude>1e-3 and aV.Unit or nil
end
local function horizontalAngleTo(aU)
local aV=aQ.CFrame.LookVector
local aW=Vector3.new(aV.X,0,aV.Z)
if aW.Magnitude<1e-3 then return math.pi end
return math.acos(math.clamp(aW.Unit:Dot(aU),-1,1))
end
local function lockCameraTo(aU)
local aV=aS.CFrame.LookVector
local aW=math.clamp(aV.X*aU.X+aV.Z*aU.Z,-1,1)
if math.acos(aW)>aM then
aS.CFrame=CFrame.lookAt(aS.CFrame.Position,aS.CFrame.Position+aU)
end
end

if aR=="Charging"then


if not as then
as=true
aq=false
ar=false
az=nil
aA=nil
noliClearPath()
end

if C.NoliAutoTarget then



local aU=noliSteerDirection(aQ,aO,aT)
if aU then
aA=noliShortestTurn(aA,aU,aN or 1.6666666666666665E-2,aL)
lockCameraTo(aA)
aP:Move(aA)
end
end

elseif aR=="Dashing"then
if not aq then
aq=true
ao=true
aP.AutoRotate=false
if C.NoliRushControl then
aP.WalkSpeed=aB
end
ap=os.clock()
local aU=aQ.CFrame.LookVector
aU=Vector3.new(aU.X,0,aU.Z)
az=aU.Magnitude>1e-3 and aU.Unit or nil
end

local aU
if C.NoliAutoTarget then
aU=noliSteerDirection(aQ,aO,aT)
end
if not aU and C.NoliRushControl then
aU=horizontalCameraDir()
end

if not ar then


ar=true
if not aU and C.NoliAutoTarget and aT
and aT.Character and aT.Character:FindFirstChild"HumanoidRootPart"then
aU=noliDirectDir(aQ,aT.Character.HumanoidRootPart.Position)
end
if aU then az=aU end
elseif aU then
local aV=ap>0 and(os.clock()-ap)or 0
local aW
if C.NoliAutoTarget then
aW=math.max(noliTurnRate(aV),aG)
else

aW=aH*aC
end
az=noliShortestTurn(az,aU,aN or 1.6666666666666665E-2,aW)
end

local aV=az
if aV and aV.Magnitude>0 then
if horizontalAngleTo(aV)>aM then
aQ.CFrame=CFrame.new(aQ.Position,aQ.Position+aV)
end





local aW=at or C.NoliAutoTarget
if aW and C.NoliAutoTarget and not at then
o.NoliCollisionRayParams.FilterDescendantsInstances={aO}
local aX=math.max(3,aB*math.min(aN or 1.6666666666666665E-2,0.05)+1.5)
if workspace:Raycast(aQ.Position,aV*aX,o.NoliCollisionRayParams)then
aW=false
end
end
if aW then
local aX=Vector3.new(
aV.X*aB,
aQ.AssemblyLinearVelocity.Y,
aV.Z*aB
)
aQ.AssemblyLinearVelocity=aX
for aY,aZ in ipairs(aQ:GetChildren())do
if aZ:IsA"BodyVelocity"then
aZ.Velocity=aX
elseif aZ:IsA"LinearVelocity"then
aZ.VectorVelocity=aX
end
end
end

if C.NoliRushControl or C.NoliAutoTarget then
aP:Move(aV)
end

if C.NoliAutoTarget then
lockCameraTo(aV)
end
end
end
end

function NoliLogicManager_FUNC()
stopNoliLogic()

if not C.NoliRushControl and not C.NoliAutoTarget then
return
end

pcall(function()
f:UnbindFromRenderStep(am)
f:BindToRenderStep(am,Enum.RenderPriority.Camera.Value+2,noliRender)
end)
an=true
end



local aN=getNetworkLibrary()
local aO=false
local aP

local function installNoliAntiCrashHook()
if aO then return end
aN=aN or getNetworkLibrary()
if type(aN)~="table"
or type(aN.FireServerConnection)~="function"then return end
aO=true
aP=hookfunction(aN.FireServerConnection,
function(aQ,aR,aS,...)
if at
and aR==r.Name.."VoidRushCollision"
and aS=="REMOTE_EVENT"then
local aT=select(1,...)



if aT~=nil then
return nil
end
end
return aP(aQ,aR,aS,...)
end)
end

local function stopCurrentVoidRush()
local aQ=r.Character
if not aQ or aQ.Name~="Noli"then return end
local aR=aQ:GetAttribute"VoidRushState"
if aR=="Charging"then
aN:FireServerConnection(
r.Name.."VoidRushCancel","REMOTE_EVENT"
)
elseif aR=="Dashing"then
local aS
pcall(function()
local aT=require(d.Modules.Gameplay.Actors)
local aU=aT.CurrentActors and aT.CurrentActors[r]
aS=aU and aU.HeldAbilities and aU.HeldAbilities.VoidRush
end)
aN:FireServerConnection(
r.Name.."VoidRushCollision","REMOTE_EVENT",aS
)
end
end

local function enableAntiCrash()
installNoliAntiCrashHook()
at=true
end

local function disableAntiCrash()
local aQ=at
at=false
if aQ then pcall(stopCurrentVoidRush)end
end

local aQ=al:AddToggle{
Name='Noli Rush Control',
Callback=function(aQ)
C.NoliRushControl=aQ
NoliLogicManager_FUNC()
end
}

local aR=al:AddToggle{
Name='Noli Rush Anti Crash',
Callback=function(aR)
if aR then
enableAntiCrash()
else
disableAntiCrash()
end
end
}

local aS=al:AddToggle{
Name='Noli Rush Auto Target',
Callback=function(aS)
C.NoliAutoTarget=aS
NoliLogicManager_FUNC()
end
}

local aT=al:AddSlider{
Name="Dash Speed",
Min=50,
Max=200,
Default=aB,
Callback=function(aT)
aB=aT
end
}

local aU=al:AddSlider{
Name="Rush Control Strength (%)",
Min=0,
Max=100,
Default=100,
Callback=function(aU)
aC=math.clamp((tonumber(aU)or 100)/100,0,1)
end
}

local aV
local aW={}
local aX=10

local function cleanUpAutoDetonate()
if aV then
aV:Disconnect()
aV=nil
end
table.clear(aW)
end

local aY=al:AddToggle{
Name='Auto Detonate Nova',
Callback=function(aY)
if aY then
cleanUpAutoDetonate()

local aZ=require(game.ReplicatedStorage.Systems.Player.Game.ProjectileReplication)

local a_=0

aV=f.Heartbeat:Connect(function()

local a0=aZ.Projectiles
if not a0 then return end

for a1 in pairs(aW)do
if not a0[a1]then
aW[a1]=nil
end
end

for a1,a2 in pairs(a0)do
if(a2.Running~=false or a2.State=="Running")and not aW[a1]then

local a3=a2.Model and a2.Model.Parent and a2.Model:GetPivot().Position
or typeof(a2.PreviousCFrame)=="CFrame"and a2.PreviousCFrame.Position
or typeof(a2.CFrame)=="CFrame"and a2.CFrame.Position

if a3 then
local a4=false
if a2.Model then
local a5=string.lower(a2.Model.Name)
a4=string.find(a5,"nova")or string.find(a5,"star")or string.find(a5,"void")
else
for a5,a6 in pairs(a2)do
if type(a6)=="string"then
local a7=string.lower(a6)
if string.find(a7,"nova")or string.find(a7,"star")or string.find(a7,"void")then
a4=true
break
end
end
end
end

if a4 then
if not A then return end

for a5,a6 in ipairs(A:GetChildren())do
local a7=a6:FindFirstChild"HumanoidRootPart"or a6.PrimaryPart

if a7 then
if(a3-a7.Position).Magnitude<=aX then

if os.clock()-a_>0.1 then
aW[a1]=true
a_=os.clock()

FireAbility"Nova"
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
cleanUpAutoDetonate()
end
end
}

al:AddList{
Name="Noli",
Elems={aQ,aR,aS,aT,aU,aY}
}

end

do
local function SharedUpdateVelocity(am,an,ao,ap,aq)
if ao then
local ar=ao.Position
local as=am[an]

if not as then
am[an]={
LastPos=ar,
SmoothedVel=Vector3.zero
}
else
local at=(ar-as.LastPos)/ap
as.SmoothedVel=as.SmoothedVel:Lerp(at,aq)
as.LastPos=ar
end
else
am[an]=nil
end
end

local function GenericStopAiming(am)
if am.Connections.AimLoop then
am.Connections.AimLoop:Disconnect()
am.Connections.AimLoop=nil
end
am.State.CurrentTarget=nil
am.State.CurrentAbility=nil
end

local function GenericStartAiming(am,an,ao,ap,aq)
if not am.Settings.Enabled then return end

am.State.CurrentTarget=an
am.State.CurrentAbility=ao
am.State.AimEndTime=tick()+ap

if not am.Connections.AimLoop then
am.Connections.AimLoop=f.RenderStepped:Connect(aq)
end
end

local function GenericToggle(am,an,ao,ap)
am.Settings.Enabled=an
if an then
if not am.Connections.VelocityLoop then
am.Connections.VelocityLoop=f.Heartbeat:Connect(ao)
end
task.spawn(ap)
else
if am.Connections.VelocityLoop then
am.Connections.VelocityLoop:Disconnect()
am.Connections.VelocityLoop=nil
end
GenericStopAiming(am)
am.State.VelocityTable={}
end
end

local function SetupAbilityHooks(am,an,ao,ap,aq)
if not an or not an.Abilities then return end
local ar={}

for as,at in pairs(ao)do
if an.Abilities[as]and an.Abilities[as].Callback then
local au=an.Abilities[as].Callback
ar[as]=hookfunction(au,function(...)
task.spawn(function()
if am.Settings.Enabled then
local av=aq(as)
if av then
GenericStartAiming(am,av,as,at.BaseWindup+at.GetPostWindup(),ap)
end
end
end)
local av=ar[as]
if type(av)=="function"then
return av(...)
end
end)
end
end
end

local am={
Settings={
Enabled=false,WallCheck=false,FOVRadius=150,SmoothFactor=0.15,
MassLeadTime=0.5,MassPostWindup=1.0,EntLeadTime=0.3,EntPostWindup=0.3
},
State={HooksInstalled=false,CurrentTarget=nil,CurrentAbility=nil,AimEndTime=0,VelocityTable={}},
Connections={VelocityLoop=nil,AimLoop=nil}
}

local function UpdateOneByOneVelocities(an)
for ao,ap in pairs(c:GetPlayers())do
if ap~=r and ap.Character then
SharedUpdateVelocity(am.State.VelocityTable,ap,ap.Character:FindFirstChild"HumanoidRootPart",an,am.Settings.SmoothFactor)
end
end
end

local function GetSmartVelocity(an)
local ao=am.State.VelocityTable[an]
if ao then return ao.SmoothedVel end
local ap=an.Character and an.Character:FindFirstChild"HumanoidRootPart"
return ap and ap.AssemblyLinearVelocity or Vector3.zero
end

local function IsValid(an)
if not an or an==r then return false end
local ao=an.Character
if not ao then return false end
local ap=ao:FindFirstChild"HumanoidRootPart"
local aq=ao:FindFirstChild"Humanoid"
return ap and aq and aq.Health>0
end

local function IsVisible(an)
if not an then return false end
local ao=t.CFrame.Position
local ap=an.Position-ao
if ap.Magnitude<0.05 then return false end
local aq=ap.Unit*ap.Magnitude
local ar=RaycastParams.new()
ar.FilterType=Enum.RaycastFilterType.Exclude
ar.FilterDescendantsInstances={r.Character,t}

local as=b:Raycast(ao,aq,ar)
return not as or(as.Instance and as.Instance:IsDescendantOf(an.Parent))
end

local function GetClosestTarget()
local an
local ao=math.huge
local ap=Vector2.new(t.ViewportSize.X/2,t.ViewportSize.Y/2)

for aq,ar in pairs(c:GetPlayers())do
if IsValid(ar)then
local as=ar.Character.HumanoidRootPart
if am.Settings.WallCheck and not IsVisible(as)then continue end

local at,au=t:WorldToViewportPoint(as.Position)
if au then
local av=(Vector2.new(at.X,at.Y)-ap).Magnitude
if av<=am.Settings.FOVRadius and av<ao then
ao=av
an=ar
end
end
end
end
return an
end

local function PredictOneByOnePosition(an,ao)
if not an or not an.Character then return Vector3.zero end
local ap=an.Character:FindFirstChild"HumanoidRootPart"
if not ap then return Vector3.zero end

local aq=GetSmartVelocity(an)
if aq.Magnitude<2 then return ap.Position end

local ar=(ao=="MassInfection")and am.Settings.MassLeadTime or am.Settings.EntLeadTime
local as=(ar>1.0)and 0.65 or 1.0

return ap.Position+(aq*ar*as)
end

local an=function()

if not am.Settings.Enabled or not am.State.CurrentTarget or not IsValid(am.State.CurrentTarget)or tick()>am.State.AimEndTime then
GenericStopAiming(am)
return
end

local an=PredictOneByOnePosition(am.State.CurrentTarget,am.State.CurrentAbility)
if an==Vector3.zero then return end

local ao=GetMyRoot()
SmoothAim(ao,an,0.2,"HumanoidRoot Lock + Camera Lock")
end

local function InstallHooks()
if am.State.HooksInstalled then return end
local ao,ap=pcall(function()
local ao=u and u:FindFirstChild"Killers"and u.Killers:FindFirstChild"1x1x1x1"
return ao and require(ao.Behavior)
end)
if not ao or not ap then return end

SetupAbilityHooks(am,ap,{
MassInfection={BaseWindup=0.6,GetPostWindup=function()return am.Settings.MassPostWindup end},
Entanglement={BaseWindup=0.45,GetPostWindup=function()return am.Settings.EntPostWindup end}
},an,GetClosestTarget)

am.State.HooksInstalled=true
end

local function ToggleMain(ao)
GenericToggle(am,ao,UpdateOneByOneVelocities,InstallHooks)
end

local ao={
Settings={
Enabled=false,VelocitySmoothFactor=0.15,AimSmoothness=0.15,CorruptLeadTime=0.5,CorruptPostWindup=2.5,
SpinAim=false,SpinSpeed=20,DoubleStrike=false,DoubleStrikeSpeed=25,DoubleStrikeWidth=20
},
State={HooksInstalled=false,CurrentTarget=nil,CurrentAbility=nil,AimEndTime=0,VelocityTable={}},
Connections={VelocityLoop=nil,AimLoop=nil}
}

local function UpdateJohnDoeVelocities(ap)
for aq,ar in ipairs(A:GetChildren())do
SharedUpdateVelocity(ao.State.VelocityTable,ar,ar:FindFirstChild"HumanoidRootPart",ap,ao.Settings.VelocitySmoothFactor)
end
end

local function PredictJohnDoePosition(ap)
local aq=ap:FindFirstChild"HumanoidRootPart"
if not aq then return Vector3.zero end

local ar=ao.State.VelocityTable[ap]
local as=ar and ar.SmoothedVel or aq.AssemblyLinearVelocity
if as.Magnitude<2 then return aq.Position end

return aq.Position+(as*ao.Settings.CorruptLeadTime)
end

local function JohnDoeAimStep()
if not ao.Settings.Enabled or not ao.State.CurrentTarget or not ao.State.CurrentTarget:FindFirstChild"HumanoidRootPart"or tick()>ao.State.AimEndTime then
GenericStopAiming(ao)
return
end

local ap=PredictJohnDoePosition(ao.State.CurrentTarget)
if ap==Vector3.zero then return end

local aq=r.Character and r.Character:FindFirstChild"HumanoidRootPart"
if not aq then return end

local ar=ap

local as=Vector3.new(ap.X-aq.Position.X,0,ap.Z-aq.Position.Z)
if as.Magnitude<0.05 then return end

if ao.Settings.DoubleStrike then
local at=(ap-aq.Position).Unit
local au=CFrame.lookAt(Vector3.zero,at).RightVector
local av=math.sin(tick()*ao.Settings.DoubleStrikeSpeed)*ao.Settings.DoubleStrikeWidth
ar=ap+(au*av)
end

local at=ao.State.AimEndTime-tick()
local au=CFrame.lookAt(aq.Position,Vector3.new(ar.X,aq.Position.Y,ar.Z))

if ao.Settings.SpinAim then
if at>0.15 then
aq.CFrame=aq.CFrame*CFrame.Angles(0,math.rad(ao.Settings.SpinSpeed),0)
else
aq.CFrame=aq.CFrame:Lerp(au,ao.Settings.AimSmoothness*2)
end
else
t.CFrame=t.CFrame:Lerp(CFrame.new(t.CFrame.Position,ap),0.2)
aq.CFrame=aq.CFrame:Lerp(au,ao.Settings.AimSmoothness)
end
end

local function InstallJohnDoeHooks()
if ao.State.HooksInstalled then return end
local ap,aq=pcall(function()
return require(d.Assets.Killers.JohnDoe.Behavior)
end)
if not ap or not aq then return end

SetupAbilityHooks(ao,aq,{
CorruptEnergy={BaseWindup=0.7,GetPostWindup=function()return ao.Settings.CorruptPostWindup end}
},JohnDoeAimStep,function()
local ar=r.Character and r.Character:FindFirstChild"HumanoidRootPart"
return ar and GetUniversalTarget{
OriginPos=ar.Position,
SearchType="World_3D",
TargetFolder=A,
MaxDistance=math.huge,
IgnoreList=r.Character and{r.Character}or{}
}
end)

ao.State.HooksInstalled=true
end

local function ToggleJohnDoeMain(ap)
GenericToggle(ao,ap,UpdateJohnDoeVelocities,InstallJohnDoeHooks)
end

local ap=al:AddToggle{Name="Enable 1x4 Aimbot",Callback=ToggleMain}
local aq=al:AddToggle{Name="Wall Check",Callback=function(aq)am.Settings.WallCheck=aq end}

local ar=al:AddSlider{
Name="FOV Radius",Min=50,Max=800,Default=am.Settings.FOVRadius,
Callback=function(ar)am.Settings.FOVRadius=ar end
}

local as=al:AddSlider{
Name="MassInfection prediction",Min=0,Max=2.5,Default=am.Settings.MassLeadTime,
Callback=function(as)am.Settings.MassLeadTime=as end
}

local at=al:AddSlider{
Name="Entanglement prediction",Min=0,Max=2.5,Default=am.Settings.EntLeadTime,
Callback=function(at)am.Settings.EntLeadTime=at end
}

al:AddList{Name="1x1x1x1",Elems={ap,aq,ar,as,at}}

local au=al:AddToggle{Name="Enable John Doe Aimbot",Callback=ToggleJohnDoeMain}
local av=al:AddToggle{Name="Spin Aim Mode",Callback=function(av)ao.Settings.SpinAim=av end}
local aw=al:AddToggle{Name="Double Strike Mode",Callback=function(aw)ao.Settings.DoubleStrike=aw end}

local ax=al:AddSlider{
Name="Spin Speed",Min=10,Max=100,Default=20,
Callback=function(ax)ao.Settings.SpinSpeed=ax end
}

local ay=al:AddSlider{
Name="Prediction Time",Min=0,Max=2,Default=0.5,
Callback=function(ay)ao.Settings.CorruptLeadTime=ay end
}

al:AddList{Name="John Doe",Elems={au,av,aw,ax,ay}}

end

do
local am
local an
local ao=false
local ap=90
local aq=false

local function IsHookSupported()
return(hookmetamethod~=nil and getnamecallmethod~=nil)
end

local ar=false

local function ToggleHook(as)
if not IsHookSupported()then return end
ao=as
if not ar then
ar=true
o.namecall.add(function(at,au,av)
if ao and au=="FireServer"and at.ClassName=="RemoteEvent"then
if type(av[1])=="string"and string.find(av[1],"C00lkiddCollision")then
return false
end
end
return true
end)
end
end


local function ToggleControl(as)
if as then
if am then am:Disconnect()end

am=f.Stepped:Connect(function()

local at=r.Character
local au=at and at:FindFirstChild"HumanoidRootPart"
if au then
local av=au:FindFirstChildWhichIsA"LinearVelocity"
if av then
av.LineDirection=workspace.CurrentCamera.CFrame.LookVector
local aw=workspace.CurrentCamera.CFrame.LookVector
local ax=Vector3.new(aw.X,0,aw.Z)
if ax.Magnitude>0 then
au.CFrame=CFrame.lookAt(au.Position,au.Position+ax.Unit)
end
end
end
end)
else
if am then
am:Disconnect()
am=nil
end
end
end

local function ToggleCustomSpeed(as)
if as then
if an then an:Disconnect()end

an=f.Stepped:Connect(function()

local at=r.Character
if at and at.Name~="c00lkidd"then return end
local au=at and at:FindFirstChild"HumanoidRootPart"
if au then
local av=au:FindFirstChildWhichIsA"LinearVelocity"

if av and av:IsDescendantOf(at)and not aq then
aq=true

task.delay(1.34,function()
av:Destroy()
aq=false
end)
end

if aq and av then
av.LineVelocity=ap
end
end
end)
else
if an then
an:Disconnect()
an=nil
end
aq=false
end
end

local as=al:AddToggle{
Name="OverRide Anti collision (rage)",
Callback=ToggleHook
}

local at=al:AddToggle{
Name="OverRide Control (rage)",
Callback=ToggleControl
}

local au=al:AddToggle{
Name="Custom Walk Speed",
Callback=ToggleCustomSpeed
}

local av=al:AddSlider{
Name="Override Speed",
Min=30,
Max=150,
Default=90,
Callback=function(av)
ap=av
end
}

local aw={as,at,au,av}
for ax,ay in ipairs(o.buildOverrideHitControls(al))do
aw[#aw+1]=ay
end

al:AddList{
Name="C00lKidd",
Elems=aw
}

end

do
local am
local an

local function ToggleSlasherHook(ao)
if ao then
if not am then
local ap,aq=pcall(function()
return require(d.Assets.Killers.Slasher.Behavior)
end)
if ap and aq then
am=aq
end
end

if am
and am.Abilities
and am.Abilities.RagingPace
and am.Abilities.RagingPace.Callback then

if not an then
an=hookfunction(
am.Abilities.RagingPace.Callback,
function(ap,aq)
if C.CustomRagingPaceSpeed and ap.Config and ap.Config.Speed then
ap.Config.EnragedSpeed=ap.Config.Speed*C.RagingPaceSpeedValue
end

if type(an)=="function"then
return an(ap,aq)
end
end
)
end
end
end
end

local ao=al:AddToggle{
Name='Custom Raging Pace Speed',
Callback=function(ao)
C.CustomRagingPaceSpeed=ao
ToggleSlasherHook(true)
end
}

local ap=al:AddSlider{
Name='Raging Pace Speed Multiplier',
Min=1,Max=3,Default=C.RagingPaceSpeedValue,
Callback=function(ap)
C.RagingPaceSpeedValue=ap
end
}

al:AddList{
Name="Slasher",
Elems={
ao,
ap
}
}

local aq={State={HooksInstalled=false}}

function InstallSixerHooks()
if aq.State.HooksInstalled then return end

local ar,as=pcall(function()
return require(d.Assets.Killers.Sixer.Behavior)
end)

if not ar or not as then return end

local at={}

local function CreateHook(au,av)
if as.Abilities and as.Abilities[au]then
local aw=as.Abilities[au].Callback
if aw then
at[au]=hookfunction(aw,function(ax,...)
local ay={...}

task.spawn(function()
if not C.DemonicPursuitAim then return end

local az=workspace.CurrentCamera
local aA=r.Character
local aB=aA and aA:FindFirstChild"HumanoidRootPart"
local aC=tick()+av

while tick()<aC and C.DemonicPursuitAim do
local aD
local aE=math.huge

for aF,aG in ipairs(A:GetChildren())do
local aH=aG:FindFirstChild"HumanoidRootPart"
if aH and aG~=aA then
local aI=(aH.Position-aB.Position).Magnitude
if aI<aE then
aE=aI
aD=aH
end
end
end

if aB and az and aD then
local aF=aD.Position
local aG=(aF-az.CFrame.Position)

if aG.Magnitude>=0.1 then
SmoothAim(nil,aF,0.4,"Camera Lock")
end
end
task.wait()
end
end)

local az=at[au]
if type(az)=="function"then
return az(ax,unpack(ay))
end
end)
end
end
end

CreateHook("DemonicPursuit",1.5)
aq.State.HooksInstalled=true
end

local ar=al:AddToggle{
Name='Demonic Pursuit Auto Aim',
Callback=function(ar)
C.DemonicPursuitAim=ar
if ar then InstallSixerHooks()end
end
}





local as=getNetworkLibrary()
local at=false
local au

InstallSixerInfinitePursuitHook=function()
if at then return end
as=as or getNetworkLibrary()
if type(as)~="table"
or type(as.FireServerConnection)~="function"then return end
at=true
au=hookfunction(as.FireServerConnection,function(av,aw,ax,...)
local ay=r.Character
if C.SixerInfinitePursuit
and aw==r.Name.."666Crashed"
and ay and ay.Name=="Sixer"
and ay:GetAttribute"PursuitState"~=nil then
local az=select(1,...)
if az=="Landed"or az=="Slide"or az=="Crashed"then
return nil
end
end
if C.NosferatuInfiniteDive
and aw==r.Name.."NosAirDiveLand"
and ay and ay.Name=="Nosferatu"then
return nil
end
return au(av,aw,ax,...)
end)
end

local av=al:AddToggle{
Name="Infinite Pursuit Hitbox Trail",
Description="Keeps Demonic Pursuit active until it hits a survivor",
Default=C.SixerInfinitePursuit,
Callback=function(av)
C.SixerInfinitePursuit=av
InstallSixerInfinitePursuitHook()


if not av then
local aw=r.Character
if aw and aw.Name=="Sixer"
and aw:GetAttribute"PursuitState"~=nil then
pcall(function()
as:FireServerConnection(
r.Name.."666Crashed","REMOTE_EVENT","Slide"
)
end)
end
end
end
}

al:AddList{
Name="Sixer",
Elems={ar,av}
}

end

do



local am

local function setOverrideTPHit(an)
C.OverrideTPHit=an
if am then
am:Disconnect()
am=nil
end
if not an then return end

local ao=0
local ap=0
am=f.Heartbeat:Connect(function()
if not C.OverrideTPHit then return end
local aq=os.clock()
if aq<ao then return end
ao=aq+0.1

local ar=r.Character
local as=ar and ar:FindFirstChildOfClass"Humanoid"
local at=ar and ar:FindFirstChild"HumanoidRootPart"
if not at or not as or as.Health<=0 then return end
if PlayerTeam(ar)~="Killers"then return end
if aq-ap<0.35 then return end

local au=C.OverrideTP_MinSpeed or 45
if as.WalkSpeed<au then return end

local av=C.OverrideTP_Range or 30
local aw,ax=av
local ay=workspace:FindFirstChild"Players"and workspace.Players:FindFirstChild"Survivors"
for az,aA in ipairs(ay and ay:GetChildren()or{})do
local aB=aA:FindFirstChild"HumanoidRootPart"
local aC=aA:FindFirstChildOfClass"Humanoid"
if aB and aC and aC.Health>0 then
local aD=(at.Position-aB.Position).Magnitude
if aD<aw then
ax,aw=aB,aD
end
end
end
if not ax then return end

ap=aq
local az=ax.Position-ax.CFrame.LookVector*3
at.CFrame=CFrame.lookAt(Vector3.new(az.X,at.Position.Y,az.Z),ax.Position)
end)
end




local an,ao

local function setM1Visualizer(ap)
C.M1Visualizer=ap

if ao then
ao:Disconnect()
ao=nil
end
if an then
an:Destroy()
an=nil
end
if not ap then return end

local aq=Instance.new"Part"
aq.Name="CursedsakenM1Hitbox"
aq.Anchored=true
aq.CanCollide=false
aq.CanQuery=false
aq.CanTouch=false
aq.CastShadow=false
aq.Material=Enum.Material.ForceField
aq.Color=Color3.fromRGB(255,60,60)
aq.Transparency=C.M1VisualizerTransparency or 0.7
aq.Size=Vector3.new(4.5,6,7.5)
aq.Parent=workspace
an=aq

ao=f.RenderStepped:Connect(function()
if not C.M1Visualizer then return end
local ar=an
if not ar or not ar.Parent then return end

local as=r.Character
local at=as and as:FindFirstChildOfClass"Humanoid"
local au=as and as:FindFirstChild"HumanoidRootPart"
if not au or not at or at.Health<=0 or PlayerTeam(as)~="Killers"then
if ar.Transparency~=1 then ar.Transparency=1 end
return
end

local av=o.KillerHitboxSizes or{}
local aw=o.HitboxZOffsets or{}
local ax=av[as.Name]or Vector3.new(4.5,6,7.5)
local ay=aw[as.Name]or-2

ar.Size=ax
ar.CFrame=au.CFrame*CFrame.new(0,0,ay)
ar.Transparency=C.M1VisualizerTransparency or 0.7
if C.M1VisualizerMaterial then
ar.Material=C.M1VisualizerMaterial
end
end)
end

o.RefreshSlashEffects=setupSlashEffects
o.SetOverrideTPHit=setOverrideTPHit
o.SetM1Visualizer=setM1Visualizer

al:AddSection"Visuals"
o.buildM1VisualizerControls(al)

end

local am=ad:AddTab('Aimbot','Aim')

do

am:AddSection'Silent Aim'

q={
Enabled=false,
SelectedTarget={},
GeneralLeadTime=0.15
}

am:AddDropdown{
Name='Aim Target',
Options={
'Void Star',
'Corrupt Nature',
'Infernal Cry',
"Hunter's Feast",
'Crystal Pitch',
'Plasma Beam',
'Tentacles (Grab)'
},
Multi=true,
Callback=function(an)
q.SelectedTarget=an
end
}

am:AddToggle{
Name='Enable Silent Aim',
Callback=function(an)
q.Enabled=an

if an then
ak()
end
end
}

am:AddSlider{
Name='Silent Aim Lead (ms)',
Min=0,Max=500,Default=150,
Callback=function(an)
q.GeneralLeadTime=an/1000
end
}

am:AddSection'Manual Aim'

local an={
HeartbeatConn=nil,
CharAddedConn=nil,
CharRemovingConn=nil,
isAimBotActive=false,
mobileButtonCreated=false,
MobileAimButton=nil,
MobileAimClose=nil,
screenGui=nil,
aimPauseUntil=0
}

local function pauseAim(ao)
an.aimPauseUntil=tick()+ao
end

local function disconnectAll()
if an.HeartbeatConn then an.HeartbeatConn:Disconnect()an.HeartbeatConn=nil end
if an.CharAddedConn then an.CharAddedConn:Disconnect()an.CharAddedConn=nil end
if an.CharRemovingConn then an.CharRemovingConn:Disconnect()an.CharRemovingConn=nil end
an.isAimBotActive=false
C.CurrentTarget=nil
end


local ao={}
local function trackedAimVelocity(ap)
local aq=ap:FindFirstChild"HumanoidRootPart"
if not aq then return Vector3.zero end
local ar=os.clock()
local as=aq.AssemblyLinearVelocity
if as.Magnitude>120 then as=Vector3.zero end
local at=ao[ap]
if not at then
at={t=ar,v=as}
ao[ap]=at
else
local au=math.max(ar-at.t,1e-3)
local av=1-math.exp(-au*10)
at.v=at.v:Lerp(as,math.clamp(av,0,1))
at.t=ar
end
return at.v
end

local function resolveAimPart(ap)
local aq=C.AimBotPart
local ar
if aq=="Head"then
ar=ap:FindFirstChild"Head"
elseif aq=="Torso"then
ar=ap:FindFirstChild"UpperTorso"or ap:FindFirstChild"Torso"
end
if not ar then
ar=ap:FindFirstChild"HumanoidRootPart"or ap.PrimaryPart
end
return ar
end

local function isPartVisibleFromCamera(ap,aq,ar,as)
local at=o.rayParams{aq}
local au=ap.CFrame.Position
local av=workspace:Raycast(au,(as.Position+Vector3.new(0,1,0))-au,at)
if av and not av.Instance:IsDescendantOf(ar)then
return false
end
return true
end

local function AimBot_FUNC()
disconnectAll()

if not C.AimBot then
return
end
an.isAimBotActive=true

local ap=r

an.CharAddedConn=ap.CharacterAdded:Connect(function()
task.wait(1)
C.CurrentTarget=nil
table.clear(ao)
end)
an.CharRemovingConn=ap.CharacterRemoving:Connect(function()
C.CurrentTarget=nil
end)

an.HeartbeatConn=f.Heartbeat:Connect(function(aq)

if tick()<an.aimPauseUntil then return end

local ar=ap.Character
if not ar then return end
local as=ar:FindFirstChild"HumanoidRootPart"
local at=ar:FindFirstChild"Humanoid"
local au=workspace.CurrentCamera
if not as or not at or at.Health<=0 or not au then return end

local av=PlayerTeam()
local aw
if C.AimTargetType=="Auto"then
aw=(av=="Killers")and A or z
else
aw=workspace.Players:FindFirstChild(C.AimTargetType)
end
if not aw then return end

local ax=C.AimBotDistance

local function acquire()
local ay,az=GetUniversalTarget{
OriginPos=as.Position,
SearchType="World_3D",
TargetFolder=aw,
MaxDistance=ax,
WallCheck=C.WallCheck,
IgnoreList={ar,au},
}
return ay,az
end

local ay,az
if C.SingleTargetMode then
local aA=C.CurrentTarget
local aB=aA and aA.Parent
local aC=aB and aB:FindFirstChildOfClass"Humanoid"
local aD=aA and aC and aC.Health>0
and aA:IsDescendantOf(workspace)
and(aA.Position-as.Position).Magnitude<=ax
if aD and C.WallCheck then
aD=isPartVisibleFromCamera(au,ar,aB,aA)
end
if not aD then
C.CurrentTarget=nil
pauseAim(0.25)local
aE, aF=acquire()
C.CurrentTarget=aF
aA=aF
aB=aF and aF.Parent
end
az=aA
ay=aB
else
ay,az=acquire()
end

if not ay or not az then return end
local aA=ay:FindFirstChildOfClass"Humanoid"
if not aA or aA.Health<=0 then return end

local aB=resolveAimPart(ay)or az
local aC=trackedAimVelocity(ay)

local aD=C.AimBotPrediction or 0
if C.AimBotPingComp then
pcall(function()
aD=aD+ap:GetNetworkPing()*0.5
end)
end
local aE=aB.Position+aC*aD


local aF=math.clamp((C.AimBotSmoothness or 35)/100,0.02,1)*0.6
local aG=1-math.exp(-math.max(aq or 1.6666666666666665E-2,4.166666666666667E-3)/aF)
local aH=C.AimBotMethod

if aH:find"Camera"then
au.CFrame=au.CFrame:Lerp(
CFrame.lookAt(au.CFrame.Position,aE),aG)
end
if aH:find"HumanoidRoot"then
local aI=Vector3.new(
aE.X-as.Position.X,0,aE.Z-as.Position.Z)
if aI.Magnitude>0.01 then
as.CFrame=as.CFrame:Lerp(
CFrame.lookAt(as.Position,as.Position+aI.Unit),aG)
end
end
end)

end

local function createMobileAimButton()
if an.mobileButtonCreated then return end

local ap=createMobileButton{
name="MobileAim",
text=C.AimBot and"AIM ON"or"AIM OFF",
position=UDim2.new(0.8,0,0.7,0),
backgroundColor3=Color3.fromRGB(30,30,30),
borderColor3=Color3.fromRGB(0,120,215),
onClick=function(ap)
C.AimBot=not C.AimBot
AimBot_FUNC()
ap.Text=C.AimBot and"AIM ON"or"AIM OFF"
if AimBotToggle then AimBotToggle:SetState(C.AimBot)end
end,
onClose=function()
an.mobileButtonCreated=false
an.MobileAimButton=nil
an.MobileAimClose=nil
end
}

if ap then
an.screenGui=ap.gui
an.MobileAimButton=ap.button
an.MobileAimClose=ap.closeButton
an.mobileButtonCreated=true
end
end

local ap=am:AddToggle{
Name='Enable Aim Bot',
Description='Automatically aim at players',
Callback=function(ap)
C.AimBot=ap
AimBot_FUNC()

if k.TouchEnabled then
if C.AimBot and not an.mobileButtonCreated then
createMobileAimButton()
elseif an.mobileButtonCreated and an.MobileAimButton then
an.MobileAimButton.Text=C.AimBot and"AIM ON"or"AIM OFF"
end
end
end
}


am:AddDropdown{
Name='Aim Method',
Description='Choose aim method',
Options={"Camera Lock","HumanoidRoot Lock","HumanoidRoot Lock + Camera Lock"},
Default=C.AimBotMethod,
Callback=function(aq)
C.AimBotMethod=aq
end
}


am:AddDropdown{
Name='Target Type',
Description='Choose who to aim at',
Options={"Auto","Survivors","Killers"},
Default=C.AimTargetType,
Callback=function(aq)
C.AimTargetType=aq
C.CurrentTarget=nil
end
}


am:AddToggle{
Name='Wall Check',
Description='Aim only at visible players',
Default=C.WallCheck or false,
Callback=function(aq)
C.WallCheck=aq
C.CurrentTarget=nil
end
}


am:AddToggle{
Name='Single Target Mode',
Description='Lock onto the target and dont let go',
Default=C.SingleTargetMode,
Callback=function(aq)
C.SingleTargetMode=aq
if not aq then C.CurrentTarget=nil end
end
}


am:AddKeybind{
Name="Enable Aim Bot",
Callback=function()
C.AimBot=not C.AimBot
ap:SetState(C.AimBot)
end
}


am:AddSlider{
Name='Aim Distance (studs)',
Description='Maximum distance to aim',
Min=5,
Max=500,
Default=C.AimBotDistance,
Callback=function(aq)
C.AimBotDistance=aq
end
}


am:AddSlider{
Name='Prediction',
Description='Aim prediction for moving targets',
Min=0,
Max=2,
Default=C.AimBotPrediction,
Callback=function(aq)
C.AimBotPrediction=aq
end
}


am:AddSlider{
Name='Aim Smoothness',
Description='Higher = slower, more human-like',
Min=1,Max=100,
Default=C.AimBotSmoothness,
Callback=function(aq)
C.AimBotSmoothness=aq
end
}

am:AddDropdown{
Name='Aim Part',
Options={"Head","Torso","HumanoidRootPart"},
Default=C.AimBotPart,
Callback=function(aq)
C.AimBotPart=aq
end
}

am:AddToggle{
Name='Ping Prediction',
Description='Adds half of your ping as lead time',
Default=C.AimBotPingComp,
Callback=function(aq)
C.AimBotPingComp=aq
end
}

end


local an=ad:AddTab('Antis','Block')
do
local ao

pcall(function()
ao=v.Schematics.StatusEffects
end)

local ap={}
local aq={}

local function FindEffectModule(ar)
if ao:FindFirstChild(ar)then return ao[ar]end

local as={"KillerExclusive","SurvivorExclusive","EventExclusive"}
for at,au in pairs(as)do
local av=ao:FindFirstChild(au)
if av and av:FindFirstChild(ar)then
return av[ar]
end
end
return nil
end

local function PrepareEffect(ar)
local as=FindEffectModule(ar)
if not as or aq[as]then return end

local at,au=pcall(require,as)
if at and type(au)=="table"then
for av,aw in pairs(au)do
if type(aw)=="function"then
au[av]=function(...)
if ap[ar]then return end
return aw(...)
end
end
end
aq[as]=true
end
end

local function AntiFallSlowness_FUNC()
if C.AntiFallSlowness then
task.spawn(function()
while C.AntiFallSlowness do
local ar=r.Character
if ar then
if ar:GetAttribute"NoFallSlow"~=true then
ar:SetAttribute("NoFallSlow",true)
end
end
task.wait(1)
end
end)
else
local ar=r.Character
if ar then
ar:SetAttribute("NoFallSlow",false)
end
end
end

local ar=o.tryRequire(d:FindFirstChild("DirectionalSpeed",true))

local function DisableDirectionalMovement_FUNC()
if C.DisableDirectionalMovement then
task.spawn(function()
while C.DisableDirectionalMovement do
local as=r.Character
if as then
as:SetAttribute("DirectionalMovementDisabled",true)
end
task.wait(0.2)
end
end)
else
local as=r.Character
if as then
as:SetAttribute("DirectionalMovementDisabled",false)
end
end
end

local as={}

local function disconnectAntiInvisibleConnections()
for at,au in ipairs(as)do
au:Disconnect()
end
table.clear(as)
end

local function revealInvisibleCharacter(at)
if not at or at:GetAttribute"InvisibilityTransparency"==nil then return end
for au,av in ipairs(at:GetDescendants())do
if av:IsA"BasePart"then
if av.Name~="HumanoidRootPart"and av.Transparency<1 then
av.Transparency=0
av.CastShadow=true
end
elseif(av:IsA"Decal"or av:IsA"Texture")and av.Transparency<1 then
av.Transparency=0
end
end
end

local function watchAntiInvisiblePlayer(at)
if at==r then return end

local function watchCharacter(au)
as[#as+1]=au:GetAttributeChangedSignal"InvisibilityTransparency":Connect(function()
if C.AntiInvisiblePlayers then
revealInvisibleCharacter(au)
end
end)
if C.AntiInvisiblePlayers then
revealInvisibleCharacter(au)
end
end

if at.Character then watchCharacter(at.Character)end
as[#as+1]=at.CharacterAdded:Connect(watchCharacter)
end

local function setAntiInvisiblePlayers(at)
C.AntiInvisiblePlayers=at
disconnectAntiInvisibleConnections()
if not at then return end

for au,av in ipairs(c:GetPlayers())do
watchAntiInvisiblePlayer(av)
end
as[#as+1]=c.PlayerAdded:Connect(watchAntiInvisiblePlayer)
end

local at=an:AddToggle{
Name="Anti Invisible Players",
Default=C.AntiInvisiblePlayers,
Callback=setAntiInvisiblePlayers
}

local au={
{Id="Bleeding",Name="Bleeding (Low HP)"},
{Id="Nausea",Name="Nausea (Low HP)"},
{Id="Blindness",Name="Blindness (Guest 666,1x1x1x1)"},
{Id="Confusion",Name="Confusion"},
{Id="Hacked",Name="Hacked (1x1x1x1)"},
{Id="Glitched",Name="Glitched (1x1x1x1)"},
{Id="Corrupted",Name="Corrupted (John Doe)"},
{Id="Hallucination",Name="Hallucination (noli)"},
{Id="Oblivious",Name="Oblivious (Nosferatu)"},
{Id="Subspaced",Name="Subspaced (Taph)"},
{Id="Exhausted",Name="Exhausted"},
{Id="Fatigue",Name="Fatigue"},
{Id="Slateskin",Name="Slateskin (slow/FOV)"},
{Id="Burning",Name="Burning (Infernal Cry)"}
}



local av={}
local aw={}

for ax,ay in ipairs(au)do
av[#av+1]=ay.Name
aw[ay.Name]=ay.Id
ap[ay.Id]=false
end

local function applyDebuffSelection(ax,ay)
local az=aw[ax]
if not az then return end
ap[az]=ay
if ay then PrepareEffect(az)end
end

an:AddDropdown{
Name='Anti Debuffs',
Description='Bleeding, Blindness and others',
Options=av,
Multi=true,
Default={},
Callback=function(ax)
ax=type(ax)=="table"and ax or{}
for ay,az in ipairs(av)do
applyDebuffSelection(az,ax[az]==true)
end
for ay,az in ipairs(ax)do
if type(az)=="string"then applyDebuffSelection(az,true)end
end
end
}
local ax={}

table.insert(ax,an:AddToggle{
Name='Anti fall slowness',
Callback=function(ay)
C.AntiFallSlowness=ay
AntiFallSlowness_FUNC()
end
})

local ay={"Slowness","Stunned"}
for az,aA in pairs(ay)do
ap[aA]=false
table.insert(ax,an:AddToggle{
Name="Anti "..aA,
Callback=function(aB)
ap[aA]=aB
PrepareEffect(aA)
end
})
end

local az={"Confusion","Upsidedown","Babification"}
local aA
local function SetAntiTrickCandyEffects(aB)
C.AntiTrickCandyEffects=aB
for aC,aD in ipairs(az)do
ap[aD]=aB
PrepareEffect(aD)
end
if aA then
aA:Disconnect()
aA=nil
end
if aB then
local aC
pcall(function()
aC=require(r:WaitForChild"PlayerScripts":WaitForChild"PlayerModule"):GetControls()
end)
aA=f.RenderStepped:Connect(function()
if aC and aC.moveFunction~=r.Move then
aC.moveFunction=r.Move
end
local aD=s:FindFirstChild"C00lCandyJumpscare"
if aD then aD:Destroy()end
end)
end
end

table.insert(ax,1,an:AddToggle{
Name="Anti Trick Candy Effects",
Description="Blocks candy tricks",
Default=C.AntiTrickCandyEffects,
Callback=SetAntiTrickCandyEffects
})

table.insert(ax,an:AddToggle{
Name='Disable directional speed',
Callback=function(aB)
C.DisableDirectionalSpeed=aB
if ar then
if aB then
pcall(function()ar:Destroy()end)
else
pcall(function()ar:Start()end)
end
end
end
})

table.insert(ax,an:AddToggle{
Name='Disable directional movement',
Callback=function(aB)
C.DisableDirectionalMovement=aB
DisableDirectionalMovement_FUNC()
end
})

an:AddList{
Name='Movement',
Elems=ax
}





local aB,aC

local function setAntiKnockback(aD)
C.AntiKnockback=aD

if aB then aB:Disconnect();aB=nil end
if aC then aC:Disconnect();aC=nil end
if not aD then return end

local function isKnockbackMover(aE)
if aE.Name=="CursedsakenLunge"then return false end
return aE:IsA"BodyVelocity"or aE:IsA"BodyAngularVelocity"or aE:IsA"BodyPosition"
end







local function bind(aE)
if not aE then return end
local aF=aE:WaitForChild("HumanoidRootPart",5)
if not aF then return end
aB=aF.ChildAdded:Connect(function(aG)
if not C.AntiKnockback then return end
task.wait()
if aG.Parent and isKnockbackMover(aG)then aG:Destroy()end
end)
end

bind(r.Character)
aC=r.CharacterAdded:Connect(bind)
end

local aD
local aE
local aF
local aG
local aH
local aI
local aJ
local aK

function o.watchAndDestroy(aL,aM,aN,aO,aP)
if not aM or not aL then return nil end
local aQ=aN and aL:GetDescendants()or aL:GetChildren()
for aR,aS in ipairs(aQ)do
if aO(aS)then aS:Destroy()end
end
local aR=aN and aL.DescendantAdded or aL.ChildAdded
return aR:Connect(function(aS)
if aO(aS)then
task.wait()
if(not aP or aP())and aS and aS.Parent then
aS:Destroy()
end
end
end)
end

local aL=function()
if aD then aD:Disconnect();aD=nil end
aD=o.watchAndDestroy(B,C.DeleteTrail,false,function(aL)
return string.sub(aL.Name,-12)=="JohnDoeTrail"
end)
end

local aM=function()
if aE then aE:Disconnect();aE=nil end
local aM=not C.WalkablePuddle
local function isPuddle(aN)
return aN:IsA"BasePart"and(aN.Name=="Shadow"or string.sub(aN.Name,-6)=="Puddle")
end
for aN,aO in ipairs(B:GetDescendants())do
if isPuddle(aO)then aO.CanTouch=aM end
end
if C.WalkablePuddle then
aE=B.DescendantAdded:Connect(function(aN)
if isPuddle(aN)then
task.wait()
if C.WalkablePuddle and aN.Parent then aN.CanTouch=false end
end
end)
end
end

local aN=function()
if aF then aF:Disconnect();aF=nil end
aF=o.watchAndDestroy(B,C.DeleteSpikes,false,function(aN)
return aN.Name=="Spike"or aN.Name=="SpikeCollision"
end,function()return C.DeleteSpikes end)
end

local aO=function()
if aG then aG:Disconnect();aG=nil end
aG=o.watchAndDestroy(B,C.AntiFakeGenerators,true,function(aO)
return aO.Name=="FakeGenerator"or aO.Name=="Fake Generator"
end,function()return C.AntiFakeGenerators end)
end

local aP=function()
if aH then aH:Disconnect();aH=nil end
aH=o.watchAndDestroy(B,C.AntiFakeNoli,true,function(aP)
return aP.Name=="Fake Noli"or aP.Name=="FakeNoli"
end,function()return C.AntiFakeNoli end)
end

local aQ=function()
if aI then aI:Disconnect();aI=nil end
aI=o.watchAndDestroy(B,C.AntiClone007n7,false,function(aQ)
return aQ.Name=="007n7"
end,function()return C.AntiClone007n7 end)
end

local aR=function()

if aJ then aJ:Disconnect();aJ=nil end
if aK then aK:Disconnect();aK=nil end

if C.AntiPull then
local aR=function(aR)
if not aR then return end
local aS=aR:WaitForChild("HumanoidRootPart",5)

if aS then
local function CheckAndDestroy(aT)
if PlayerTeam(aR)=="Killers"or not aT:IsA"BodyPosition"then return end
local aU=aT.MaxForce==Vector3.new(10000,7000,10000)
local aV=aT.D==1250
if aU or aV then aT:Destroy()end
end

for aT,aU in ipairs(aS:GetChildren())do
CheckAndDestroy(aU)
end

aJ=aS.ChildAdded:Connect(function(aT)
task.wait()
if C.AntiPull and aT and aT.Parent then
CheckAndDestroy(aT)
end
end)
end
end

aR(r.Character)
aK=r.CharacterAdded:Connect(aR)
end
end


local aS
local aT

local function setKillerDoorsEnabled(aU)

if aS then
aS:Disconnect()
aS=nil
end

if aT then
aT:Disconnect()
aT=nil
end

local function SetupMap(aV)
if not aV then
return
end

local aW=aV:FindFirstChild"MapBoundaries"
if not aW then
return
end

local function SetupFolder(aX)
if not aX then
return
end

for aY,aZ in ipairs(aX:GetDescendants())do
if aZ:IsA"BasePart"then
aZ.CanCollide=not aU
end
end
end

local aX=aW:FindFirstChild"KillerDoors"
local aY=aW:FindFirstChild"KillerOnly"

if not aU then
SetupFolder(aX)
SetupFolder(aY)
return
end

SetupFolder(aX)
SetupFolder(aY)

aS=aW.DescendantAdded:Connect(function(aZ)

if aZ:IsA"BasePart"
and(aZ:IsDescendantOf(aX or aZ)
or aZ:IsDescendantOf(aY or aZ))
then
aZ.CanCollide=false
end
end)
end

local aV=B:FindFirstChild"Map"

if aV then
SetupMap(aV)
end

aT=B.ChildAdded:Connect(function(aW)
if aW.Name=="Map"then
SetupMap(aW)
end
end)
end



local aU

local function setNoAbilitySlowdown(aV)
C.NoAbilitySlowdown=aV
if aU then
aU:Disconnect()
aU=nil
end
if not aV then return end

local function scrub(aW)
if not aW or not C.NoAbilitySlowdown then return end
for aX,aY in ipairs{aW:FindFirstChild"SpeedMultipliers",
aW:FindFirstChild"SpeedCapMultipliers"}do
for aZ,a_ in ipairs(aY and aY:GetChildren()or{})do
if a_:IsA"NumberValue"and a_.Name~=SPEED_MULTIPLIER_NAME
and a_.Value<1 then
a_.Value=1
end
end
end
end

local aW=0
aU=f.Heartbeat:Connect(function(aX)
aW+=aX
if aW<0.2 then return end
aW=0
scrub(r.Character)
end)
scrub(r.Character)
end

local aV={
at,
an:AddToggle{
Name="No Slowdown From Abilities",
Description="Neutralizes ability SpeedMultipliers below 1x",
Callback=setNoAbilitySlowdown
},
an:AddToggle{
Name="Anti Knockback",
Description="Removes knockback",
Callback=setAntiKnockback
},
an:AddToggle{
Name="Disable killer Door Collision",
Callback=setKillerDoorsEnabled
},
an:AddToggle{
Name='Delete Trail',
Callback=function(aV)
C.DeleteTrail=aV
aL()
end
},
an:AddToggle{
Name='Delete Spikes',
Callback=function(aV)
C.DeleteSpikes=aV
aN()
end
},
an:AddToggle{
Name='Walkable John Doe & Nos puddle',
Callback=function(aV)
C.WalkablePuddle=aV
aM()
end
},
an:AddToggle{
Name='Anti Fake Generators',
Callback=function(aV)
C.AntiFakeGenerators=aV
aO()
end
},
an:AddToggle{
Name='Anti Fake Noli',
Callback=function(aV)
C.AntiFakeNoli=aV
aP()
end
},
an:AddToggle{
Name='Anti Clone 007n7',
Callback=function(aV)
C.AntiClone007n7=aV
aQ()
end
},
an:AddToggle{
Name='Anti Pull',
Description='Bloodhook, Void Star & Azure tentacles',
Callback=function(aV)
C.AntiPull=aV
aR()
end
}
}

an:AddList{
Name='Utilities',
Elems=aV
}
end
local ao=ad:AddTab('Misc','Misc')

do
local ap

;(function()
local aq,ar=pcall(function()
return require(d.Systems.Player.Frontend.GameBinders.YoricksGhostClientBinder)
end)
if not aq or type(ar)~="table"then return end

local function normalize(as)
return tostring(as or""):lower():gsub("[^%w%s]",""):gsub("%s+"," "):match"^%s*(.-)%s*$"
end




local as={
["who amongst these poor souls have lost their mind to the bloodshed"]={c00lkidd=
true,stalker=
true,
["guest 666"]=true,
},
["who amongst these poor souls entered willingly without the star"]={noli=
true,c00lkidd=
true,
},
["who amongst these poor souls hold a contempt towards another"]={
["1x1x1x1"]=true,
["guest 666"]=true,azure=
true,
},
["who amongst these poor souls follow the morning star"]={nosferatu=
true,azure=
true,itrapped=
true,
},
["who amongst these poor souls found solace in this realm"]={c00lkidd=
true,noli=
true,nosferatu=
true,
},
["who amongst these poor souls have exploited in the world extensively"]={noli=
true,c00lkidd=
true,itrapped=
true,
},
["who amongst these poor souls had an ill fated end"]={azure=
true,slasher=
true,
["john doe"]=true,
},
["who amongst these poor souls have interacted with the admins"]={
["john doe"]=true,itrapped=
true,
["1x1x1x1"]=true,
},
["who amongst these poor souls has a blade from the heights"]={c00lkidd=
true,
["1x1x1x1"]=true,itrapped=
true,
},
["who amongst these poor souls play alone in their stories"]={noli=
true,nosferatu=
true,stalker=
true,
},
}

local at,au=0
local av
av=hookfunction(ar.__talk,function(aw,ax,...)
if type(ax)=="string"and ax:find("Who amongst these poor souls",1,true)then
au,at=ax,os.clock()
end
return av(aw,ax,...)
end)

local aw
aw=hookfunction(ar.__displayResponseUI,function(ax,ay,az,...)
local aA=aw(ax,ay,az,...)
if C.AutoGhostRiddles and type(az)=="table"then
local aB=os.clock()
local aC=table.clone(az)
task.spawn(function()

while os.clock()-aB<1.25 and at<aB-0.1 do
task.wait(0.02)
end
local aD=at>=aB-0.1 and au or nil
local aE=aD and as[normalize(aD)]or nil
local aF,aG=0
if aE then
for aH,aI in ipairs(aC)do
if aE[normalize(aI)]then
aF=aF+1
aG=aH
end
end
end


if aF~=1 then aG=nil end

if aG and C.AutoGhostRiddles
and ax.__activeChannel
and ax.__activeChannel.Generation==ay then
ax:__giveAnswer(aG)
end
end)
end
return aA
end)

ao:AddSection"Map Objectives"
C.AutoGhostRiddles=false
ao:AddToggle{
Name="Auto Ghost Riddles",
Default=false,
Callback=function(ax)
C.AutoGhostRiddles=ax
end
}
end)()


local aq={}
local ar
local as={}
local at={}
o.SpectateTimerGeneration=0

local function DestroySpectatePanel()
for au,av in ipairs(as)do
av:Disconnect()
end
table.clear(as)
if ar then
ar:Destroy()
ar=nil
end
end

local function UpdateSpectatePanel()
local au={}
for av in pairs(at)do
if av.Parent==c then
au[#au+1]=av
else
at[av]=nil
end
end
table.sort(au,function(av,aw)return av.DisplayName:lower()<aw.DisplayName:lower()end)
if not C.SpectateDetector then
DestroySpectatePanel()
return
end


if#au==0 then
if ar and ar:FindFirstChild"Panel"then
ar.Panel.Visible=false
end
return
end

if not ar then
local av=Instance.new"ScreenGui"
av.Name="CursedsakenSpectators"
av.ResetOnSpawn=false
av.IgnoreGuiInset=false
av.DisplayOrder=90
av.Parent=gethui and gethui()or game:GetService"CoreGui"

local aw=Instance.new"Frame"
aw.Name="Panel"
aw.AnchorPoint=Vector2.new(1,0)
aw.Position=UDim2.new(1,-10,0,38)
aw.Size=UDim2.fromOffset(190,42)
aw.AutomaticSize=Enum.AutomaticSize.Y
aw.BackgroundColor3=Color3.fromRGB(17,20,25)
aw.BackgroundTransparency=0.08
aw.BorderSizePixel=0
aw.Active=true
aw.Parent=av

local ax=game:GetService"UserInputService"
local ay,az,aA,aB=false
table.insert(as,aw.InputBegan:Connect(function(aC)
if aC.UserInputType~=Enum.UserInputType.MouseButton1
and aC.UserInputType~=Enum.UserInputType.Touch then return end
ay=true
aA=aC.Position
aB=aw.Position
local aD
aD=aC.Changed:Connect(function()
if aC.UserInputState==Enum.UserInputState.End then
ay=false
if aD then aD:Disconnect()end
end
end)
end))
table.insert(as,aw.InputChanged:Connect(function(aC)
if aC.UserInputType==Enum.UserInputType.MouseMovement
or aC.UserInputType==Enum.UserInputType.Touch then
az=aC
end
end))
table.insert(as,ax.InputChanged:Connect(function(aC)
if not ay or aC~=az or not aA or not aB then return end
local aD=aC.Position-aA
aw.Position=UDim2.new(
aB.X.Scale,aB.X.Offset+aD.X,
aB.Y.Scale,aB.Y.Offset+aD.Y
)
end))

Instance.new("UICorner",aw).CornerRadius=UDim.new(0,8)
local aC=Instance.new("UIStroke",aw)
aC.Color=Color3.fromRGB(205,76,84)
aC.Transparency=0.2
aC.Thickness=1
local aD=Instance.new("UIPadding",aw)
aD.PaddingTop,aD.PaddingBottom=UDim.new(0,7),UDim.new(0,7)
aD.PaddingLeft,aD.PaddingRight=UDim.new(0,8),UDim.new(0,8)
local aE=Instance.new("UIListLayout",aw)
aE.Padding=UDim.new(0,4)
aE.SortOrder=Enum.SortOrder.LayoutOrder

local aF=Instance.new"TextLabel"
aF.Name="Title"
aF.LayoutOrder=0
aF.Size=UDim2.new(1,0,0,18)
aF.BackgroundTransparency=1
aF.Font=Enum.Font.GothamBold
aF.TextSize=13
aF.TextColor3=Color3.fromRGB(255,112,119)
aF.TextXAlignment=Enum.TextXAlignment.Left
aF.Parent=aw
ar=av
end

local av=ar.Panel
av.Visible=true
av.Title.Text="WATCHING YOU  •  "..#au
for aw,ax in ipairs(av:GetChildren())do
if ax:GetAttribute"SpectatorRow"then ax:Destroy()end
end
for aw,ax in ipairs(au)do
local ay=Instance.new"TextLabel"
ay.Name="Spectator_"..ax.UserId
ay:SetAttribute("SpectatorRow",true)
ay.LayoutOrder=aw
ay.Size=UDim2.new(1,0,0,17)
ay.BackgroundColor3=Color3.fromRGB(28,33,40)
ay.BackgroundTransparency=0.2
ay.BorderSizePixel=0
ay.Font=Enum.Font.Gotham
ay.TextSize=11
ay.TextColor3=Color3.fromRGB(232,236,241)
ay.TextXAlignment=Enum.TextXAlignment.Left
local az=math.max(0,math.floor(os.clock()-(at[ax]or os.clock())))
ay.Text="   👁  "..ax.DisplayName
..(ax.DisplayName~=ax.Name and("  @"..ax.Name)or"")
.."  •  "..az.."s"
ay.Parent=av
Instance.new("UICorner",ay).CornerRadius=UDim.new(0,5)
end
end

local function ClearSpectateDetectorConnections()
for au,av in ipairs(aq)do
av:Disconnect()
end
table.clear(aq)
end

local function SetSpectateDetector(au)
C.SpectateDetector=au
o.SpectateTimerGeneration+=1
ClearSpectateDetectorConnections()
table.clear(at)
DestroySpectatePanel()
if not au then return end

local function refreshPlayer(av)
if av==r then return end
local aw=av:GetAttribute"SpectateTargetUserId"==r.UserId
if aw and not at[av]then
at[av]=os.clock()
UpdateSpectatePanel()
elseif not aw and at[av]then
at[av]=nil
UpdateSpectatePanel()
end
end

local function trackPlayer(av)
if av==r then return end
refreshPlayer(av)
table.insert(aq,
av:GetAttributeChangedSignal"SpectateTargetUserId":Connect(function()
refreshPlayer(av)
end))
end

for av,aw in ipairs(c:GetPlayers())do trackPlayer(aw)end
table.insert(aq,c.PlayerAdded:Connect(trackPlayer))
table.insert(aq,c.PlayerRemoving:Connect(function(av)
if at[av]then
at[av]=nil
UpdateSpectatePanel()
end
end))
o.SpectateTimerGeneration+=1
local av=o.SpectateTimerGeneration
task.spawn(function()
while C.SpectateDetector and av==o.SpectateTimerGeneration do
if next(at)then UpdateSpectatePanel()end
task.wait(1)
end
end)
UpdateSpectatePanel()
end

local au=false
local av

local function InstallAntiDetectSpectateHook()
if au then return true end
if type(hookfunction)~="function"then return false end
local aw=getNetworkLibrary()
if type(aw)~="table"or type(aw.FireServerConnection)~="function"then return false end

av=hookfunction(aw.FireServerConnection,
function(ax,ay,az,...)
if C.AntiDetectSpectate
and ay=="SetSpectateTarget"
and select(1,...)~=nil then
return nil
end
return av(ax,ay,az,...)
end)
au=true
return true
end

local function SetAntiDetectSpectate(aw)
C.AntiDetectSpectate=aw
if not aw or not InstallAntiDetectSpectateHook()then return end
local ax=getNetworkLibrary()
pcall(function()
ax:FireServerConnection("SetSpectateTarget","REMOTE_EVENT")
end)
end

ao:AddSection"Awareness"
ao:AddToggle{
Name="Spectate Detector",
Description="Shows spectators",
Default=C.SpectateDetector,
Callback=SetSpectateDetector
}
ao:AddToggle{
Name="Anti Detect Spectate",
Description="Hides who you spectate",
Default=C.AntiDetectSpectate,
Callback=SetAntiDetectSpectate
}

ao:AddSection"Gameplay"

local aw

local ax
local function getPlayerListModule()
if ax then return ax end
local ay,az=pcall(function()
return require(d.Modules.Utilities.PlayerList)
end)
if ay and type(az)=="table"then ax=az end
return ax
end


local function setAlwaysShowPlayerList(ay)
C.AlwaysShowPlayerList=ay

if aw then
aw:Disconnect()
aw=nil
end

local az=getPlayerListModule()
if not az then return end

if not ay then
pcall(function()
if az.ListEnabled then
az:TogglePlayerList(false,true)
end
end)
return
end

aw=f.Heartbeat:Connect(function()
if not C.AlwaysShowPlayerList then return end
local aA=os.clock()
if aA<(o.PlayerListNextCheck or 0)then return end
o.PlayerListNextCheck=aA+0.5
pcall(function()
if not az.ListEnabled then
az:TogglePlayerList(true,true)
end
end)
end)
end

ao:AddToggle{
Name="Always Show Player List",
Description="Keeps the player list visible",
Callback=setAlwaysShowPlayerList
}

local ay=false
ao:AddButton{
Name="Change Mobile UI",
Callback=function()
if ay then
E:Notification{Name="Mobile UI",Description="Editor already loaded - use the small UI button on the left",Duration=4}
return
end
ay=true
loadRemote(
"https://raw.githubusercontent.com/zxcursedsocute/Fish-It/refs/heads/main/nighier",
nil,
function()
ay=false
E:Notification{Name="Mobile UI",Description="Failed to load editor",Duration=4}
end
)
end
}

local function closeEndScreen(az)
local aA=az:FindFirstChild("Return",true)
if aA then
firesignal(aA.MouseButton1Click)
end
end

local function closeEndScreen_FUNC()
for az,aA in pairs(s:GetChildren())do
if aA.Name=="EndScreen"then
task.wait(0.1)
closeEndScreen(aA)
end
end

ap=s.ChildAdded:Connect(function(az)
if az.Name=="EndScreen"then
task.wait(0.2)
closeEndScreen(az)
end
end)
end

ao:AddToggle{
Name="Auto Close End Game Screen",
Callback=function(az)
C.AutoCloseEndGameScreen=az
if az then
closeEndScreen_FUNC()
else
if ap then
ap:Disconnect()
ap=nil
end
end
end
}

local az=0
ao:AddToggle{
Name="Anti AFK Kill",
Description="Prevents the in-round 60 second AFK death",
Callback=function(aA)
C.DisableAFKInsanity=aA
az+=1
local aB=az
if not aA then return end

task.spawn(function()
local aC,aD=(os.clock())
while C.DisableAFKInsanity and aB==az do
local aE=r.Character
local aF=aE and aE:FindFirstChildOfClass"Humanoid"
local aG=aE and aE:FindFirstChild"HumanoidRootPart"
if aG and aF and aF.Health>0
and aE.Parent and aE.Parent.Name~="Spectating"then
if not aD or(aG.Position-aD).Magnitude>0.05 then
aD,aC=aG.Position,os.clock()
elseif os.clock()-aC>=55 then
aF:MoveTo(aG.Position+Vector3.new(0,0,0.1))
aC=os.clock()
end
else
aD,aC=nil,os.clock()
end
task.wait(1)
end
end)
end
}

ao:AddSection"Lighting"

local aA=Color3.fromRGB(128,128,128)
local aB=Color3.fromRGB(220,220,220)

local aC
local aD

local function enforceLighting()
if l.FogEnd~=9999 then l.FogEnd=9999 end
if l.GlobalShadows~=false then l.GlobalShadows=false end
if l.OutdoorAmbient~=aA then l.OutdoorAmbient=aA end
if l.Ambient~=aB then l.Ambient=aB end

local aE=l:FindFirstChildOfClass"Atmosphere"
if aE then aE:Destroy()end
end

ao:AddToggle{
Name='Full Bright + No Fog',
Callback=function(aE)
if aE then
enforceLighting()

aC=l.Changed:Connect(enforceLighting)
aD=l.ChildAdded:Connect(enforceLighting)
else
if aC then
aC:Disconnect()
aC=nil
end
if aD then
aD:Disconnect()
aD=nil
end
end
end
}

ao:AddSection"Chat"

local aE

local aF
local aG

local function enforceChat()
if not aE then
aE=j:FindFirstChildOfClass"ChatWindowConfiguration"
end

if aE and aE.Enabled~=true then
aE.Enabled=true
end
end

ao:AddToggle{
Name="Turn on chat",
Callback=function(aH)
if aH then
enforceChat()

if aE then
aF=aE:GetPropertyChangedSignal"Enabled":Connect(enforceChat)
end

aG=j.ChildAdded:Connect(function(aI)
if aI:IsA"ChatWindowConfiguration"then
aE=aI
enforceChat()

if aF then aF:Disconnect()end
aF=aE:GetPropertyChangedSignal"Enabled":Connect(enforceChat)
end
end)
else
if aF then
aF:Disconnect()
aF=nil
end
if aG then
aG:Disconnect()
aG=nil
end
end
end
}

local aH=false

local function ToggleSidebarVisibility_FUNC()
aH=C.SidebarVisibility

local aI=d:FindFirstChild"Systems"
and d.Systems:FindFirstChild"Player"
and d.Systems.Player:FindFirstChild"UI"
and d.Systems.Player.UI:FindFirstChild"SidebarHandler"

local aJ
if aI then
local aK,aL=pcall(require,aI)
if aK and type(aL)=="table"then
aJ=aL
end
end

if not aH then
if aJ then
pcall(function()
aJ:ToggleSidebarButtons(false)
end)
end
local aK=s:FindFirstChild"MainUI"
local aL=aK and aK:FindFirstChild"Sidebar"
if aL then
aL.Visible=false
end
return
end

task.spawn(function()
while aH and C.SidebarVisibility do
if aJ then
pcall(function()
aJ:ToggleSidebarButtons(true)
end)
end

local aK=s:FindFirstChild"MainUI"
local aL=aK and aK:FindFirstChild"Sidebar"
if aL and aL.Visible~=true then
aL.Visible=true
end

task.wait(0.2)
end
end)
end

ao:AddToggle{
Name='Enable Sidebar Visibility',
Callback=function(aI)
C.SidebarVisibility=aI
ToggleSidebarVisibility_FUNC()
end
}

ao:AddSection"Camera"

ao:AddToggle{
Name="Infinite Zoom + Noclip",
Callback=function(aI)
if aI then
r.CameraMaxZoomDistance=10000
else
r.CameraMaxZoomDistance=12
end

local aJ=(debug and debug.setconstant)or setconstant
local aK=(debug and debug.getconstants)or getconstants

local aL=r.PlayerScripts.PlayerModule.CameraModule.ZoomController.Popper

for aM,aN in pairs(getgc())do
if type(aN)=='function'and getfenv(aN).script==aL then
for aO,aP in pairs(aK(aN))do
local aQ=tonumber(aP)

if aI and aQ==0.25 then
aJ(aN,aO,0)
elseif not aI and aQ==0 then
aJ(aN,aO,0.25)
end
end
end
end
end
}

ao:AddSection"Performance"

ao:AddButton{
Name="Anti Lags",
Callback=function()
loadstring(game:HttpGet"https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/test")()
end
}

ao:AddSection"Spoof Device"

local aI=r:GetAttribute"Device"
or(k.TouchEnabled and not k.KeyboardEnabled and"Mobile")
or(k.GamepadEnabled and not k.KeyboardEnabled and"Console")
or"PC"
local aJ=aI
local aK=false
local aL

local function sendServerDevice(aM)
aL=aL or getNetworkLibrary()
if type(aL)=="table"
and type(aL.FireServerConnection)=="function"then
aL:FireServerConnection("SetDevice","REMOTE_EVENT",aM)
end
end

ao:AddDropdown{
Name="Server Device",
Description="Device shown to the server",
Options={"PC","Mobile","Console","Unknown"},
Default={aJ},
Callback=function(aM)
aJ=type(aM)=="table"and(aM[1]or next(aM))or aM
if aK then sendServerDevice(aJ)end
end
}



ao:AddToggle{
Name="Device Spoofer",
Description="Changes the device visible to the server",
Callback=function(aM)
aK=aM
sendServerDevice(aM and aJ or aI)
end
}

ao:AddSection"Players & Spectate"


local aM=setmetatable({},{__mode="k"})

local function showGhostPart(aN)
local aO=aM[aN]
if not aO then
aO={Conns={},Transparency=aN.Transparency}
for aP,aQ in ipairs{aN:GetPropertyChangedSignal"Transparency",aN.Changed}do
for aR,aS in ipairs(getconnections(aQ))do
aS:Disable()
aO.Conns[#aO.Conns+1]=aS
end
end
aM[aN]=aO
end
aN.Transparency=0.2
end

local function hideGhostPart(aN)
local aO=aM[aN]
if not aO then return end
for aP,aQ in ipairs(aO.Conns)do
aQ:Enable()
end
if aN.Parent then aN.Transparency=aO.Transparency end
aM[aN]=nil
end

local function refreshGhostVisibility()
if not C.SeeGhost then return end
local aN=b.Players.Spectating
local aO={}
for aP,aQ in ipairs(aN:GetChildren())do


local aR=aQ:FindFirstChild"Head"
local aS=aR and#getconnections(aR:GetPropertyChangedSignal"Transparency")>0
for aT,aU in ipairs(aQ:GetDescendants())do
if aU:IsA"BasePart"and aU.Name~="HumanoidRootPart"and aU.Name~="NoclipDetector"
and(aM[aU]or(aS and aU.Transparency>0.9))then
aO[aU]=true
showGhostPart(aU)
end
end
end
for aP in pairs(aM)do
if not aO[aP]then hideGhostPart(aP)end
end
end

ao:AddToggle{
Name="See Ghost",
Description="Shows killed players walking as ghosts",
Callback=function(aN)
C.SeeGhost=aN
if aN then
refreshGhostVisibility()
else
for aO in pairs(aM)do hideGhostPart(aO)end
end
end
}

o.GhostScan=f.Heartbeat:Connect(function()
if not C.SeeGhost then return end
local aN=os.clock()
if aN<(o.GhostScanNext or 0)then return end
o.GhostScanNext=aN+1
refreshGhostVisibility()
end)


local aN={
{Label="Killer Wins",Id="Stat:KillerWins"},
{Label="Survivor Wins",Id="Stat:SurvivorWins"},
{Label="Kills",Id="Stat:Kills"},
{Label="Objectives",Id="Stat:ObjectivesCompleted"},
{Label="Time Played",Id="Stat:TimePlayed"},
}
local aO={}
local aP=false

local function installShowcaseHook()
if aP then return end
local aQ=d:FindFirstChild"Modules"
local aR=aQ and aQ:FindFirstChild"Utilities"
local aS=aR and aR:FindFirstChild"PlayerList"
local aT=aS and aS:FindFirstChild"Profile"
local aU=aT and o.tryRequire(aT:FindFirstChild"Showcase")
if not aU then return end
local aV=aU.GetSaved
aU.GetSaved=function(aW)
local aX=aV(aW)or{}
local aY=aU.Slots
local aZ={}
for a_,a0 in ipairs(aO)do
if#aZ<aY then aZ[#aZ+1]=a0 end
end
for a_,a0 in ipairs(aX)do
if#aZ<aY and a0~=""and not table.find(aZ,a0)then
aZ[#aZ+1]=a0
end
end
while#aZ<aY do
aZ[#aZ+1]=""
end
return aZ
end
aP=true
end

ao:AddDropdown{
Name="Showcase Stats",
Description="Your stats inside every profile card",
Multi=true,
Default={},
Options={"Killer Wins","Survivor Wins","Kills","Objectives","Time Played"},
Callback=function(aQ)
installShowcaseHook()
local aR={}
for aS,aT in ipairs(aN)do
if aQ[aT.Label]then
aR[#aR+1]=aT.Id
end
end
aO=aR
end
}

installShowcaseHook()

local aQ={}
local aR={}
local aS={}

local aT={}
local aU={}

local function updatePlayersList()
aS=c:GetPlayers()
table.clear(aQ)
table.clear(aR)

for aV,aW in ipairs(aS)do
aQ[aW.Name]=true
local aX=aW.DisplayName
if aX~=aW.Name then
aR[aX]=true
end
end
end

local aV={
TextLabel=true,
TextButton=true,
TextBox=true
}

local function isSpectatorElement(aW)
if aW.Name=="Username"or aW.Name=="ActorName"then
local aX=aW.Parent
if aX and aX.Name=="Spectate"then
return true
end
end
return false
end

local function silenceElement(aW)
if not getconnections then return end
for aX,aY in pairs(getconnections(aW.Changed))do
aY:Disable()
end
for aX,aY in pairs(getconnections(aW:GetPropertyChangedSignal"Text"))do
aY:Disable()
end
end

local function silenceSpectatorGui()
local aW=r.PlayerGui:FindFirstChild"MainUI"
local aX=aW and aW:FindFirstChild"Spectate"
if aX then
local aY=aX:FindFirstChild"Username"
local aZ=aX:FindFirstChild"ActorName"
if aY then silenceElement(aY)end
if aZ then silenceElement(aZ)end
end
end

local function replaceTextInElement(aW)
if not C.NicknameReplacerEnabled then return false end

local aX=aW.Text
if aX and aX~=""then
local aY="CursedSaken Protection"
local aZ=aX
local a_=false

if not aT[aW]then
aT[aW]=aZ
end

if aQ[aX]or aR[aX]then
aX=aY
a_=true
else
for a0 in pairs(aQ)do
if aX:find(a0,1,true)then
aX=aX:gsub(a0,aY)
a_=true
end
end
for a0 in pairs(aR)do
if aX:find(a0,1,true)then
aX=aX:gsub(a0,aY)
a_=true
end
end
end

if a_ then
aW.Text=aX
return true
end
end
return false
end

local function restoreTextInElement(aW)
if aT[aW]then
aW.Text=aT[aW]
aT[aW]=nil
return true
end
return false
end

local function processGUI(aW)
local aX=s:GetDescendants()
local aY={}
local aZ,a_=0,0

for a0=1,#aX do
local a1=aX[a0]
if aV[a1.ClassName]then
aZ=aZ+1
aY[aZ]=a1
end
end

local a0=25
local a1=math.ceil(aZ/a0)

for a2=1,a1 do
local a3=(a2-1)*a0+1
local a4=math.min(a2*a0,aZ)

for a5=a3,a4 do
if aW then
if restoreTextInElement(aY[a5])then a_=a_+1 end
else
if replaceTextInElement(aY[a5])then a_=a_+1 end
end
end
if a2<a1 then task.wait()end
end
return aZ,a_
end

local function setupLiveUpdates()
o.disconnectAll(aU)

silenceSpectatorGui()

local function setupTextTracking(aW)
if aV[aW.ClassName]then
local aX=aW:GetPropertyChangedSignal"Text":Connect(function()
replaceTextInElement(aW)
end)
table.insert(aU,aX)

local aY
aY=aW.AncestryChanged:Connect(function()
if not aW.Parent then
aT[aW]=nil
if aY then aY:Disconnect()end
end
end)
table.insert(aU,aY)
end
end

for aW,aX in ipairs(s:GetDescendants())do
setupTextTracking(aX)
end

local aW=s.DescendantAdded:Connect(function(aW)
if isSpectatorElement(aW)then
silenceElement(aW)
end

setupTextTracking(aW)
if aV[aW.ClassName]then
replaceTextInElement(aW)
end
end)
table.insert(aU,aW)
end

local function enableNicknameReplacement()
if not C.NicknameReplacerEnabled then return end
updatePlayersList()
task.spawn(function()processGUI(false)end)
setupLiveUpdates()

local aW=function()
task.wait(0.5)
updatePlayersList()
task.delay(1,function()processGUI(false)end)
end

table.insert(aU,c.PlayerAdded:Connect(aW))
table.insert(aU,c.PlayerRemoving:Connect(aW))

for aX,aY in ipairs(aS)do
table.insert(aU,aY:GetPropertyChangedSignal"DisplayName":Connect(aW))
end
end

local function disableNicknameReplacement()
processGUI(true)
table.clear(aT)

o.disconnectAll(aU)
end

local function changeNameOnce(aW)
local aX=r.PlayerGui:FindFirstChild"MainUI"
if not aX then return end
local aY=aX:FindFirstChild"Spectate"
if not aY then return end

local aZ=aY:FindFirstChild"Username"
local a_=aY:FindFirstChild"ActorName"

if not(aZ and a_)then return end

silenceElement(aZ)
aZ.Text=aW
end

ao:AddToggle{
Name='Hide Name',
Callback=function(aW)
C.NicknameReplacerEnabled=aW
if aW then
enableNicknameReplacement()
else
disableNicknameReplacement()
end
end
}

ao:AddInput{
Name="Custom Spectate Username",
Default="Roblox",
SaveUserText=true,
Callback=function(aW)
changeNameOnce(aW)
end
}

local aW

local function toggleAntiFootsteps(aX)
local aY=require(w)

if not aW then
aW=aY.FireServerConnection

aY.FireServerConnection=function(aZ,a_,...)
if a_=="FootSP"and aY.__AntiFootstepsActive then
return
end
return aW(aZ,a_,...)
end
end

aY.__AntiFootstepsActive=aX
end

ao:AddSection"Movement"

ao:AddToggle{
Name="Anti Footsteps",
Description="Silently walk/run",
Callback=function(aX)
toggleAntiFootsteps(aX)
end
}

local aX

local function setFakeInjured(aY)
if not aX then
aX=require(game.ReplicatedStorage.Modules.Gameplay.Actors)
end
local aZ=aX.CurrentActors[r]
if aZ then
aZ.AnimationType=aY and"Injured"or nil

if r.Character and r.Character:FindFirstChild"Humanoid"then
r.Character.Humanoid.Health=r.Character.Humanoid.Health
end
end
end

ao:AddToggle{
Name='Fake Injured',
Callback=function(aY)
setFakeInjured(aY)
end
}

local aY
local aZ

local function FakeClone_StopTrack()
if aZ then
pcall(function()aZ:Stop()end)
pcall(function()aZ:Destroy()end)
aZ=nil
end
end

local function FakeClone_FUNC()
if aY then
task.cancel(aY)
aY=nil
end
FakeClone_StopTrack()
if not C.FakeClone then
return
end
aY=task.spawn(function()
while task.wait(0.25)do
if not C.FakeClone then break end
local a_=r.Character
local a0=a_ and a_:FindFirstChildOfClass"Humanoid"
local a1=a0 and a0:FindFirstChildOfClass"Animator"
local a2=false
if aZ then
pcall(function()a2=aZ.IsPlaying end)
end
if not a2 then
aZ=nil
end
if a1 then
if a0.MoveDirection.Magnitude>0.1 and not aZ then
local a3,a4=pcall(function()
local a3=Instance.new"Animation"
a3.AnimationId="rbxassetid://136252471123500"
local a4=a1:LoadAnimation(a3)
a4.Priority=Enum.AnimationPriority.Action4
a4.Looped=true
a4:Play(0.1)
a4:AdjustSpeed(1.0)
return a4
end)
if a3 and a4 then
aZ=a4
end
elseif a0.MoveDirection.Magnitude<=0.1 and aZ then
FakeClone_StopTrack()
end
end
end
FakeClone_StopTrack()
end)
end

ao:AddToggle{
Name="Fake Clone",
Callback=function(a_)
C.FakeClone=a_
FakeClone_FUNC()
end
}

ao:AddSection"Round Timer"

ao:AddDropdown{
Name="Timer Type",
Default="Select...",
Options={"Right","Middle","Left"},
Callback=function(a_)
if not s:FindFirstChild"RoundTimer"then return end
s.RoundTimer.Main.Position=UDim2.new(0.5,0,-1.7999999999999998E-2,0)
if a_=="Right"then
s.RoundTimer.Main.Position=UDim2.new(0.9,0,-1.7999999999999998E-2,0)
elseif a_=="Left"then
s.RoundTimer.Main.Position=UDim2.new(0.1,0,-1.7999999999999998E-2,0)
end
end
}

ao:AddSection"FOV"

local a_=1.0
local a0

local a1=function()

local a1=r.Character
if a1 then
pcall(function()
a1.FOVMultipliers.FOVSetting.Value=a_
end)
end
end

ao:AddToggle{
Name="Enable Custom FOV",
Callback=function(a2)
if a0 then a0:Disconnect()a0=nil end

if a2 then
a0=f.RenderStepped:Connect(a1)
else
pcall(function()r.Character.FOVMultipliers.FOVSetting.Value=1.0 end)
end
end
}

ao:AddSlider{
Name="FOV Multiplier",
Min=0.5,
Max=3.0,
Default=a_,
Precision=0.1,
Callback=function(a2)
a_=a2
if a0 then a1()end
end
}

ao:AddSection"Character & Servers"

ao:AddButton{
Name="Turn on Jump",
Callback=function()
r.Character.Humanoid.JumpPower=50
end
}

local a2

local function setAllowReset(a3)
C.AllowReset=a3
if a2 then
a2:Disconnect()
a2=nil
end
if not a3 then return end
local a4=game:GetService"StarterGui"
local function unlockReset()
pcall(function()a4:SetCore("ResetButtonCallback",true)end)
end
unlockReset()

a2=f.Heartbeat:Connect(function()
local a5=os.clock()
if a5<(o.AllowResetNext or 0)then return end
o.AllowResetNext=a5+1
unlockReset()
end)
end

ao:AddToggle{
Name="Allow reset Character",
Description="Keeps the reset button enabled",
Default=C.AllowReset,
Callback=setAllowReset,
}

ao:AddButton{
Name='Rejoin',
Callback=function()
game:GetService"TeleportService":TeleportToPlaceInstance(game.PlaceId,game.JobId,player)
end
}

ao:AddButton{
Name='Server Hop',
Callback=function()
loadstring(game:HttpGet"https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/ServerHop")()
end
}
end

local ap=ad:AddTab('Items','Items')

do
ap:AddSection"Auto Pickup"

local aq=false
local ar={}
local function disconnectPickupConnections()
o.disconnectAll(ar)
end

function o.holdsItem(as)
local at=r.Character
local au=r:FindFirstChild"Backpack"
local av=au and au:FindFirstChild(as)
if av then return true end
if at and at:FindFirstChild(as)then return true end
return false
end

function o.inventoryCount(as)
local at=0
local au=r:FindFirstChild"Backpack"
if au then
for av,aw in ipairs(au:GetChildren())do
if aw.Name==as then at+=1 end
end
end
local av=r.Character
if av then
for aw,ax in ipairs(av:GetChildren())do
if ax.Name==as then at+=1 end
end
end
return at
end

function o.dropItemRemote(as)
local at,au=pcall(function()
return require(d.Modules.Network.Network)
end)
if not at or not au then return false end
local av=pcall(function()
au:FireServerConnection("DropItem","REMOTE_EVENT",as)
end)
return av
end



function o.dupeConsumable(as)
local at=os.clock()
if at-(o.LastDupeAt or 0)<1.2 then return end
o.LastDupeAt=at

o.DupeBlocked=o.DupeBlocked or{}
if(o.DupeBlocked[as]or 0)>at then return end

task.spawn(function()
local au=r.Character
local av=r:FindFirstChild"Backpack"
if not au or not av then return end

local aw={}
for ax,ay in ipairs(av:GetChildren())do
if ay.Name==as then aw[#aw+1]=ay end
end
if#aw==0 then return end
local ax=#aw

for ay,az in ipairs(aw)do
o.dropItemRemote(az)
end

task.wait(0.1)

local ay=workspace:FindFirstChild"Map"
local az=ay and ay:FindFirstChild"Ingame"
local aA=au:FindFirstChild"HumanoidRootPart"
if not az or not aA then return end


for aB,aC in ipairs(az:GetChildren())do
if aC.Name==as and aC:IsA"Tool"then
local aD=aC:FindFirstChildWhichIsA("ProximityPrompt",true)
local aE=aC:FindFirstChild"ItemRoot"or aC:FindFirstChildWhichIsA("BasePart",true)
if aD and aE and aE.Parent then
local aF=aD.MaxActivationDistance or 12
if(aA.Position-aE.Position).Magnitude<=aF then
pcall(fireproximityprompt,aD,1)
end
end
end
end

task.wait(0.25)
if o.inventoryCount(as)<=ax then
o.DupeBlocked[as]=os.clock()+10
end
end)
end

local function startAutoPickup()

aq=true
disconnectPickupConnections()
local as=setmetatable({},{__mode="k"})
local at=setmetatable({},{__mode="k"})

local function pickupData(au,av)
if not au or not au.Parent then return nil end
if au:IsA"Tool"and(au.Name=="BloxyCola"
or au.Name=="Medkit"
or(au.Name=="Fruit"and au:GetAttribute"Fruit"))then
local aw=au:FindFirstChild"ItemRoot"
local ax=aw and aw:FindFirstChildOfClass"ProximityPrompt"
if aw and ax then return aw,ax end
elseif au:IsA"Model"and au.Name=="Gear"then
local aw=au:FindFirstAncestor"GearsTest"
if aw then
local ax=au:FindFirstChild"Root"or au.PrimaryPart
or au:FindFirstChildWhichIsA("BasePart",true)
local ay=au:FindFirstChildOfClass"ProximityPrompt"
if ax and ay then return ax,ay end
end
end
end

local function ownerFrom(au,av)
local aw=au
for ax=1,5 do
if not aw or aw==av then break end
if aw:IsA"Tool"or aw:IsA"Model"then
local ay,az=pickupData(aw,av)
if ay then return aw,ay,az end
end
aw=aw.Parent
end
end

local function bindMap(au)
table.clear(as)
if not au then return end
local function track(av)
local aw,ax,ay=ownerFrom(av,au)
if aw and not as[aw]then
as[aw]={Root=ax,Prompt=ay}
end
end
track(au)
for av,aw in ipairs(au:GetDescendants())do track(aw)end
ar[#ar+1]=au.DescendantAdded:Connect(track)
ar[#ar+1]=au.DescendantRemoving:Connect(function(av)
as[av]=nil
end)
end



bindMap(B)
ar[#ar+1]=B.ChildAdded:Connect(function(au)
if au.Name=="Map"then
task.defer(function()
if aq and au.Parent then bindMap(au)end
end)
end
end)

local au=0
ar[#ar+1]=f.Heartbeat:Connect(function(av)
au+=av
if not aq or au<0.1 then return end
au=0
local aw=r.Character
local ax=aw and aw:FindFirstChildOfClass"Humanoid"
local ay=aw and aw:FindFirstChild"HumanoidRootPart"
if not ay or not ax or ax.Health<=0
or not aw.Parent or aw.Parent.Name~="Survivors"then return end
local az,aA=os.clock(),ay.Position
local aB=C.InfiniteBackpack==true
for aC,aD in pairs(as)do
if not aC.Parent or not aD.Root.Parent or not aD.Prompt.Parent then
as[aC]=nil
else
local aE=aD.Prompt.MaxActivationDistance or 12
if(aA-aD.Root.Position).Magnitude<=aE then
local aF=aC.Name
local aG=aF=="BloxyCola"or aF=="Medkit"or aF=="Fruit"
if aB and aG then


if o.holdsItem(aF)then
o.dupeConsumable(aF)
end
if az-(at[aD.Prompt]or 0)>=0.3 then
at[aD.Prompt]=az
for aH=1,5 do
pcall(fireproximityprompt,aD.Prompt,1)
end
end
elseif az-(at[aD.Prompt]or 0)>=0.75 then
at[aD.Prompt]=az
pcall(fireproximityprompt,aD.Prompt,1)
end
end
end
end
end)
end

local function stopAutoPickup()
aq=false
disconnectPickupConnections()
end

ap:AddToggle{
Name='Auto Pickup',
Description='Picks up items automatically',
Callback=function(as)
C.AutoPickup=as
if as then
startAutoPickup()
else
stopAutoPickup()
end
end,
}

ap:AddToggle{
Name="Infinite Backpack",
Description="Drops and repicks to stack items",
Callback=function(as)
C.InfiniteBackpack=as
if as and not C.AutoPickup then
startAutoPickup()
elseif not as and not C.AutoPickup then
stopAutoPickup()
end
end,
}

local as={}
local at=setmetatable({},{__mode="k"})

local function isPickupPrompt(au)
local av=au and au.Parent
for aw=1,7 do
if not av or av==B then break end
if av:IsA"Tool"and(av.Name=="BloxyCola"or av.Name=="Medkit"
or av.Name=="Fruit"or av:FindFirstChild"ItemRoot")then
return true
end
if av:IsA"Model"and av.Name=="Gear"then
local ax=av:FindFirstAncestor"GearsTest"
if ax then return true end
end
av=av.Parent
end
return false
end

local function setPickupReachExtender(au)
C.PickupReachExtender=au
o.disconnectAll(as)

if not au then
for av,aw in pairs(at)do
if av and av.Parent then av.MaxActivationDistance=aw end
at[av]=nil
end
return
end

local function extend(av)
local aw
if av:IsA"ProximityPrompt"then
aw=av
elseif av:IsA"Tool"or av:IsA"Model"then
aw=av:FindFirstChildWhichIsA("ProximityPrompt",true)
end
if not aw or at[aw]or not isPickupPrompt(aw)then return end
at[aw]=aw.MaxActivationDistance
aw.MaxActivationDistance=aw.MaxActivationDistance*2
end

if B then
for av,aw in ipairs(B:GetDescendants())do extend(aw)end
as[#as+1]=B.DescendantAdded:Connect(function(av)
task.defer(function()
if C.PickupReachExtender and av.Parent then extend(av)end
end)
end)
end
end

ap:AddToggle{
Name="Pickup Reach Extender",
Description="Doubles pickup range",
Default=C.PickupReachExtender,
Callback=setPickupReachExtender,
}



function o.findWorldItem(au)
local av=B and B:FindFirstChild"Map"
for aw,ax in ipairs{av,B,b}do
if ax then
local ay=ax:FindFirstChild(au,true)
if ay and ay:FindFirstChild"ItemRoot"then return ay end
end
end
end

function o.teleportCollectItem(au)
local av=r.Character
local aw=av and av:FindFirstChildOfClass"Humanoid"
local ax=av and av:FindFirstChild"HumanoidRootPart"
local ay=o.findWorldItem(au)
local az=ay and ay:FindFirstChild"ItemRoot"
local aA=az and az:FindFirstChildOfClass"ProximityPrompt"
if not ax or not aw or aw.Health<=0 or not aA then return end
local aB=ax.CFrame
ax.CFrame=az.CFrame+Vector3.new(0,2,0)
task.wait(0.15)
pcall(fireproximityprompt,aA,1)
task.wait(math.max(0.15,aA.HoldDuration+0.05))
if ax.Parent and aw.Health>0 then ax.CFrame=aB end
end

function o.processWorldItems(au)
local av=r.Character
local aw=av and av:FindFirstChildOfClass"Humanoid"
local ax=av and av:FindFirstChild"HumanoidRootPart"
local ay=B and B:FindFirstChild"Map"
if not ax or not aw or aw.Health<=0 or not ay then return end
local az=ax.CFrame
local aA={}
for aB,aC in ipairs(ay:GetDescendants())do
local aD=aC:IsA"BasePart"and aC.Name=="ItemRoot"and aC.Parent
if aD and not aA[aD]then
aA[aD]=true
ax.CFrame=aC.CFrame+Vector3.new(0,2,0)
task.wait(0.12)
if au=="bring"then aC.CFrame=az
elseif au=="delete"then aC.CFrame=CFrame.new(0,0,0)end
task.wait(0.08)
end
end
if ax.Parent and aw.Health>0 then ax.CFrame=az end
end

local au

function o.flingItemParts()
local av=B and B:FindFirstChild"Map"
if not av then return end
for aw,ax in ipairs(av:GetDescendants())do
local ay=ax.Parent
if ax:IsA"BasePart"and ax.Name=="ItemRoot"and ay
and(ay.Name=="BloxyCola"or ay.Name=="Medkit")then
ax.AssemblyLinearVelocity=Vector3.new(99999,99999,99999)
ax.AssemblyAngularVelocity=Vector3.new(99999,99999,99999)
end
end
end

local function setFlingItems(av)
C.FlingItems=av
if au then
au:Disconnect()
au=nil
end
if not av then return end
au=f.Heartbeat:Connect(function()
local aw=os.clock()
if aw<(o.FlingNext or 0)then return end
o.FlingNext=aw+0.1
o.flingItemParts()
end)
end

ap:AddSection"Items management"
ap:AddButton{
Name="Get Bloxy Cola (rage)",
Callback=function()o.teleportCollectItem"BloxyCola"end
}
ap:AddButton{
Name="Get Medkit (rage)",
Callback=function()o.teleportCollectItem"Medkit"end
}
ap:AddButton{
Name="Bring Items (rage)",
Callback=function()o.processWorldItems"bring"end
}
ap:AddButton{
Name="Delete Items (rage)",
Callback=function()o.processWorldItems"delete"end
}
ap:AddToggle{
Name="Break Match",
Description="Flings Bloxy Cola and Medkit (rage)",
Default=C.FlingItems,
Callback=setFlingItems,
}

end











q=q or{}
q.Enabled=q.Enabled==true
q.SelectedTarget=q.SelectedTarget or{}
q.GrabExtraLead=q.GrabExtraLead or 0.03
q.GrabMaxLead=q.GrabMaxLead or 0.4
q.GrabFOV=q.GrabFOV or math.huge
q.GrabWallCheck=false
q.GeneralLeadTime=q.GeneralLeadTime or 0.15

local aq
local ar
local as
local at
local au={Actor=nil,Target=nil,NextActorScan=0,NextTargetScan=0}
local av=setmetatable({},{__mode="k"})
local aw=-math.huge
local function grabSkip(ax)
return nil
end

local function selected(ax)
local ay=q
return ay and ay.Enabled and type(ay.SelectedTarget)=="table"and ay.SelectedTarget[ax]==true
end

local function characterName()
local ax=r.Character
return ax and(ax:GetAttribute"CharacterName"or ax.Name)
end

local function rootOf(ax)
if typeof(ax)~="Instance"then return nil end
if ax:IsA"BasePart"then return ax end
if ax:IsA"Model"then return ax:FindFirstChild"HumanoidRootPart"or ax.PrimaryPart end
return nil
end



local ax=setmetatable({},{__mode="k"})




local function smoothedSilentVelocity(ay)
local az=os.clock()
local aA=ay.AssemblyLinearVelocity
if aA.Magnitude>120 then aA=Vector3.zero end
local aB=ax[ay]
if not aB then
aB={t=az,v=aA}
ax[ay]=aB
return aA
end
local aC=math.max(az-aB.t,1e-3)
local aD=1-math.exp(-aC*12)
aB.v=aB.v:Lerp(aA,math.clamp(aD,0,1))
aB.t=az
return aB.v
end

function predictTargetPosition(ay)
local az=rootOf(ay)
if not az then return nil end
local aA=q
local aB=aA.GeneralLeadTime or 0.15

pcall(function()
aB=aB+r:GetNetworkPing()*0.5
end)
return az.Position+smoothedSilentVelocity(az)*aB
end

local function localAzureActor()
local ay=os.clock()
if ay<au.NextActorScan then return au.Actor end
au.NextActorScan=ay+0.2
au.Actor=nil
local az=at and at.CurrentActors
if type(az)~="table"then return nil end
local function eligible(aA)
return type(aA)=="table"and not aA.Destroyed and aA.Player==r
and typeof(aA.Rig)=="Instance"and aA.Rig.Parent
and type(aA.State)=="table"and type(aA.Config)=="table"
and type(aA.Config.Grab)=="table"
end
if eligible(az[r])then au.Actor=az[r]end
if not au.Actor then
for aA,aB in pairs(az)do
if eligible(aB)then au.Actor=aB;break end
end
end
return au.Actor
end

local function chooseGrabTarget(ay,az,aA)
if not A or not A.Parent then return nil end
local aB,aC=math.huge
local aD=q
local aE=aD.GrabWallCheck==true and o.killerRayParams(ay.Rig)
for aF,aG in ipairs(A:GetChildren())do
local aH=o.liveTargetRoot(aG,A,az,aA,true,false)
if aH then
local aI=aH.Position-az
local aJ=aI.Magnitude
if aJ<aB and(not aE or aJ<0.001
or not b:Raycast(az,aI,aE))then
aC,aB=aG,aJ
end
end
end
return aC
end

local function velocityFor(ay,az)
local aA=os.clock()
local aB=az.AssemblyLinearVelocity
if aB.Magnitude>120 then aB=Vector3.zero end
local aC=av[ay]
if not aC or aC.Root~=az or aA-aC.Time>0.5 then
aC={Root=az,Time=aA,Velocity=aB}
av[ay]=aC
else
local aD=math.max(0,aA-aC.Time)
aC.Velocity=aC.Velocity:Lerp(aB,1-math.exp(-14*aD))
aC.Time=aA
end
return aC.Velocity
end

local function grabAimPoint()
if not selected"Tentacles (Grab)"then return grabSkip"Grab option disabled"end


local ay=localAzureActor()
local az=ay and ay.Rig or r.Character
if not az or not az.Parent then return grabSkip"Local rig unavailable"end
local aA=ay and ay.State
if aA and aA.GrabbedRoot then return grabSkip"Holding victim: throw unchanged"end
if aA and aA.ControllingGolem then return grabSkip"Controlling Golem"end
local aB=az.PrimaryPart or rootOf(az)
local aC=az:FindFirstChildOfClass"Humanoid"
if not aB or not aC or aC.Health<=0 then return grabSkip"Local character not alive"end

local aD=ay and ay.Config and ay.Config.Grab or{}
local aE=aD.HookRange or 60
local aF=aD.HookSpeed or 270
if aF<=0 then return grabSkip"Invalid HookSpeed"end
local aG=os.clock()
if aG>=au.NextTargetScan then
au.NextTargetScan=aG+0.1
au.Target=chooseGrabTarget(ay or{Rig=az},aB.Position,aE)
end
local aH=o.liveTargetRoot(au.Target,A,aB.Position,aE,true,false)
if not aH then return grabSkip"No living target within HookRange"end
local aI=q
local aJ=velocityFor(au.Target,aH)
local aK=math.max(0,aI.GrabExtraLead or 0.03)
local aL=aH.Position+aJ*aK-aB.Position
local aM=math.clamp(o.interceptTime(aL,aJ,aF)+aK,
0,math.max(0,aI.GrabMaxLead or 0.4))
local aN=aH.Position+aJ*aM
local aO=aN-aB.Position


if aO.Magnitude>aE then aN=aB.Position+aO.Unit*aE end
if aI.GrabWallCheck==true and aO.Magnitude>0.001
and b:Raycast(aB.Position,aN-aB.Position,grabRayParams(ay or{Rig=az}))then
return grabSkip"Optional wall check blocked target"
end
if aA then aA.CameraLookPosition=aN end
return aN
end

local function InitializeMasterMouseHook()
if ar then return true end
if type(hookfunction)~="function"then return false end
local ay,az=pcall(function()
return require(d.Systems.Player.Miscellaneous.GetPlayerMousePosition).GetMousePos
end)
if not ay or type(az)~="function"then
return false
end
aq=az
local function replacement(...)
local aA=characterName()
local aB=p
if aB and aB.Enabled and aA=="007n7"then
local aC=getTarget()
if aC then
local aD=calculateBehaviorPosition(aC)
if aD then return aD end
end
end
if aA=="JaneDoe"and(C.JaneCrystalAim or C.JaneAxeAim)then local
aC, aD=FindTarget{Folder=z,MaxDist=150}
local aE=rootOf(aD)
if aE then return aE.Position end
end
if(aA=="JaneDoe"and selected"Crystal Pitch")or(aA=="Dusekkar"and selected"Plasma Beam")then local
aC, aD=FindTarget{Folder=z}
local aE=predictTargetPosition(aD)
if aE then return aE end
local aF=rootOf(aD)
if aF then return aF.Position end
end
local aC=aA=="Noli"and selected"Void Star"
local aD=aA=="c00lkidd"and selected"Corrupt Nature"
local aE=aA=="Sixer"and selected"Infernal Cry"
local aF=aA=="Nosferatu"and selected"Hunter's Feast"
if aC or aD or aE or aF then
local aG=r:GetMouse()
local aH=GetUniversalTarget{
OriginPos=Vector2.new(aG.X,aG.Y),SearchType="Screen_2D",
TargetFolder=A,FOVRadius=math.huge,
IgnoreList=r.Character and{r.Character}or{},
}
if aH then
if aC then
local aI=aH:FindFirstChild"Left Leg"or aH:FindFirstChild"LeftFoot"
if aI and aI:IsA"BasePart"then return aI.Position end
end
local aI=predictTargetPosition(aH)
if aI then return aI end
end
end
return ar(...)
end
ar=hookfunction(aq,replacement)
return true
end

local function InitializeAzureSilentHook()
if as then return true end
if type(hookfunction)~="function"then return false end
local ay=getNetworkLibrary()
if type(ay)~="table"or type(ay.FireServerConnection)~="function"then
return false
end
local az,aA=pcall(function()
return require(d.Modules.Gameplay.Actors)
end)
at=az and type(aA)=="table"and aA or nil
local aB=ay.FireServerConnection
as=hookfunction(aB,function(aC,aD,aE,...)
if selected"Tentacles (Grab)"then
end
if aD==r.Name.."AzureUpdateCameraLookVector"and aE=="UREMOTE_EVENT"
and selected"Tentacles (Grab)"then
local aF=table.pack(...)
if typeof(aF[1])=="Vector3"then
local aG,aH=pcall(grabAimPoint)
if aG and aH then
aF[1]=aH
if type(as)=="function"then
return as(aC,aD,aE,table.unpack(aF,1,aF.n))
end
elseif not aG and os.clock()-aw>5 then
aw=os.clock()
end

end
end
if type(as)=="function"then
return as(aC,aD,aE,...)
end
end)
return true
end

ak=function()
local ay=p
local az=q
if C.JaneCrystalAim or C.JaneAxeAim or(ay and ay.Enabled)
or(az and az.Enabled)then
InitializeMasterMouseHook()
end

if az and az.Enabled then InitializeAzureSilentHook()end
end


local ay=E:AddCategory'Misc'

local az=ay:AddTab('Fun','Fun')
do


az:AddButton{
Name="Stupid ai",
Description="Loads the current autopilot macro",
Callback=function()
loadstring(game:HttpGet"https://pastebin.com/raw/7VapddzZ")()
end
}

o.HitboxPusher=o.HitboxPusher or{
Enabled=false,
MaxOffset=4,
PingDivisor=1400,
HookInstalled=false,
}

local function installHitboxPusherHook()
local aA=o.HitboxPusher
if aA.HookInstalled then return end
local aB,aC=pcall(function()
return require(d.Systems.Player.Game.CharacterReplication)
end)
if not aB or type(aC)~="table"or type(aC.Serialize)~="function"then return end
aA.HookInstalled=true
aA.OriginalSerialize=hookfunction(aC.Serialize,function(aD,aE)
if aA.Enabled and typeof(aD)=="CFrame"and typeof(aE)=="Vector3"then
local aF=r.Character
local aG=aF and aF.PrimaryPart
local aH=aF and aF:FindFirstChildOfClass"Humanoid"
if aG and aH and aH.MoveDirection.Magnitude>0.1
and(aD.Position-aG.Position).Magnitude<15 then
local aI=math.max(aG.AssemblyLinearVelocity.Magnitude,aH.WalkSpeed)
local aJ=math.min(aI*(r:GetNetworkPing()*1000)
/aA.PingDivisor,aA.MaxOffset)
local aK=Vector3.new(aH.MoveDirection.X,0,aH.MoveDirection.Z)
if aK.Magnitude>0 then aD+=aK.Unit*aJ end
end
end
return aA.OriginalSerialize(aD,aE)
end)
end

az:AddToggle{
Name="Hitbox Pusher",
Description="Forward hitbox offset by ping",
Default=false,
Callback=function(aA)
installHitboxPusherHook()
o.HitboxPusher.Enabled=aA
end,
}


az:AddSection"Staff Detector"

local aA

local function handleStaffDetected(aB)
local aC=aB:GetRoleInGroup(33548380)

if C.Staff and C.Staff[aC]then
r:Kick("Staff Detected: "..aB.Name.." | Role: "..aC)
end
end

local function AntiStaff()
if aA then
aA:Disconnect()
aA=nil
end

if not C.StaffState then return end

for aB,aC in ipairs(c:GetPlayers())do
if aC~=r then
task.spawn(handleStaffDetected,aC)
end
end

aA=c.PlayerAdded:Connect(function(aB)
task.wait(0.5)
handleStaffDetected(aB)
end)
end

az:AddDropdown{
Name='Staff',
Description='Choose roles to detect',
Multi=true,
Options={"Forsaken Developer","Forsaken Head Moderator","Forsaken Moderator","Forsaken Contributor","Forsaken Tester","Member"},
Callback=function(aB)
C.Staff=aB
end
}

az:AddToggle{
Name='Leave if staff detected',
Callback=function(aB)
C.StaffState=aB
AntiStaff()
end
}








local aB=false
local aC

local function getBestTarget(aD,aE,aF)
local aG=C.HitboxTargetMode
local aH=C.HitboxExpanderDistance

local aI
local aJ=(aG=="Lowest HP")and math.huge or aH

for aK,aL in ipairs(aD)do
if aL~=aE and aL:FindFirstChild"HumanoidRootPart"and aL:FindFirstChild"Humanoid"then
local aM=aL.Humanoid
if aM.Health>0 then
local aN=(aL.HumanoidRootPart.Position-aF.Position).Magnitude
if aN<aH then
if aG=="Distance"then
if aN<aJ then
aJ=aN
aI=aL
end
elseif aG=="Lowest HP"then
local aO=aM.Health
if aO<aJ then
aJ=aO
aI=aL
elseif aO==aJ and aI then
local aP=(aI.HumanoidRootPart.Position-aF.Position).Magnitude
if aN<aP then
aI=aL
end
end
end
end
end
end
end
return aI
end

local function findNearestSurvivor(aD,aE)
local aF={}

local aG=workspace:FindFirstChild"Players"
if aG then
for aH,aI in ipairs(aG:GetDescendants())do
table.insert(aF,aI)
end
end
local aH=workspace:FindFirstChild("Map",true)
local aI=aH and aH:FindFirstChild("NPCs",true)
if aI then
for aJ,aK in ipairs(aI:GetChildren())do
table.insert(aF,aK)
end
end
return getBestTarget(aF,aD,aE)
end

local function findNearestKiller(aD)
local aE=workspace:FindFirstChild"Players"
local aF=aE and aE:FindFirstChild"Killers"
if not aF then return nil end
return getBestTarget(aF:GetChildren(),r.Character,aD)
end

local function startHitboxExpander()
if aB then return end
aB=true

task.spawn(function()
while C.HitboxExpander do
task.wait()

local aD=r.Character
local aE=(typeof(GetMyHumanoid)=="function"and GetMyHumanoid())or(aD and aD:FindFirstChild"Humanoid")
local aF=(typeof(GetMyRoot)=="function"and GetMyRoot())or(aD and aD:FindFirstChild"HumanoidRootPart")

if not aE or not aF then continue end

local aG
local aH

for aI,aJ in ipairs(aE:GetPlayingAnimationTracks())do
local aK=aJ.Animation and aJ.Animation.AnimationId:match"%d+"

if aK and aJ.Length>0 and(aJ.TimePosition/aJ.Length)<0.75 then
if I.KillerAnimations[aK]then
aG="killer"
aH=aJ
break
elseif I.SurvivorAnimations[aK]then
aG="survivor"
aH=aJ
break
end
end
end

if not aG then
aC=nil
continue
end

if aH~=aC then
aC=aH
task.wait(0.1)
if not C.HitboxExpander or not aF or not aH.IsPlaying then
continue
end
end

local aI=(aG=="killer")and findNearestSurvivor(aD,aF)or findNearestKiller(aF)
if not aI then continue end

local aJ=aI:FindFirstChild"HumanoidRootPart"
if not aJ then continue end

local aK=tonumber(m.PerformanceStats.Ping:GetValue())or 50
aK=math.max(aK/1000,0.05)

local aL=aJ.Position+aJ.AssemblyLinearVelocity*(aK*1.25)
local aM=(aL-aF.Position)/(aK*2)

local aN=aF.AssemblyLinearVelocity
aF.AssemblyLinearVelocity=aM

f.RenderStepped:Wait()

if aF and aF.Parent then
aF.AssemblyLinearVelocity=aN
end
end
aB=false
end)
end

az:AddSection"Hitbox Expander (rage)"

az:AddToggle{
Name="Enable Hitbox Expander",
Callback=function(aD)
C.HitboxExpander=aD
if aD then
startHitboxExpander()
end
end
}

az:AddDropdown{
Name='Target Priority',
Options={'Distance','Lowest HP'},
Callback=function(aD)
C.HitboxTargetMode=aD
end
}

az:AddSlider{
Name="Hitbox Distance (studs)",
Min=1,
Max=200,
Callback=function(aD)
C.HitboxExpanderDistance=aD
end
}

az:AddSection"invisibility"

az:AddToggle{
Name='Enable invisibility',
Callback=function(aD)
C.Invisibility=aD
invisibility()
end
}

az:AddKeybind{
Name="Enable invisibility",
Callback=function()
C.Invisibility=not C.Invisibility
invisibility()
end
}

az:AddSection"Noclip"

local function noclip()
pcall(function()
r.Character.Torso.CanCollide=false
r.Character.HumanoidRootPart.CanCollide=false
r.Character.Head.CanCollide=false
r.Character.CollisionHitbox.CanCollide=false
while wait(1)do
if not C.Noclip then
r.Character.Torso.CanCollide=true
r.Character.HumanoidRootPart.CanCollide=true
r.Character.Head.CanCollide=true
r.Character.CollisionHitbox.CanCollide=true
break
end
r.Character.Torso.CanCollide=false
r.Character.HumanoidRootPart.CanCollide=false
r.Character.Head.CanCollide=false
r.Character.CollisionHitbox.CanCollide=false
end
end)
end

local aD=az:AddToggle{
Name='Enable Noclip',
Callback=function(aD)
C.Noclip=aD
noclip()
end
}

az:AddKeybind{
Name="Enable Noclip",
Callback=function()
aD:Toggle()
end
}

az:AddSection"TrollBox"



local aE={

Level=buffer.fromstring(string.pack("<Bd",2,2)),
Duration=buffer.fromstring(string.pack("<Bd",2,10)),
MaxLevel=buffer.fromstring(string.pack("<Bd",2,10)),


SpeedName=buffer.fromstring(string.pack("<Bs4",3,"Speed")),
ColaName=buffer.fromstring(string.pack("<Bs4",3,"BloxyCola")),
Desc=buffer.fromstring(string.pack("<Bs4",3,"Increases your movement speed.\nEvery level of this status increases speed by 10%.")),


Stackable=buffer.fromstring"\x01\x00",
Applied=buffer.fromstring"\x00",
TimePast=buffer.fromstring"\x02\x00\x00\x00\x00\x00\x00\x00\x00"
}

local aF=false

local function initColaHook()
if aF then return end

local aG,aH=pcall(function()
return require(u.Items.BloxyCola.Behavior)
end)
if not aG then
local aI=u.Items:FindFirstChild"BloxyCola"
local aJ=aI and aI:FindFirstChild"Behavior"
if aJ then aG,aH=pcall(require,aJ)end
end
if not(aG and type(aH)=="table"and type(aH.Activated)=="function")then return end

local aI=aH.Activated

aH.Activated=function(aJ,...)
if f:IsServer()or not C.InfiniteCola then
return aI(aJ,...)
end

aI(aJ,...)

local aK=(aJ.Config and aJ.Config.DrinkTime)or 1.5

task.spawn(function()
task.wait(aK-0.5)
if not C.InfiniteCola then return end

if firesignal then
firesignal(x.OnClientEvent,3,{
aE.SpeedName,
{
Removed=aE.Applied,
Data={
MaxLevel=aE.MaxLevel,
Description=aE.Desc,
Duration=aE.Duration,
Level=aE.Level,
AppliedFrom=aE.ColaName,
Stackable=aE.Stackable
},
Character=r.Character,
Player=r,
TimePast=aE.TimePast,
Applied=aE.Applied,
Level=aE.Level,
AppliedFrom=aE.ColaName,
TimeRequired=aE.Duration
},
{
MaxLevel=aE.MaxLevel,
Description=aE.Desc,
Duration=aE.Duration,
Level=aE.Level,
AppliedFrom=aE.ColaName,
Stackable=aE.Stackable
}
})
end

local aL=r.Character
local aM=aL and aL:FindFirstChildOfClass"Humanoid"
if aM then aM:UnequipTools()end
end)
end

aF=true
end

az:AddToggle{
Name="Inf Bloxy Cola",
Callback=function(aG)
C.InfiniteCola=aG
if aG then initColaHook()end
end
}

local aG,aH
do
local function lookupModules()
local aI=o.Modules or d:FindFirstChild"Modules"
local aJ=aI and aI:FindFirstChild"Rendering"
local aK=aI and aI:FindFirstChild"Utilities"
return aJ and o.tryRequire(aJ:FindFirstChild"Ragdolls"),
aK and o.tryRequire(aK:FindFirstChild"Icon")
end
aG,aH=lookupModules()
if not(aG and aH)then
task.spawn(function()
for aI=1,20 do
task.wait(0.5)
aG,aH=lookupModules()
if aG and aH then return end
end
end)
end
end

local aI

local function EnableRagdoll()
local aJ=r.Character and r.Character:FindFirstChild"Humanoid"
if not aJ then return end
aJ.PlatformStand=true
aG.EnableRagdoll(r.Character)
end

local function DisableRagdoll()
local aJ=r.Character and r.Character:FindFirstChild"Humanoid"
if not aJ then return end
aJ.PlatformStand=false
aG.DisableRagdoll(r.Character)
end

az:AddToggle{
Name='Ragdoll (Not 100% FE)',
Callback=function(aJ)
if aJ then
aI=aH.new()
:setImage(88371433550733)
:setLeft()
:setOrder(-10)
:setImageScale(0.75)
:bindEvent("selected",EnableRagdoll)
:bindEvent("deselected",DisableRagdoll)
:setEnabled(true)
else
if aI then
DisableRagdoll()
aI:destroy()
aI=nil
end
end
end
}

local aJ={
Enabled=false,
Height=15,
Distance=30,
Duration=0.6,
}

local aK

local function performFrontflip()
if not aJ.Enabled then return end
if not r.Character then return end

local aL=r.Character
local aM=aL:FindFirstChildOfClass"Humanoid"
local aN=aL:FindFirstChild"HumanoidRootPart"

if not aM or not aN or aM.Health<=0 then return end
if aL:FindFirstChild"IsFlipping"then return end

local aO=Instance.new"BoolValue"
aO.Name="IsFlipping"
aO.Parent=aL

local aP=aM.MoveDirection
if aP.Magnitude<0.1 then
aP=aN.CFrame.LookVector
end

aM.PlatformStand=true

local aQ=Instance.new"Attachment"
aQ.Name="FlipAttachment"
aQ.Parent=aN

local aR=Instance.new"LinearVelocity"
aR.MaxForce=math.huge
aR.VectorVelocity=aP*aJ.Distance+Vector3.new(0,aJ.Height,0)
aR.Attachment0=aQ
aR.Parent=aN

local aS=Instance.new"AngularVelocity"
aS.MaxTorque=math.huge
local aT=(2*math.pi)/aJ.Duration
aS.AngularVelocity=aN.CFrame.RightVector*aT
aS.Attachment0=aQ
aS.Parent=aN

local aU=os.clock()
local aV

aV=f.Heartbeat:Connect(function()
local aW=os.clock()-aU

if aS and aN then
aS.AngularVelocity=aN.CFrame.RightVector*aT
end

if aW>=aJ.Duration then
aV:Disconnect()

if aQ then aQ:Destroy()end
if aR then aR:Destroy()end
if aS then aS:Destroy()end
if aO then aO:Destroy()end
if aM then aM.PlatformStand=false end

if aK then
aK:deselect()
end
end
end)
end

local function CreateFlipButton()
if aK or not aH then return end

aK=aH.new()
:setImage(131523679474566)
:setLeft()
:setOrder(-9)
:setImageScale(0.75)
:bindEvent("selected",function()
performFrontflip()
end)
:setEnabled(true)
end

local function DestroyFlipButton()
if aK then
aK:destroy()
aK=nil
end
end

az:AddToggle{
Name='Enable Frontflip',
Callback=function(aL)
aJ.Enabled=aL

if aL then
CreateFlipButton()
else
DestroyFlipButton()
end
end
}

local aL={
interval=0.4,
lastSendTime=0,
originalFireServer=nil
}

local aM=false

local function toggleFakeLag(aN)
local aO=(aN==nil)and not aM or aN
if aO==aM then
return aM
end

local aP,aQ=pcall(function()
return require(w)
end)
if not aP then
return aM
end

if aO then
if not aL.originalFireServer then
aL.originalFireServer=aQ.FireServerConnection
end

aQ.FireServerConnection=function(aR,aS,aT,...)
if aT~="UREMOTE_EVENT"then
return aL.originalFireServer(aR,aS,aT,...)
end

local aU=tick()
if aU-aL.lastSendTime>=aL.interval then
aL.lastSendTime=aU
return aL.originalFireServer(aR,aS,aT,...)
else
return nil
end
end

aM=true
else
if aL.originalFireServer then
aQ.FireServerConnection=aL.originalFireServer
end
aM=false
end
end

az:AddToggle{
Name="Fake Lags (rage)",
Callback=function(aN)
toggleFakeLag(aN)
end
}

end
local aA=ay:AddTab('Edit','Edit')
do



local aB="zxcursedsocute/Editor"


local aC={
Sixer={"PursuitMaxSpeed","PursuitLength","PursuitBaseSpeed"},
Nosferatu={"AscentFlight.Duration"},
Noli={
"VoidRushChargeLength","VoidRushTurnSpeed","VoidRushInitialTurnMult",
"VoidRushChargingSpeed","VoidRushDashSpeed","VoidRushInitialTurnDuration",
},
JaneDoe={"Crystal.MaxChargeTime","Crystal.ChargeSpeedMult","Crystal.MinChargeTime",
"Crystal.MaximumHoldTime","Axe.DashSpeed"},
TwoTime={"CrouchRunSpeed","CrouchSpeed","DaggerUncrouchedLungeForce","DaggerLungeForce"},
Guest1337={"ChargingSpeed","ChargingTurnSpeed"},
Veeronica={"Sk8BumpPower","Sk8TurnControl","Sk8TrickStamina","Sk8TrickCooldown",
"Sk8TrickTurnControl","Sk8TrickPower","Sk8Speed","Sk8TrickGravity","Sk8TrickJump"},
}

local function editorCharacters()
local aD={}
for aE in pairs(aC)do
local aF=false
for aG,aH in ipairs{"Survivors","Killers"}do
local aI=u:FindFirstChild(aH)
local aJ=aI and aI:FindFirstChild(aE)
if aJ and aJ:FindFirstChild"Config"then aF=true break end
end
if aF then aD[#aD+1]=aE end
end
table.sort(aD)
return aD
end

local function editorConfig(aD)
for aE,aF in ipairs{"Survivors","Killers"}do
local aG=u:FindFirstChild(aF)
local aH=aG and aG:FindFirstChild(aD)
local aI=aH and aH:FindFirstChild"Config"
if aI then return o.tryRequire(aI)end
end
return nil
end

local function editorResolve(aD,aE)
local aF=aD
for aG in string.gmatch(aE,"[^%.]+")do
if type(aF)~="table"then return nil end
aF=rawget(aF,aG)
if aF==nil then return nil end
end
return aF
end

local function editorKeys(aD,aE)
local aF=aC[aD]
if not aF then return nil end
local aG={}
for aH,aI in ipairs(aF)do
if editorResolve(aE,aI)~=nil then aG[#aG+1]=aI end
end
return aG
end

local function editorApply(aD,aE,aF)
local aG={}
for aH in string.gmatch(aE,"[^%.]+")do aG[#aG+1]=aH end
if#aG==0 then return false end
local aH=aD
for aI=1,#aG-1 do
local aJ=rawget(aH,aG[aI])
if type(aJ)~="table"then
aJ={}
rawset(aH,aG[aI],aJ)
end
aH=aJ
end
rawset(aH,aG[#aG],aF)
return true
end

local function editorParse(aD)
if aD=="true"then return true end
if aD=="false"then return false end
local aE=tonumber(aD)
if aE then return aE end
return aD
end

local aD={Char=nil,Key=nil,Config=nil,Value="",Edited={}}
local aE="default"
local aF,aG,aH,aI

local function editorStatus(aJ)
if aF then aF.SetText(tostring(aJ))end
end

local function editorPick(aJ)
if type(aJ)=="table"then return aJ[1]end
return aJ
end

aA:AddSection"Editor"
aF=aA:AddInput{Name="Status",Description="Last action",Default=""}

aA:AddDropdown{
Name="Select character",
Description="Whom to edit",
Options=editorCharacters(),
Callback=function(aJ)
local aK=editorPick(aJ)
if type(aK)~="string"then return end
aD.Char=aK
aD.Config=editorConfig(aK)
aD.Edited={}
if type(aD.Config)~="table"then
aG:UpdateOptions{}
editorStatus("Config not available: "..aK)
return
end
local aL=editorKeys(aK,aD.Config)or{}
aG:UpdateOptions(aL)
editorStatus(aK..": "..#aL.." keys")
end
}

aG=aA:AddDropdown{
Name="Select key",
Description="Dot path",
Options={},
Callback=function(aJ)
local aK=editorPick(aJ)
if type(aK)~="string"then return end
aD.Key=aK
local aL=editorResolve(aD.Config,aK)
if aL~=nil then
aD.Value=tostring(aL)
if aH then aH.SetText(tostring(aL))end
end
editorStatus(aK.." = "..tostring(aL))
end
}

aH=aA:AddInput{
Name="Value",
Description="New value",
Default="",
SaveUserText=true,
Callback=function(aJ)
aD.Value=aJ
end
}

aA:AddButton{
Name="Update key to value",
Callback=function()
if type(aD.Config)~="table"then
editorStatus"Select a character first"
return
end
if not aD.Key then
editorStatus"Select a key first"
return
end
local aJ=editorParse(tostring(aD.Value))
if not editorApply(aD.Config,aD.Key,aJ)then
editorStatus("Failed to write: "..aD.Key)
return
end
aD.Edited[aD.Key]=aJ
editorStatus(aD.Key.." = "..tostring(aJ))
end
}

aA:AddSection"Saves"

local function editorListSaves()
local aJ={}
pcall(function()
if not isfolder(aB)then makefolder(aB)end
for aK,aL in ipairs(listfiles(aB))do
local aM=string.gsub(aL,"^.*[/\\]","")
aM=string.gsub(aM,"%.json$","")
aJ[#aJ+1]=aM
end
end)
table.sort(aJ)
if aI then aI:UpdateOptions(aJ)end
return aJ
end

aI=aA:AddDropdown{
Name="Saved configs",
Description="Saved sets",
Options=editorListSaves(),
Callback=function(aJ)
local aK=editorPick(aJ)
if type(aK)=="string"then aE=aK end
end
}

aA:AddInput{
Name="Save name",
Description="File name",
Default="default",
SaveUserText=true,
Callback=function(aJ)
if type(aJ)=="string"and aJ~=""then aE=aJ end
end
}

aA:AddButton{
Name="Save edits",
Callback=function()
if not aD.Char then
editorStatus"Select a character first"
return
end
local aJ={Character=aD.Char,Values=aD.Edited}
local aK,aL=pcall(function()return game:GetService"HttpService":JSONEncode(aJ)end)
if not aK then
editorStatus"Failed to encode"
return
end
local aM=pcall(function()
if not isfolder(aB)then makefolder(aB)end
writefile(aB.."/"..aE..".json",aL)
end)
editorListSaves()
editorStatus(aM and("Saved: "..aE)or"File system unavailable")
end
}

aA:AddButton{
Name="Load save",
Callback=function()
local aJ,aK=pcall(function()return readfile(aB.."/"..aE..".json")end)
if not aJ then
editorStatus("File not found: "..aE)
return
end
local aL
local aM=pcall(function()aL=game:GetService"HttpService":JSONDecode(aK)end)
if not aM or type(aL)~="table"or type(aL.Values)~="table"then
editorStatus"File is corrupted"
return
end
local aN=aL.Character or aD.Char
local aO=aN and editorConfig(aN)
if type(aO)~="table"then
editorStatus("Config not available: "..tostring(aN))
return
end
aD.Char=aN
aD.Config=aO
aD.Edited={}
local aP=0
for aQ,aR in pairs(aL.Values)do
if editorApply(aO,aQ,aR)then
aD.Edited[aQ]=aR
aP+=1
end
end
aG:UpdateOptions(editorKeys(aN,aO)or{})
editorStatus("Loaded values: "..aP)
end
}

aA:AddButton{
Name="Delete save",
Callback=function()
local aJ=false
pcall(function()
local aK=aB.."/"..aE..".json"
if isfile(aK)then delfile(aK)aJ=true end
end)
editorListSaves()
editorStatus(aJ and("Deleted: "..aE)or"File not found")
end
}

local aJ=ay:AddTab('Animations','Animation')

do
aJ:AddSection"Animations"

local aK={
EmoteMusicId=nil,
EmoteMusicLooped=false,
EmoteTrack=nil,
EmoteMusicObj=nil,

LoadedAnims={},
ActiveTrack=nil,
Animator=nil,
AnimUpdateConn=nil,
LastKey=nil,
PlayingSounds={},

AttackTrack=nil,

MobileAttackCreated=false,
MobileAttackGui=nil,
MobileAttackBtn=nil,
MobileAttackClose=nil
}

local aL=u.Killers
local aM=u.Skins.Killers

local function loadAnimations()
local aN={}
local aO={}local

aP=pcall(function()
for aP,aQ in pairs(u.Emotes:GetChildren())do
aN[aP]=aQ
end
for aP,aQ in pairs(aN)do
local aR=require(aQ)
aO[aP]=aR.DisplayName or"Unknown"
end
end)

if not aP then
return{},{}
end

return aN,aO
end

local aN,aO=loadAnimations()

aJ:AddDropdown{
Name='Animations',
Description='Choose the animation',
Options=aO,
Default='Select...',
Callback=function(aP)
for aQ,aR in pairs(aN)do
local aS=require(aR)
if aS.DisplayName==aP then
C.Animid=type(aS.AssetID)=="table"and aS.AssetID[1]or aS.AssetID
aK.EmoteModule=aS
aK.EmoteMusicId=type(aS.SFX)=="table"and aS.SFX[1]or aS.SFX

aK.EmoteMusicLooped=false
pcall(function()
aK.EmoteMusicLooped=aS.SFXProperties.Looped
end)
break
end
end
end
}




o.EmotePropKeep={
Humanoid=true,Animator=true,Motor6D=true,Weld=true,WeldConstraint=true,
Bone=true,Script=true,LocalScript=true,ModuleScript=true,Tool=true,
Accessory=true,ForceField=true,BodyColors=true,Shirt=true,Pants=true,
CharacterMesh=true,HumanoidDescription=true,Attachment=true,
SpecialMesh=true,Decal=true,SurfaceAppearance=true,MeshPart=true,
}

o.EmoteSkinPartNames={
Head=true,Torso=true,UpperTorso=true,LowerTorso=true,
LeftArm=true,RightArm=true,LeftLeg=true,RightLeg=true,
LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,
RightUpperArm=true,RightLowerArm=true,RightHand=true,
LeftUpperLeg=true,LeftLowerLeg=true,LeftFoot=true,
RightUpperLeg=true,RightLowerLeg=true,RightFoot=true,
HumanoidRootPart=true,Handle=true,
}


function o.canRemoveEmoteProp(aP)
if o.EmotePropKeep[aP.ClassName]then return false end
if aP:IsA"BasePart"or aP:IsA"Player"then return false end
if aP:FindFirstAncestorWhichIsA"BasePart"then return false end
if aP:FindFirstAncestorOfClass"Accessory"then return false end

local aQ=r.Character
if aQ and(aP==aQ or aP:IsAncestorOf(aQ))then return false end
for aR,aS in ipairs(aP:GetDescendants())do
if aS:IsA"Humanoid"or aS:IsA"Player"then return false end
end


if aP.Name=="PlayerEmoteVFX"or aP:FindFirstChild"AuraAttachedToHRP"then
return true
end

local aR=0
for aS,aT in ipairs(aP:GetDescendants())do
if aT:IsA"Humanoid"or aT:IsA"Player"then return false end
if aT:IsA"BasePart"then
aR+=1

if o.EmoteSkinPartNames[aT.Name]then return false end
if aT.Name=="Handle"then return false end
end
if aQ and aT==aQ then return false end
end

if aR>=6 then return false end
return true
end



local function cleanupEmoteProps()
if not aK.EmotePropsActive then return end
aK.EmotePropsActive=false

local aP=aK.EmoteModule
if aP then
if type(aP.DestroyedServer)=="function"then
task.spawn(function()pcall(aP.DestroyedServer,r)end)
elseif type(aP.Destroyed)=="function"then
task.spawn(function()pcall(aP.Destroyed,r)end)
end
end

local aQ=aK.EmoteBaseline
local aR=aK.EmoteBaselineCharacter
aK.EmoteBaseline=nil
aK.EmoteBaselineCharacter=nil
if not aQ then return end

task.delay(0.3,function()
local aS=r.Character
if not aS or aR~=aS then return end
for aT,aU in ipairs(aS:GetDescendants())do
if not aQ[aU]and aU.Parent and o.canRemoveEmoteProp(aU)then
pcall(function()aU:Destroy()end)
end
end
end)
end

local function startEmoteProps()
local aP=aK.EmoteModule
if not aP then return end
aK.EmotePropsActive=true

local aQ=r.Character
if aQ then
local aR=setmetatable({},{__mode="k"})
for aS,aT in ipairs(aQ:GetDescendants())do
aR[aT]=true
end
aK.EmoteBaseline=aR
aK.EmoteBaselineCharacter=aQ
end

if type(aP.CreatedServer)=="function"then
task.spawn(function()pcall(aP.CreatedServer,r)end)
elseif type(aP.Created)=="function"then
local aR=task.spawn(function()pcall(aP.Created,r)end)

task.delay(2,function()
if type(aR)=="thread"and coroutine.status(aR)=="suspended"then
pcall(task.cancel,aR)
end
end)
end
end

local function stopEmoteProps()
cleanupEmoteProps()
end

local function playEmoteAnimation()
aK.EmoteMusicObj=Instance.new"Sound"
if aK.EmoteMusicId then
aK.EmoteMusicObj.SoundId=aK.EmoteMusicId
aK.EmoteMusicObj.Parent=workspace:FindFirstChild"Sounds"or workspace
aK.EmoteMusicObj.Looped=aK.EmoteMusicLooped
end

local aP=r.Character or r.CharacterAdded:Wait()
local aQ=aP:WaitForChild"Humanoid"
local aR=aQ:WaitForChild"Animator"

local aS=Instance.new"Animation"
aS.AnimationId=C.Animid

if aK.EmoteTrack then
aK.EmoteTrack:Stop()
aK.EmoteTrack:Destroy()
end

if aK.EmoteMusicId then
aK.EmoteMusicObj:Play()
end

local aT=aR:LoadAnimation(aS)
aK.EmoteTrack=aT
aT:Play()
startEmoteProps()

if aK.EmoteStopConnection then aK.EmoteStopConnection:Disconnect()end
aK.EmoteStopConnection=aT.Stopped:Connect(function()
cleanupEmoteProps()
end)
end

local function stopEmoteAnimation()
if aK.EmoteStopConnection then
aK.EmoteStopConnection:Disconnect()
aK.EmoteStopConnection=nil
end
stopEmoteProps()
if aK.EmoteTrack then
if aK.EmoteMusicObj then
aK.EmoteMusicObj:Stop()
aK.EmoteMusicObj:Destroy()
aK.EmoteMusicObj=nil
end
aK.EmoteTrack:Stop()
aK.EmoteTrack:Destroy()
aK.EmoteTrack=nil
end
end

local aP=aJ:AddToggle{
Name='Play/Stop animation',
Description='Plays the selected emote with its props',
Callback=function(aP)
if aP then
playEmoteAnimation()
else
stopEmoteAnimation()
end
end
}

aJ:AddKeybind{
Name="Play/Stop animation",
Callback=function()
aP:Toggle()
end
}



aJ:AddToggle{
Name="Mobile animation button",
Description="On-screen play button",
Callback=function(aQ)
if aQ then
createMobileButton{
name="ToggleAnimButton",
text=aK.EmoteTrack and"Stop Anim"or"Play Anim",
size=UDim2.new(0,100,0,45),
position=UDim2.new(0.6,0,0.4,0),
backgroundColor3=aK.EmoteTrack and Color3.fromRGB(170,0,0)or Color3.fromRGB(0,170,0),

onClick=function(aR)
if aK.EmoteTrack then
stopEmoteAnimation()
aR.Text="Play Anim"
aR.BackgroundColor3=Color3.fromRGB(0,170,0)
if aP and aP.Set then aP:Set(false)end
else
playEmoteAnimation()
aR.Text="Stop Anim"
aR.BackgroundColor3=Color3.fromRGB(170,0,0)
if aP and aP.Set then aP:Set(true)end
end
end,
}
else
removeMobileButton"ToggleAnimButton"
end
end
}

local aQ

function JorkinIn(aR)
if aR then
local aS=Instance.new"Animation"aS.AnimationId="rbxassetid://72042024"
aQ=r.Character.Humanoid.Animator:LoadAnimation(aS)
aQ.Looped=true
aQ:Play()
elseif aQ then
aQ:Stop()
end
end

aJ:AddToggle{
Name='Jerking',
Callback=JorkinIn
}

aJ:AddSection"Killers Anim"

local aR

local function getKillerList()
local aS={}
pcall(function()
for aT,aU in ipairs(aL:GetChildren())do
if aU:FindFirstChild"Config"then
table.insert(aS,aU.Name)
end
end
end)
return aS
end

local function getActiveKillerConfig()
if not C.SelectedKiller then return nil end

local aS=aL:FindFirstChild(C.SelectedKiller)

local aT=C.SelectedSkin
if aT and aT~="Default"and aM then
local aU=aM:FindFirstChild(C.SelectedKiller)
if aU and aU:FindFirstChild(aT)then
aS=aU[aT]
end
end

if not aS or not aS:FindFirstChild"Config"then return nil end

local aU,aV=pcall(require,aS.Config)
return aU and type(aV)=="table"and aV or nil
end

local function loadAnim(aS,aT)
if not aS or not aT then return nil end
local aU=Instance.new"Animation"
aU.AnimationId=aT
local aV=aS:LoadAnimation(aU)
pcall(function()aV.Priority=Enum.AnimationPriority.Movement end)
aV.Looped=true
return aV
end

local function chooseAnimKey(aS,aT)
local aU=aS.Parent
local aV=aU:FindFirstChild"HumanoidRootPart"
local aW=aV and aV.Velocity.Magnitude or 0

local aX=aS.PlatformStand
if aU:FindFirstChild"Stunned"then
aX=aX or aU.Stunned.Value
end
if aX and aT.Animations and aT.Animations.Stunned then
return"Stunned"
end

local aY=aS.Health/aS.MaxHealth<=0.5
local aZ=1.5
local a_=aT.SprintSpeed or(aS.WalkSpeed*1.8)

if aW<aZ then
return aY and"InjuredIdle"or"Idle"
end
if aW>=a_*0.75 then
return aY and"InjuredRun"or"Run"
end

return aY and"InjuredWalk"or"Walk"
end

local function unloadKillerAnimations()
if aK.ActiveTrack then pcall(function()aK.ActiveTrack:Stop()end)end
for aS,aT in pairs(aK.LoadedAnims)do
pcall(function()aT:Stop()end)
end
aK.LoadedAnims={}
aK.LastKey=nil

if aK.AnimUpdateConn then
aK.AnimUpdateConn:Disconnect()
aK.AnimUpdateConn=nil
end
end

local function prepareAnimations(aS,aT)
unloadKillerAnimations()

aK.Animator=aT:FindFirstChild"Animator"or Instance.new("Animator",aT)
if not aS.Animations then return end

for aU,aV in pairs(aS.Animations)do
if typeof(aV)=="string"then
aK.LoadedAnims[aU]=loadAnim(aK.Animator,aV)
elseif aU=="Stunned"and typeof(aV)=="table"and aV.Loop then
aK.LoadedAnims.StunnedLoop=loadAnim(aK.Animator,aV.Loop)
end
end
end

local function playKillerAnim(aS)
if aS==aK.LastKey then return end
if aK.ActiveTrack then pcall(function()aK.ActiveTrack:Stop()end)end

if aS=="Stunned"then
if aK.LoadedAnims.StunnedLoop then
aK.ActiveTrack=aK.LoadedAnims.StunnedLoop
aK.ActiveTrack:Play()
aK.LastKey=aS
end
return
end

if aK.LoadedAnims[aS]then
aK.ActiveTrack=aK.LoadedAnims[aS]
aK.ActiveTrack:Play()
aK.LastKey=aS
end
end

local function applyKillerAnimations()
unloadKillerAnimations()

if not C.UseKillerAnimations then return end
local aS=getActiveKillerConfig()
if not aS then return end

local aT=r.Character or r.CharacterAdded:Wait()
local aU=aT:WaitForChild"Humanoid"

prepareAnimations(aS,aU)

aK.AnimUpdateConn=f.RenderStepped:Connect(function()

if not C.UseKillerAnimations or aU.Health<=0 then return end
playKillerAnim(chooseAnimKey(aU,aS))
end)
end

local function stopKillerSounds()
for aS,aT in ipairs(aK.PlayingSounds)do
pcall(function()aT:Stop();aT:Destroy()end)
end
aK.PlayingSounds={}
end

local function applyKillerSounds()
stopKillerSounds()
if not C.UseKillerSounds then return end

local aS=getActiveKillerConfig()
if not aS or not aS.Sounds then return end

for aT,aU in pairs(aS.Sounds)do
if typeof(aU)=="string"then
local aV=Instance.new"Sound"
aV.Parent=r:WaitForChild"PlayerGui"
aV.SoundId=aU
aV.Volume=1
aV:Play()
table.insert(aK.PlayingSounds,aV)
end
end
end

local function playAttackAnimation()
if not C.SelectedKiller or not C.UseKillerAnimations then return end

local aS=getActiveKillerConfig()
if not aS or not aS.Animations then return end

local aT=aS.Animations.Attack or aS.Animations.Slash or aS.Animations.Stab
if not aT then return end

local aU=r.Character
if not aU then return end

local aV=aU:FindFirstChild"Humanoid"
if not aV then return end

local aW=aV:FindFirstChild"Animator"or Instance.new("Animator",aV)

if aK.AttackTrack then
aK.AttackTrack:Stop()
aK.AttackTrack=nil
end

local aX=Instance.new"Animation"
aX.AnimationId=type(aT)=="table"and aT[1]or aT

aK.AttackTrack=aW:LoadAnimation(aX)
if aK.AttackTrack then
aK.AttackTrack.Priority=Enum.AnimationPriority.Action
aK.AttackTrack:Play()

local aY=aK.AttackTrack.Length
task.spawn(function()
task.wait(aY>0 and aY or 1)
if aK.AttackTrack then
aK.AttackTrack:Stop()
aK.AttackTrack=nil
end
end)
end
end

local function createMobileAttackButton()
if aK.MobileAttackCreated then return end

local aS=createMobileButton{
name="MobileAttack",
text="ATTACK",
position=UDim2.new(0.2,0,0.5,0),
backgroundColor3=Color3.fromRGB(200,0,0),
borderColor3=Color3.fromRGB(255,255,255),
mobileOnly=true,
onClick=function()
playAttackAnimation()
end,
onClose=function()
aK.MobileAttackCreated=false
aK.MobileAttackBtn=nil
aK.MobileAttackClose=nil
C.MobileAttackButtonEnabled=false
end
}

if aS then
aK.MobileAttackGui=aS.gui
aK.MobileAttackBtn=aS.button
aK.MobileAttackClose=aS.closeButton
aK.MobileAttackCreated=true
end
end

aJ:AddButton{
Name="Load Killer Animations",
DestroyOnClick=true,
Callback=function()

aJ:AddDropdown{
Name="Select Killer",
Options=getKillerList(),
Callback=function(aS)
C.SelectedKiller=aS
C.SelectedSkin="Default"

local aT={"Default"}
if aM then
local aU=aM:FindFirstChild(aS)
if aU then
for aV,aW in ipairs(aU:GetChildren())do
if aW:FindFirstChild"Config"then
local aX,aY=pcall(require,aW.Config)
if aX and type(aY)=="table"and aY.Animations then
table.insert(aT,aW.Name)
end
end
end
end
end

if aR then
aR:UpdateOptions(aT)
aR:Set"Default"
end

if C.UseKillerAnimations then applyKillerAnimations()end
if C.UseKillerSounds then applyKillerSounds()end
end
}

aR=aJ:AddDropdown{
Name="Select Skin",
Options={"Default"},
Default="Default",
Callback=function(aS)
C.SelectedSkin=aS
if C.UseKillerAnimations then applyKillerAnimations()end
if C.UseKillerSounds then applyKillerSounds()end
end
}

aJ:AddToggle{
Name="Replace Animations",
Callback=function(aS)
C.UseKillerAnimations=aS
if aS then
applyKillerAnimations()
else
unloadKillerAnimations()
end
end
}

aJ:AddToggle{
Name="Replace Sounds",
Callback=function(aS)
C.UseKillerSounds=aS
if aS then
applyKillerSounds()
else
stopKillerSounds()
end
end
}

aJ:AddKeybind{
Name="Hit animation",
Default=Enum.KeyCode.Q,
Callback=function()
playAttackAnimation()
end
}

aJ:AddToggle{
Name="Mobile attack button",
Callback=function(aS)
C.MobileAttackButtonEnabled=aS
if aS then
if k.TouchEnabled then
createMobileAttackButton()
else
C.MobileAttackButtonEnabled=false
end
else
removeMobileButton"MobileAttack"
aK.MobileAttackCreated=false
end
end
}

end
}
end

local aK=ay:AddTab('Music','Music')

do
local aL=0.4
local aM=workspace:FindFirstChild"Themes"

local function Normalize(aN)
return tostring(aN):match"%d+"or""
end

local aN={
LMS={
["Destroy Die Of Death"]={File="Destroy Die Of Death.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Destroy%20Die%20Of%20Death.mp3"},
["PLEAD (c00lkidd vs 007n7)"]={File="PLEAD (c00lkidd vs 007n7).mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/PLEAD%20(c00lkidd%20vs%20007n7).mp3"},
["DEAD RINGER (Guest 666 vs Noob)"]={File="DEAD RINGER (Guest 666 vs Noob).mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/DEAD%20RINGER%20(Guest%20666%20vs%20Noob).mp3"},
["You And I ( John Doe Vs Jane Doe)"]={File="You And I ( John Doe Vs Jane Doe).mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/You%20And%20I%20(%20John%20Doe%20Vs%20Jane%20Doe).mp3"}
},
InGame={zxc3=
{File="zxc3.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/zxc3.mp3"},
["Pixel Galaxy"]={File="Pixel Galaxy.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Pixel%20Galaxy.mp3"},c418=
{File="c418.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/c418.mp3"}
},
Lobby={
["Monkeys Spinning Monkeys"]={File="Monkeys Spinning Monkeys.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Monkeys%20Spinning%20Monkeys.mp3"},
["Wii Shop"]={File="Wii Shop.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Wii%20Shop.mp3"},
["confess your love"]={File="confess your love.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/confess%20your%20love.mp3"}
},
Chase={
["1X1X1X1 INFERNUM CHASE THEME"]={File="1X1X1X1 INFERNUM CHASE THEME.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/1X1X1X1%20INFERNUM%20CHASE%20THEME.mp3"},
["Champion 1x1"]={File="Champion 1x1.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/Champion%201x1.mp3"},
["ONE EGG"]={File="ONE EGG.mp3",Url="https://raw.githubusercontent.com/zxcursedsocute/music/refs/heads/main/Music/ONE%20EGG.mp3"}
}
}

local aO={
LMS={Enabled=false,Mode="PLEAD (c00lkidd vs 007n7)"},
InGame={Enabled=false,Mode="zxc3"},
Lobby={Enabled=false,Mode="Monkeys Spinning Monkeys"},
Chase={Enabled=false,Mode="1X1X1X1 INFERNUM CHASE THEME"}
}


local aP={LMS=0,InGame=0,Lobby=0,Chase=0}


local aQ="ForsakenCustomTracks.json"
local aR={LMS={},InGame={},Lobby={},Chase={}}

local function SaveUserTracks()
pcall(function()writefile(aQ,g:JSONEncode(aR))end)
end

local function LoadUserTracks()
if isfile(aQ)then
local aS,aT=pcall(function()return g:JSONDecode(readfile(aQ))end)
if aS and type(aT)=="table"then
for aU,aV in pairs(aT)do
if aR[aU]then
for aW,aX in pairs(aV)do aR[aU][aW]=aX end
end
end
end
end
end
LoadUserTracks()

local aS={}


local function Notif(aT,aU,aV,aW)
if aV~="Error"and aV~="Warn"and aV~="Notification"then
aV="Notification"
end

pcall(function()
if typeof(E)~="nil"and E.Notification then
E:Notification{
Name=aT,
Title=aT,
Description=aU,
Content=aU,
Type=aV,
Duration=aW or 3
}
end
end)

task.wait(0.05)
end

local function UrlEncode(aT)
if aT then
aT=string.gsub(aT,"\n","\r\n")
aT=string.gsub(aT,"([^%w %-%_%.%~])",function(aU)
return string.format("%%%02X",string.byte(aU))
end)
aT=string.gsub(aT," ","+")
end
return aT
end

local function SimpleHash(aT)
local aU=5381
for aV=1,#aT do
aU=((aU*33)+string.byte(aT,aV))%2147483647
end
return string.format("%x",aU)
end

local function ExtractYouTubeID(aT)
if not aT then return nil end
local aU=aT:match"v=([%w-_]+)"
if not aU then aU=aT:match"youtu%.be/([%w-_]+)"end
if not aU then aU=aT:match"shorts/([%w-_]+)"end
return aU
end

local function FindExistingUserTrack(aT,aU,aV)
local aW=ExtractYouTubeID(aU)
for aX,aY in pairs(aR[aT])do
if aU~=""and aY.Url==aU then
return aX,aY
end
if aV~=""and aY.File==aV then
return aX,aY
end
if aW and aY.Url then
local aZ=ExtractYouTubeID(aY.Url)
if aZ and aZ==aW then
return aX,aY
end
end
end
return nil,nil
end

local function GetCleanTrackName(aT,aU)

if aU and aU~=""and not aU:find"^https?://"and not aU:find"^www%."then
aU=aU:gsub("%s*%-?%s*Single%s*by.*$",""):gsub("%s*%|%s*Spotify.*$","")
if#aU>30 then
return aU:sub(1,27).."..."
end
return aU
end

if aT:find"soundcloud%.com"then
local aV=aT:gsub("%?.*$",""):gsub("/+$","")
local aW=aV:match"([^/]+)$"or"SoundCloud Track"
aW=aW:gsub("%-"," "):gsub("%%20"," ")
if#aW>25 then
aW=aW:sub(1,22).."..."
end
return"SC: "..aW
end

if aT:find"spotify%.com"then
local aV=aT:match"track/([%w]+)"or"Track"
return"Spotify: "..aV:sub(1,10)
end

if aT:find"http"then
local aV=ExtractYouTubeID(aT)
if aV then
return"YT: "..aV
end
return"Custom Track "..tostring(math.random(100,999))
end

return aT:gsub("%.mp3$",""):gsub("%.ogg$","")
end

local function SafeGetAsset(aT)
if not isfile(aT)then return nil end
return(getcustomasset or getsynasset)(aT)
end

local function EnsureFileExists(aT,aU,aV,aW)
local aX=n or http_request or(syn and syn.request)
local aY=aU and(aU:find"youtube%.com"or aU:find"youtu%.be")
local aZ=aU and aU:find"soundcloud%.com"
local a_=aU and aU:find"spotify%.com"

local a0
local a1

if aY then
a0=ExtractYouTubeID(aU)
if a0 then
aT="yt_audio_"..a0 ..".mp3"
else
aT="yt_audio_unknown_"..tostring(math.random(1000,9999))..".mp3"
end
elseif aZ then
aT="sc_audio_"..SimpleHash(aU)..".mp3"
elseif a_ then
aT="sp_audio_"..SimpleHash(aU)..".mp3"
elseif(not aT or aT=="")and(aU and aU:find"http")then
aT="custom_audio_"..SimpleHash(aU)..".mp3"
end

if not aT or aT==""then return false,nil,nil end

while aS[aT]do
if aV and aW and aP[aV]~=aW then return false,nil,nil end
task.wait(0.1)
end

if isfile(aT)and readfile(aT):len()<100 then
pcall(function()delfile(aT)end)
end

if not isfile(aT)then
aS[aT]=true

if aY or aZ or a_ then
Notif("Downloading Track","Downloading track, please wait...","Notification",3)

local a2="https://p.savenow.to/api/v2/download?format=mp3&url="..UrlEncode(aU)
local a3={referer=
"https://en.loader.to/",origin=
"https://en.loader.to/",
["user-agent"]="Mozilla/5.0 (Windows NT 10.0; Win64; x64)"
}

local a4,a5=pcall(function()return aX{Url=a2,Method="GET",Headers=a3}end)

if a4 and a5 and a5.StatusCode==200 then
local a6=g:JSONDecode(a5.Body)
if a6.title then a1=a6.title end
if a6.info and a6.info.title then a1=a6.info.title end

local a7=a6.progress_url

if a7 then
if a7:sub(1,2)=="//"then a7="https:"..a7
elseif a7:sub(1,1)=="/"then a7="https://p.savenow.to"..a7 end

local a8
local ba=0
local bb=os.clock()
local bc=120
local bd=0

while bd<bc do
bd=bd+1

if aV and aW and aP[aV]~=aW then
aS[aT]=nil
return false,nil,nil
end

local be,bf=pcall(function()return aX{Url=a7,Method="GET",Headers=a3}end)
if be and bf.StatusCode==200 then
local bg=g:JSONDecode(bf.Body)
if bg.title and bg.title~=""then a1=bg.title end

if bg.error or bg.text=="Error"or bg.text=="Failed"then
Notif("Error","Audio conversion error on server.","Error")
break
end

if bg.download_url and bg.download_url~=""then
a8=bg.download_url
break
end

local bh=bg.progress or ba
if bh then
local bi=math.floor(bh/10)
ba=bh

if os.clock()-bb>=10 then
bb=os.clock()
Notif("Downloading Track","Converting audio: "..tostring(bi).."%","Notification",2)
end

if bh>=1000 and(not bg.download_url or bg.download_url=="")then
Notif("Error","Server provided no download link (service may be unsupported).","Error")
break
end
end
end
task.wait(1.5)
end

if a8 then
if aV and aW and aP[aV]~=aW then
aS[aT]=nil
return false,nil,nil
end

Notif("Downloading Track","Saving MP3 file...","Notification",2)
local be,bf=pcall(function()return aX{Url=a8,Method="GET"}end)
if be and bf.StatusCode==200 then
writefile(aT,bf.Body)
end
end
else
Notif("Error","API response error.","Error")
end
else
Notif("Error","Failed to connect to Downloader API.","Error")
end

elseif aU and aU:find"http"then
Notif("Downloading Track","Downloading direct MP3...","Notification",2)
local a2,a3=pcall(function()return aX{Url=aU,Method="GET"}end)
if a2 and a3 and a3.StatusCode==200 then
writefile(aT,a3.Body)
end
end

aS[aT]=nil
end

return isfile(aT),aT,a1
end

local function GetCategoryOfSound(aT,aU)
local aV=aT.Name
if aV=="MapAmbience"then return"InGame"end
if aV=="LastSurvivor"then return"LMS"end
if aV=="lobby"or aV=="oldLobby"or aV=="oldOutsideLobby"
or aV=="deathLobby"or aV=="spectreOutside"then return"Lobby"end

local aW=Normalize(aU or aT.SoundId)
if I.ChaseSounds[aW]then return"Chase"end

return nil
end

local function UpdateSound(aT,aU)
if not aT or not aT:IsA"Sound"then return end

if not aT:GetAttribute"OriginalSoundId"then
local aV=aT.SoundId
if aV~=""and not aV:find"rbxasset://"then
aT:SetAttribute("OriginalSoundId",aV)
end
end

if not aT:GetAttribute"OriginalVolume"then
aT:SetAttribute("OriginalVolume",aT.Volume)
end

if not aT:GetAttribute"GameVolume"then
aT:SetAttribute("GameVolume",aT.Volume)
end

local aV=aT:GetAttribute"OriginalSoundId"
if not aV then return end

local aW=GetCategoryOfSound(aT,aV)
if not aW then return end

local aX=aO[aW]
local aY=aX.Enabled

if aY then
local aZ=""
local a_=""

local a0=aN[aW][aX.Mode]or aR[aW][aX.Mode]
if a0 then
aZ=a0.File
a_=a0.Url
end

local a1,a2=EnsureFileExists(aZ,a_,aW,aP[aW])

if a1 and a2 then
local a3=SafeGetAsset(a2)
if a3 and(aT.SoundId~=a3 or aU)then
local a4=aT.Playing
local a5=aT:GetAttribute"GameVolume"

aT.SoundId=a3
aT:SetAttribute("IsCustom",true)
aT:SetAttribute("CurrentAsset",a3)

aT.TimePosition=0
if a4 then aT:Play()end

if a5>0 then
aT:SetAttribute("IsUpdatingVolume",true)
aT.Volume=aL
aT:SetAttribute("IsUpdatingVolume",false)
else
aT:SetAttribute("IsUpdatingVolume",true)
aT.Volume=0
aT:SetAttribute("IsUpdatingVolume",false)
end

if not aT:GetAttribute"VolumeHooked"then
aT:SetAttribute("VolumeHooked",true)
aT:GetPropertyChangedSignal"Volume":Connect(function()
if aT:GetAttribute"IsUpdatingVolume"then return end

local a6=aT.Volume
aT:SetAttribute("GameVolume",a6)

if aT:GetAttribute"IsCustom"then
if a6>0 then
aT:SetAttribute("IsUpdatingVolume",true)
aT.Volume=aL
aT:SetAttribute("IsUpdatingVolume",false)
end
end
end)
end
end
else
aY=false
end
end

if not aY and aT:GetAttribute"IsCustom"then
local aZ=aT.Playing
aT.SoundId=aV
aT:SetAttribute("IsCustom",false)

local a_=aT:GetAttribute"GameVolume"

aT:SetAttribute("IsUpdatingVolume",true)
if a_>0 then
aT.Volume=aT:GetAttribute"OriginalVolume"or 1
else
aT.Volume=0
end
aT:SetAttribute("IsUpdatingVolume",false)

if aZ then
aT:Play()
end
end
end

local function RefreshAll(aT,aU)
if not aM then return end
for aV,aW in ipairs(aM:GetChildren())do
if aU then
local aX=aW:GetAttribute"OriginalSoundId"or aW.SoundId
local aY=GetCategoryOfSound(aW,aX)
if aY==aU then
UpdateSound(aW,aT)
end
else
UpdateSound(aW,aT)
end
end
end

local aT=false
local function StartTracking()
if aT or not aM then return end
aT=true

aM.ChildAdded:Connect(function(aU)
task.wait(0.1)
UpdateSound(aU)
aU:GetPropertyChangedSignal"SoundId":Connect(function()
if aU:GetAttribute"IsCustom"and aU.SoundId~=aU:GetAttribute"CurrentAsset"then
UpdateSound(aU)
end
end)
end)
for aU,aV in ipairs(aM:GetChildren())do
UpdateSound(aV)
aV:GetPropertyChangedSignal"SoundId":Connect(function()
if aV:GetAttribute"IsCustom"and aV.SoundId~=aV:GetAttribute"CurrentAsset"then
UpdateSound(aV)
end
end)
end
end



aK:AddSlider{
Name="Global Custom Volume",
Min=0,Max=1,Default=0.4,Increment=0.05,
Callback=function(aU)
aL=aU
if aM then
for aV,aW in ipairs(aM:GetChildren())do
if aW:IsA"Sound"and aW:GetAttribute"IsCustom"then
local aX=aW:GetAttribute"GameVolume"
if aX==nil then aX=aW.Volume end

if aX>0 then
aW:SetAttribute("IsUpdatingVolume",true)
aW.Volume=aU
aW:SetAttribute("IsUpdatingVolume",false)
end
end
end
end
end
}

local aU={}

local aV={
{ID="LMS",Name="LMS"},
{ID="InGame",Name="Map"},
{ID="Chase",Name="Chase"},
{ID="Lobby",Name="Lobby"}
}

for aW,aX in ipairs(aV)do
aK:AddSection(aX.Name)

aK:AddToggle{
Name="Enable "..aX.Name.." Replacement",
Callback=function(aY)
aO[aX.ID].Enabled=aY
if aY then StartTracking()end
RefreshAll(true,aX.ID)
end
}

local function GetCatOptions()
local aY={}
local aZ=false

for a_,a0 in pairs(aR[aX.ID])do
table.insert(aY,a_)
aZ=true
end

if aZ then
table.insert(aY,"───────────────")
end

for a_,a0 in pairs(aN[aX.ID])do
table.insert(aY,a_)
end

return aY
end

local aY=aK:AddDropdown{
Name="Select "..aX.Name.." Track",
Options=GetCatOptions(),
Callback=function(aY)
if aY=="───────────────"or aY:find"^─"then return end
aP[aX.ID]=aP[aX.ID]+1
aO[aX.ID].Mode=aY
RefreshAll(true,aX.ID)
end
}
aU[aX.ID]=aY


aK:AddButton{
Name="Delete Selected Track ("..aX.Name..")",
Callback=function()
local aZ=aO[aX.ID].Mode
local a_=aR[aX.ID][aZ]

if a_ then
aP[aX.ID]=aP[aX.ID]+1

pcall(function()
if isfile(a_.File)then
delfile(a_.File)
end
end)

aR[aX.ID][aZ]=nil
SaveUserTracks()

local a0=next(aN[aX.ID])
aO[aX.ID].Mode=a0

if aU[aX.ID]then
aU[aX.ID]:UpdateOptions(GetCatOptions(),a0)
end
RefreshAll(true,aX.ID)

Notif("Track Deleted","Successfully deleted: "..aZ,"Notification")
else
Notif("Cannot Delete","Default tracks cannot be deleted!","Warn")
end
end
}

aK:AddInput{
Name="Download/Add Track",
Description="File Name or URL",
Callback=function(aZ)
aZ=aZ:match"^%s*(.-)%s*$"or""
if aZ==""then return end

if(aZ:find"youtube%.com"or aZ:find"youtu%.be"or aZ:find"soundcloud%.com"or aZ:find"spotify%.com")and not aZ:find"^https?://"then
aZ="https://"..aZ
end

local a_=(aZ:find"http://"~=nil)or(aZ:find"https://"~=nil)
local a0=""
local a1=""

if a_ then
a1=aZ
else
a0=aZ
if not(a0:lower():match"%.mp3$"or a0:lower():match"%.ogg$")then
a0=a0 ..".mp3"
end
end

aP[aX.ID]=aP[aX.ID]+1
local a2=aP[aX.ID]

task.spawn(function()
local a3,a4=FindExistingUserTrack(aX.ID,a1,a0)
if a3 and a4 and isfile(a4.File)and readfile(a4.File):len()>100 then
aO[aX.ID].Mode=a3
if aU[aX.ID]then
aU[aX.ID]:UpdateOptions(GetCatOptions(),a3)
end
RefreshAll(true,aX.ID)
Notif("Already Loaded","Track is already downloaded: "..a3,"Notification")
return
end

local a5,a6,a7=EnsureFileExists(a0,a1,aX.ID,a2)

if aP[aX.ID]~=a2 then return end

if a5 and a6 then
local a8=GetCleanTrackName(aZ,a7)local

ba=FindExistingUserTrack(aX.ID,a1,a6)
if ba and ba~=a8 then
aR[aX.ID][ba]=nil
end

aR[aX.ID][a8]={File=a6,Url=a1}
SaveUserTracks()

if aU[aX.ID]then
aU[aX.ID]:UpdateOptions(GetCatOptions(),a8)
end
aO[aX.ID].Mode=a8
RefreshAll(true,aX.ID)

Notif("Success!","Added track: "..a8,"Notification",4)
else
if a_ then
Notif("Download Error","Failed to download audio.","Error")
else
Notif("File Not Found","File '"..a0 .."' was not found!","Warn")
end
end
end)
end
}
end
end

local aL=ay:AddTab('Teleport','Teleport')
do
aL:AddButton{
Name="Load Teleports",
DestroyOnClick=true,
Callback=function()
loadRemote("https://raw.githubusercontent.com/zxcursedsocute/Fish-It/refs/heads/main/ijaWADO.txt",{aL,c,r,b,u})
end
}
end
local aM=ay:AddTab('UI settings','Settings')
do
loadRemote("https://raw.githubusercontent.com/zxcursedsocute/Forsaken-Script/refs/heads/main/settings3.txt",{aM,E,k})
end


end
