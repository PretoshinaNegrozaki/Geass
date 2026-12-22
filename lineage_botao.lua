-- ============================================
-- BOTÃO FLUTUANTE
-- ============================================
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G

if env.__LP_Btn then pcall(function() env.__LP_Btn:Destroy() end) end

local gui = Instance.new("ScreenGui")
gui.Name = "LP_Btn"
gui.ResetOnSpawn = false
gui.DisplayOrder = 99999
gui.Parent = player:WaitForChild("PlayerGui")
env.__LP_Btn = gui

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 58, 0, 58)
btn.Position = UDim2.new(0, 15, 0, 15)
btn.Text = "▶"
btn.TextSize = 28
btn.Font = Enum.Font.GothamBold
btn.BackgroundColor3 = Color3.fromRGB(28, 32, 42)
btn.TextColor3 = Color3.fromRGB(0, 255, 130)
btn.Parent = gui
Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 255, 130)
stroke.Thickness = 2
stroke.Parent = btn

-- ============================================
-- FUNÇÃO QUE INICIA O LINEAGE (DENTRO DELA VAI O CÓDIGO)
-- ============================================
local function IniciarLineage()
    -- ⬇️⬇️⬇️ COLE O CÓDIGO ORIGINAL DO LINEAGE AQUI ⬇️⬇️⬇️
    -- (os 103 KB do Raw do GitHub)
    local x=(getgenv and getgenv())or _G x.__MUSScriptVersion="2026-10-01.27"local q=x.__LineagePieceNarutoRacePending==true and((tonumber(x.__LineagePieceNarutoRaceOriginPlaceId)~=game.PlaceId or tostring(x.__LineagePieceNarutoRaceOriginJobId or"")~=tostring(game.JobId)))if type(x.__LineagePieceAutoFarmCleanup)=="function"then pcall(x.__LineagePieceAutoFarmCleanup)end x.__LineagePieceAutoFarmCleanup=nil if type(x.__MUSAutoChestCleanup)=="function"then pcall(x.__MUSAutoChestCleanup)end x.__MUSAutoChestCleanup=nil x.__MUSAutoChestEnabled=false x.__MUSAutoChestToken=((tonumber(x.__MUSAutoChestToken)or 0))+1 if type(x.__MUSCursedSealCleanup)=="function"then pcall(x.__MUSCursedSealCleanup)end x.__MUSCursedSealCleanup=nil x.__MUSAutoCursedSealEnabled=false x.__MUSAutoCursedSealToken=((tonumber(x.__MUSAutoCursedSealToken)or 0))+1 if type(x.__MUSShinjukuCleanup)=="function"then pcall(x.__MUSShinjukuCleanup)end x.__MUSShinjukuCleanup=nil x.__MUSAutoShinjukuEnabled=false x.__MUSAutoShinjukuToken=((tonumber(x.__MUSAutoShinjukuToken)or 0))+1 local s=x.__LineagePieceFluentUI if s and type(s.Destroy)=="function"then pcall(function()s:Destroy()end)end if x.Fluent and(x.Fluent~=s and type(x.Fluent.Destroy)=="function")then pcall(function()x.Fluent:Destroy()end)end x.__LineagePieceFluentUI=nil local D=(loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua")))()x.__LineagePieceFluentUI=D local e=(loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua")))()local n=(loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua")))()local X=D:CreateWindow({Title="MUS";SubTitle="Cs Dome";TabWidth=160;Size=UDim2.fromOffset(580,460),Acrylic=true,Theme="Dark",MinimizeKey=Enum.KeyCode.LeftControl})local S={Announcements=X:AddTab({Title="Announcements";Icon="megaphone"});Main=X:AddTab({Title="Main";Icon="home"});Travel=X:AddTab({Title="Travel";Icon="map"}),Inventory=X:AddTab({Title="Inventory";Icon="backpack"}),Boss=X:AddTab({Title="Boss",Icon="crown"}),Questline=X:AddTab({Title="Questline",Icon="scroll"});Skills=X:AddTab({Title="Skills",Icon="wand-2"}),Stats=X:AddTab({Title="Stats",Icon="plus-circle"});Requests=X:AddTab({Title="Request",Icon="message-square"}),Settings=X:AddTab({Title="Settings";Icon="settings"})}local R=D.Options S.Announcements:AddParagraph({Title="What\'s New",Content="MUS update notes and important announcements"})S.Announcements:AddParagraph({Title="Version 2026-10-01.27",Content="\226\128\162 Added Frieren and Pink Elf Soul to the boss list\n\226\128\162 Added difficulty support for Gilgamesh, Kokushibo, and Frieren\n\226\128\162 Difficulty selection now appears only for supported bosses\n\226\128\162 Moved the difficulty button directly below the boss selector\n\226\128\162 Auto Cursed Orb now checks and completes the Talisman quest before farming\n\226\128\162 Fixed completed hidden quests showing 5/5 as unfinished\n\226\128\162 Removed the separate Cursed Orb Quest toggle\n\226\128\162 Converted the interface to English and removed control descriptions\n\226\128\162 Added Auto Chest with dynamic chest detection and safe collection delays\n\226\128\162 Auto Chest enables NoClip while active and restores collision settings when disabled\n\226\128\162 Added adjustable chest flight speed\n\226\128\162 Auto Chest selects the nearest remaining chest dynamically\n\226\128\162 Auto Chest compares the chest distance with the nearest Teleporter distance\n\226\128\162 Auto Chest uses TeleportRequest only when the nearest Teleporter is closer\n\226\128\162 Auto Chest flies directly to the chest when the chest is closer\n\226\128\162 Removed the fixed 10-second chest sweep wait\n\226\128\162 Auto Chest ignores enemies spawned from opened chests\n\226\128\162 Set the default chest flight speed to 150\n\226\128\162 Added an Auto Chest safety note about faster methods causing kicks\n\226\128\162 Added Auto Cursed Seal for Questline 180\n\226\128\162 Auto Cursed Seal chooses Combat or Katana from the higher stat and farms Hollow x5\n\226\128\162 Auto Cursed Seal continues through Sorcerer Student and summons Gojo, Sukuna, and Yuji\n\226\128\162 Auto Cursed Seal checks missing Gems and Cursed Orbs before summoning\n\226\128\162 Fixed material farming so it does not replace the active Cursed Seal quest\n\226\128\162 Cursed Orb is now counted directly from the player inventory\n\226\128\162 Cursed Orb quest collection now flies after the initial quest interaction\n\226\128\162 Fixed StorageFrame item-count detection and quest resume state\n\226\128\162 Added a singleton cleanup to prevent duplicate Cursed Seal workers\n\226\128\162 Auto Cursed Seal now attacks any already-spawned supported boss before summoning\n\226\128\162 Auto Cursed Seal reuses the existing Auto Cursed Orb farming loop when Orbs are needed\n\226\128\162 Auto Cursed Seal now continues into Shinjuku Showdown automatically\n\226\128\162 The Shinjuku step checks and farms missing Infinity Essence, Cursed Orbs, and Gems\n\226\128\162 Material farming now checks all owned styles and weapons for the strongest option\n\226\128\162 Gojo Shinjuku now starts with the strongest owned tool and switches to the quest tool at 10% HP\n\226\128\162 Auto Haki is now enabled and rechecked automatically while the script is running\n\226\128\162 Auto Skill now uses RE/SkillRemote with Z, X, C, V, and R\n\226\128\162 Auto Skill now fires only while a live farming target exists\n\226\128\162 Main boss fights restore the original quest-compatible Combat or Katana tool"})S.Announcements:AddParagraph({Title="Usage Notes";Content="Enable only the farming feature you want to use. Send feature requests from the Request tab."})local B=game:GetService("Players")local c=B.LocalPlayer local function I()if c:GetAttribute("Auto_Haki")==true then return true end local x=c:FindFirstChildOfClass("PlayerGui")local q=x and x:FindFirstChild("ScreenGui")local s=q and q:FindFirstChild("HUD")local D=s and s:FindFirstChild("SettingFrame")local e=D and D:FindFirstChild("Main")local n=e and e:FindFirstChild("ScrollingFrame")local X=n and n:FindFirstChild("AutoHaki")local S=X and X:FindFirstChild("set")if S and S:IsA("GuiButton")then pcall(function()S:Activate()end)task.wait(.15)end return c:GetAttribute("Auto_Haki")==true end task.spawn(function()while not D.Unloaded do I()task.wait(2)end end)do local q="2026-09-30.18"if x.__MUSFirstRunAnnouncementVersion~=q then local s=c:FindFirstChildOfClass("PlayerGui")or c:WaitForChild("PlayerGui",10)if s then local D=s:FindFirstChild("MUSFirstRunAnnouncement")if D then D:Destroy()end x.__MUSFirstRunAnnouncementShown=true x.__MUSFirstRunAnnouncementVersion=q local e=Instance.new("ScreenGui")e.Name="MUSFirstRunAnnouncement"e.IgnoreGuiInset=true e.ResetOnSpawn=false e.DisplayOrder=100000 local n=Instance.new("Frame")n.Name="Backdrop"n.Size=UDim2.fromScale(1,1)n.BackgroundColor3=Color3.fromRGB(5,8,14)n.BackgroundTransparency=.18 n.BorderSizePixel=0 n.Parent=e local X=Instance.new("Frame")X.Name="AnnouncementPanel"X.AnchorPoint=Vector2.new(.5,.5)X.Position=UDim2.fromScale(.5,.5)X.Size=UDim2.fromScale(.78,.34)X.BackgroundColor3=Color3.fromRGB(24,28,38)X.BorderSizePixel=0 X.Parent=n local S=Instance.new("UICorner")S.CornerRadius=UDim.new(0,16)S.Parent=X local R=Instance.new("UIStroke")R.Color=Color3.fromRGB(80,190,255)R.Thickness=2 R.Transparency=.15 R.Parent=X local B=Instance.new("TextLabel")B.Name="Title"B.BackgroundTransparency=1 B.Position=UDim2.fromScale(.06,.13)B.Size=UDim2.fromScale(.88,.28)B.Font=Enum.Font.GothamBlack B.Text="PLEASE REQUEST FEATURES TOO!"B.TextColor3=Color3.fromRGB(255,255,255)B.TextScaled=true B.TextWrapped=true B.Parent=X local c=Instance.new("TextLabel")c.Name="Message"c.BackgroundTransparency=1 c.Position=UDim2.fromScale(.06,.43)c.Size=UDim2.fromScale(.88,.22)c.Font=Enum.Font.GothamBold c.Text="I DON\'T KNOW WHAT TO ADD NEXT."c.TextColor3=Color3.fromRGB(105,205,255)c.TextScaled=true c.TextWrapped=true c.Parent=X local I=Instance.new("TextLabel")I.Name="Hint"I.BackgroundTransparency=1 I.Position=UDim2.fromScale(.06,.72)I.Size=UDim2.fromScale(.88,.12)I.Font=Enum.Font.Gotham I.Text="SEND YOUR IDEAS IN THE REQUEST TAB"I.TextColor3=Color3.fromRGB(205,210,220)I.TextScaled=true I.TextWrapped=true I.Parent=X e.Parent=s x.__MUSFirstRunAnnouncementGui=e task.delay(10,function()if e and e.Parent then e:Destroy()end if x.__MUSFirstRunAnnouncementGui==e then x.__MUSFirstRunAnnouncementGui=nil end end)end end end local z="https://gkclbcxfmhiuhidelnxz.supabase.co/functions/v1/script-log-ingest"local t="e42079dd0f2b43c690fcbc5558fb9577bc2885a6f2e54c2ebf97598c56354eb0"local w=false local O=false local f local A="https://gkclbcxfmhiuhidelnxz.supabase.co/functions/v1/script-request-submit"local v="7f82d1bba9264c1ba939cf5d64bdc241497f84955350478096f901a594a86b8f644c616919474972a0bd155525c663875486a9099bc94a448faeb881aaf48af4"local M local h=""function GetUsageLogRequest()if type(request)=="function"then return request end if type(http_request)=="function"then return http_request end if syn and type(syn.request)=="function"then return syn.request end return nil end function SendUsageLog()if not w or O then return false end local x=GetUsageLogRequest()if not x then return false end local q=game:GetService("HttpService")local s={Event="script_run",Username=c.Name,UserId=c.UserId,DisplayName=c.DisplayName;PlaceId=game.PlaceId;JobId=game.JobId;ScriptVersion="2026-09-30.18";Metadata={source="lineage-piece-main-script";consent=true}}local D,e=pcall(function()return x({Url=z,Method="POST",Headers={["Content-Type"]="application/json";Authorization="Bearer "..t},Body=q:JSONEncode(s)})end)if not D then return false end local n=e and((e.StatusCode or e.Status or e.status_code))if n~=nil then local x=tonumber(n)if not x or x<200 or x>=300 then return false end end O=true return true end function SubmitFeatureRequest(x)local q=(tostring(x or"")):match("^%s*(.-)%s*$")if not q or q==""then return false,"Please enter a request before submitting."end if#q>2000 then return false,"Request exceeds 2,000 characters."end local s=GetUsageLogRequest()if not s then return false,"This executor does not support HTTP requests."end local D=game:GetService("HttpService")local e={RequestText=q,Username=c.Name;UserId=c.UserId;DisplayName=c.DisplayName,PlaceId=game.PlaceId;JobId=game.JobId;ScriptVersion="2026-09-30.18",Metadata={source="lineage-piece-main-script"}}local n,X=pcall(function()return s({Url=A;Method="POST",Headers={["Content-Type"]="application/json";Authorization="Bearer "..v},Body=D:JSONEncode(e)})end)if not n then return false,"Request submission failed."end local S=X and((X.StatusCode or X.Status or X.status_code))if S~=nil then local x=tonumber(S)if not x or x<200 or x>=300 then if x==429 then return false,"Too many requests. Please wait."end return false,"The server rejected the request."end end return true,"Request sent to the website."end local T=nil local Z=false local V=0 local g=.3 local W=0 local H local y function GetToolContainers()local x={}local q=c:FindFirstChildOfClass("Backpack")local s=c.Character if q then table.insert(x,q)end if s then table.insert(x,s)end return x end function GetToolNames()local x={}local q={}for s,D in ipairs(GetToolContainers())do for s,D in ipairs(D:GetChildren())do if D:IsA("Tool")and not q[D.Name]then q[D.Name]=true table.insert(x,D.Name)end end end table.sort(x)return x end function FindTool(x)if not x then return nil end for q,s in ipairs(GetToolContainers())do for q,s in ipairs(s:GetChildren())do if s:IsA("Tool")and s.Name==x then return s end end end return nil end function EquipToolByName(x,q)local s=FindTool(x)local e=c.Character local n=e and e:FindFirstChildOfClass("Humanoid")if not s or not n then if q then D:Notify({Title="Auto Equip";Content="No Tool or character Humanoid found";Duration=3})end return false end if s.Parent~=e then n:EquipTool(s)end if q then D:Notify({Title="Auto Equip",Content="Equipped "..(s.Name..".");Duration=3})end return true end function EquipSelectedTool(x)return EquipToolByName(T,x)end function GetEquippedTool()local x=c.Character if not x then return nil end for x,q in ipairs(x:GetChildren())do if q:IsA("Tool")then return q end end return nil end function AttackOnce(x)local q=os.clock()local s=.2-((q-W))if s>0 then task.wait(s)end local D=GetEquippedTool()if not D and x then EquipToolByName(x,false)task.wait(.05)D=GetEquippedTool()end if not D and T then EquipSelectedTool(false)task.wait(.05)D=GetEquippedTool()end if not D then return false end W=os.clock()local e=pcall(function()D:Activate()task.wait(.03)D:Deactivate()end)return e end function RefreshToolDropdown()if not H then return end local x=GetToolNames()H:SetValues(x)if T and table.find(x,T)then H:SetValue(T)else T=x[1]H:SetValue(T)end end local N=GetToolNames()H=S.Inventory:AddDropdown("EquipTool",{Title="Select Tool",Values=N;Multi=false,Default=N[1];AllowNull=true})H:OnChanged(function(x)T=x end)S.Inventory:AddButton({Title="Refresh Backpack",Callback=function()RefreshToolDropdown()D:Notify({Title="Inventory",Content="Backpack updated";Duration=3})end})local K={{Id=15,MinLevel=6000;MaxLevel=7000,Target="Mage",Amount=5};{Id=14,MinLevel=5000;MaxLevel=5999;Target="Quincy",Amount=5},{Id=13,MinLevel=4001;MaxLevel=5000;Target="Mahito",Amount=1};{Id=12,MinLevel=3501,MaxLevel=4000,Target="Ichigo ( Bankai )",Amount=1},{Id=11,MinLevel=2501;MaxLevel=3500,Target="Arrancar",Amount=1};{Id=10,MinLevel=2001,MaxLevel=2500,Target="Hollow",Amount=5};{Id=6;MinLevel=1601,MaxLevel=2000,Target="Miwa";Amount=1},{Id=5;MinLevel=1301;MaxLevel=1600,Target="Sorcerer Student",Amount=5},{Id=9,MinLevel=1001;MaxLevel=1300,Target="National Level Hunter",Amount=1},{Id=7,MinLevel=801;MaxLevel=1000;Target="Mihawk";Amount=1};{Id=8;MinLevel=601;MaxLevel=800;Target="Snow Bandit";Amount=5},{Id=4,MinLevel=401,MaxLevel=600;Target="Shank";Amount=1},{Id=3,MinLevel=251,MaxLevel=400,Target="Monkey";Amount=5},{Id=2;MinLevel=101;MaxLevel=250;Target="Bandit Leader";Amount=1},{Id=1;MinLevel=0;MaxLevel=100,Target="Bandit";Amount=5}}local J=false local L=0 local E=0 x.__MUSAutoChestEnabled=false x.__MUSAutoChestToken=tonumber(x.__MUSAutoChestToken)or 0 x.__MUSAutoChestSweepDelay=2 if x.__MUSAutoChestFlySpeedVersion~="2"then x.__MUSAutoChestFlySpeed=150 x.__MUSAutoChestFlySpeedVersion="2"else x.__MUSAutoChestFlySpeed=tonumber(x.__MUSAutoChestFlySpeed)or 150 end local p=false local k=0 local b=0 local l="Verdant Hero"local Y=1 local o={"Verdant Hero";"Saber","Gilgamesh","Kokushibo";"Gojo","Sukuna";"Yuji";"Gojo Shinjuku";"Sukuna Shinjuku","Yuta";"Frieren","Pink Elf Soul"}x.__MUSBossDifficultyOptions={"Easy","Medium","Hard","Extreme"}x.__MUSSelectedBossDifficulty=x.__MUSSelectedBossDifficulty or"Easy"x.__MUSBossesWithDifficulty={Gilgamesh=true,Kokushibo=true,["Gojo Shinjuku"]=true,["Sukuna Shinjuku"]=true,Yuta=true,Frieren=true}local i x.__MUSAutoServerTimeBossEnabled=false x.__MUSAutoServerTimeBossToken=0 local r="Dawn Island"local m={Combat=nil;Weapon=nil;General=nil}local Q={Combat={},Weapon={};General={}}local U={["Dawn Island"]="1",Forest="2",["Snow Island"]="3";["Fire City"]="4";["Jujutsu High"]="5",["Summon Island"]="6";["Fossil Island"]="7",["High Island"]="8";["Mid Island"]="9",["Hueco Mundo"]="10";Shinjuku="11",Elysian="12",Dreamscape="Dreamscape"}local a={"Dawn Island","Forest","Snow Island","Fire City";"Jujutsu High","Summon Island","Fossil Island","High Island";"Mid Island","Hueco Mundo","Shinjuku";"Elysian";"Dreamscape"}local d=false local P=0 local C=0 local u=.35 local G local j=false local F=0 local xa=0 local qa x.__MUSAutoCursedSealEnabled=false x.__MUSAutoCursedSealToken=tonumber(x.__MUSAutoCursedSealToken)or 0 x.__MUSLastCursedSealNotice=0 x.__MUSCursedSealToggle=nil x.__MUSCursedSealPreferredTool=nil x.__MUSCursedSealMaterialTool=nil x.__MUSAutoShinjukuEnabled=false x.__MUSAutoShinjukuToken=tonumber(x.__MUSAutoShinjukuToken)or 0 x.__MUSShinjukuToggle=nil x.__MUSShinjukuPreferredTool=nil x.__MUSShinjukuIsActive=function(q)return(x.__MUSAutoShinjukuEnabled and q==x.__MUSAutoShinjukuToken)or(x.__MUSAutoCursedSealEnabled and q==x.__MUSAutoCursedSealToken)end local sa=false local Da=0 local ea=0 local na=100 local Xa local Sa="Above"local Ra=6 local Ba=true local ca=.35 local Ia=0 local za=nil local ta="__LineagePieceAutoFarmFloat"local wa="__LineagePieceAutoFarmGyro"local Oa={}local fa={}local Aa=1 local va=nil local Ma=nil local ha=.45 local Ta=.2 local Za=false local Va=0 local ga=1 local Wa=1 local Ha={"Z";"X","C";"V","R"}local ya={Z=true;X=true,C=true;V=true,R=true}local Na=c.Character local Ka=true local Ja=false local La=0 local Ea=.25 local pa=1 local ka=0 local ba={"Strength";"Health","Weapon";"Power"}local la={Strength="StrBar";Health="DefenseBar";Weapon="WeaponBar",Power="PowerBar"}local Ya={Power=true}function AutoFarmNotify(x)if os.clock()-E<4 then return end E=os.clock()D:Notify({Title="Auto Farm Quest",Content=x,Duration=4})end function BossNotify(x)if os.clock()-b<4 then return end b=os.clock()D:Notify({Title="Auto Boss",Content=x;Duration=4})end function QuestlineNotify(x)if os.clock()-C<4 then return end C=os.clock()D:Notify({Title="Auto Questline";Content=x;Duration=4})end function CursedOrbNotify(x)if os.clock()-xa<4 then return end xa=os.clock()D:Notify({Title="Auto Cursed Orb";Content=x;Duration=4})end function NarutoNotify(x)if os.clock()-ea<4 then return end ea=os.clock()D:Notify({Title="Auto Naruto Form 1",Content=x,Duration=4})end function GetPlayerLevel()local x=c:FindFirstChild("PlayerGui")local q=x and x:FindFirstChild("ScreenGui")local s=q and q:FindFirstChild("HUD")local D=s and s:FindFirstChild("Level")local e=D and D.Text if type(e)~="string"then return nil end return tonumber(string.match(e,"%d+"))end function GetQuestRoute(x)if not x then return nil end for q,s in ipairs(K)do if x>=s.MinLevel and x<=s.MaxLevel then return s end end return nil end function ReadActiveQuest()local x=c:FindFirstChild("PlayerGui")local q=x and x:FindFirstChild("ScreenGui")local s=q and q:FindFirstChild("Quest")local D=s and s:FindFirstChild("Container")local e=D and D:FindFirstChild("QuestFrame")local n=e and e:FindFirstChild("Info")local X=n and n.Text if not e or not e.Visible or type(X)~="string"or X==""then return nil end local S,R,B,I=string.match(X,"Defeat%s+(%d+)%s+(.+)%s+%((%d+)%s*/%s*(%d+)%)")if not R then return nil end return{text=X,amount=tonumber(S),target=R;current=tonumber(B);required=tonumber(I)}end function RemoveFloatController()Ia=0 za=nil local x=c.Character local q=x and x:FindFirstChild("HumanoidRootPart")if not q then return end local s=q:FindFirstChild(ta)if s then s:Destroy()end local D=q:FindFirstChild(wa)if D then D:Destroy()end end function EnsureFloatController(x,q)local s=x:FindFirstChild(ta)if not s then s=Instance.new("BodyVelocity")s.Name=ta s.MaxForce=Vector3.new(1000000000,1000000000,1000000000)s.P=100000 s.Parent=x end s.Velocity=Vector3.zero local D=x:FindFirstChild(wa)if not D then D=Instance.new("BodyGyro")D.Name=wa D.MaxTorque=Vector3.new(1000000000,1000000000,1000000000)D.P=100000 D.D=1000 D.Parent=x end D.CFrame=q x.AssemblyLinearVelocity=Vector3.zero x.AssemblyAngularVelocity=Vector3.zero end x.__LineagePieceAutoFarmCleanup=function()RemoveFloatController()end function LockTargetPosition(x)local q=c.Character local s=q and q:FindFirstChild("HumanoidRootPart")local D=x and x.root if not s or not D then return false end local e=x.model or D local n=os.clock()if za==e and n-Ia<ca then return true end local X=D.Position local S if Sa=="Above"then S=Vector3.new(0,Ra,0)elseif Sa=="Below"then S=Vector3.new(0,-Ra,0)else S=-D.CFrame.LookVector*Ra end local R=X+S local B=CFrame.lookAt(R,X)local I=pcall(function()q:PivotTo(B)EnsureFloatController(s,B)end)if I then Ia=os.clock()za=e end return I end function RequestQuest(x)local q=game:GetService("ReplicatedStorage")local s=q:FindFirstChild("P
    
end
-- ⬆️⬆️⬆️ FIM DO CÓDIGO ORIGINAL ⬆️⬆️⬆️

-- ============================================
-- FUNÇÃO QUE PARA O LINEAGE
-- ============================================
local function PararLineage()
    -- Chama os Cleanups do script original
    if type(env.__LineagePieceAutoFarmCleanup) == "function" then
        pcall(env.__LineagePieceAutoFarmCleanup)
    end
    if type(env.__MUSAutoChestCleanup) == "function" then
        pcall(env.__MUSAutoChestCleanup)
    end
    if type(env.__MUSCursedSealCleanup) == "function" then
        pcall(env.__MUSCursedSealCleanup)
    end
    if type(env.__MUSShinjukuCleanup) == "function" then
        pcall(env.__MUSShinjukuCleanup)
    end
    -- Destrói a janela Fluent
    local fluent = env.__LineagePieceFluentUI
    if fluent and type(fluent.Destroy) == "function" then
        pcall(function() fluent:Destroy() end)
    end
    env.__LineagePieceFluentUI = nil
end

-- ============================================
-- BOTÃO LIGA/DESLIGA
-- ============================================
local ligado = false

local function atualizarBtn()
    if ligado then
        btn.Text = "⏸"
        btn.TextColor3 = Color3.fromRGB(255, 100, 100)
        stroke.Color = Color3.fromRGB(255, 100, 100)
    else
        btn.Text = "▶"
        btn.TextColor3 = Color3.fromRGB(0, 255, 130)
        stroke.Color = Color3.fromRGB(0, 255, 130)
    end
end

btn.MouseButton1Click:Connect(function()
    if ligado then
        PararLineage()
        ligado = false
        atualizarBtn()
    else
        IniciarLineage()
        ligado = true
        atualizarBtn()
    end
end)

-- Arrastar
local dragging, dragInput, dragStart, startPos
btn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = btn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
btn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)
UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        btn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Inicia já ligado
IniciarLineage()
ligado = true
atualizarBtn()
print("[LP] Pronto ✓")
