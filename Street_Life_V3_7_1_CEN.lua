-- SCRIPT HUB | STREET LIFE REMASTERED V3.7.1 | CEN EDITION
-- Maintenance rewrite based on the supplied V3.0. No stamina module.
-- Eclipse polish: automatic intro, animated welcome, refined visual labels.
local P=game:GetService("Players")
local RS=game:GetService("RunService")
local PPS=game:GetService("ProximityPromptService")
local HS=game:GetService("HttpService")
local me=P.LocalPlayer
if not me then return end
local pg=me:WaitForChild("PlayerGui",15)
if not pg then return end
local env=type(getgenv)=="function" and getgenv() or _G
env.SHStaminaRunning=false
if type(env.SHStreetCleanup)=="function" then pcall(env.SHStreetCleanup) end
for _,n in ipairs({"SH_Street_Startup","SH_Street_Welcome","SH_Street_V31","SH_Street_V32","SH_V28"}) do
 local g=pg:FindFirstChild(n); if g then g:Destroy() end
end
local fast=env.SHQuickIntro==true
do
local status=Instance.new("ScreenGui")
    local servidor = "Scripts Hub"
    local canal = "# Street-Life"
    local reducirMovimiento = false

    local function showStartup()
        if fast then return true end
        local ts = game:GetService("TweenService")
        local rgb, px = Color3.fromRGB, UDim2.fromOffset
        local centro = Vector2.new(.5,.5)
        local gui = Instance.new("ScreenGui")
        gui.Name = "SH_Street_Startup"
        gui.DisplayOrder = 10000
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        gui.Parent = pg
        game:GetService("Debris"):AddItem(gui, 5)

        local function crear(tipo, padre, props)
            local obj = Instance.new(tipo)
            for k,v in pairs(props) do obj[k] = v end
            obj.Parent = padre
            return obj
        end
        local function curva(o,r)
            crear("UICorner",o,{CornerRadius=UDim.new(0,r)})
        end
        local function animar(o,t,props)
            ts:Create(o,TweenInfo.new(t,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),props):Play()
        end
        local fondo = crear("Frame",gui,{Size=UDim2.fromScale(1,1),BorderSizePixel=0,
            BackgroundColor3=rgb(255,255,255),BackgroundTransparency=1})
        crear("UIGradient",fondo,{Rotation=65,Color=ColorSequence.new({
            ColorSequenceKeypoint.new(0,rgb(14,16,32)),
            ColorSequenceKeypoint.new(.5,rgb(42,37,78)),
            ColorSequenceKeypoint.new(1,rgb(14,13,27))})})
        local panel = crear("CanvasGroup",fondo,{AnchorPoint=centro,Position=UDim2.fromScale(.5,.5),
            Size=px(420,296),BackgroundTransparency=1,GroupTransparency=1})
        local escala = crear("UIScale",panel,{Scale=1})
        local function ajustar()
            local v=fondo.AbsoluteSize
            escala.Scale=math.min(1.15,v.X/440,v.Y/316)
        end
        fondo:GetPropertyChangedSignal("AbsoluteSize"):Connect(ajustar)
        ajustar()
        local function pieza(p,x,y,w,h,c,r)
            local obj=crear("Frame",p,{AnchorPoint=centro,Position=px(x,y),Size=px(w,h),
                BackgroundColor3=c,BorderSizePixel=0})
            curva(obj,r)
            return obj
        end
        local violeta=rgb(151,147,255)
        local oro=rgb(255,224,157)
        local halo=pieza(panel,210,60,112,112,violeta,38)
        halo.BackgroundTransparency=.92
        local icono=pieza(panel,210,60,92,92,rgb(255,255,255),30)
        crear("UIGradient",icono,{Rotation=55,Color=ColorSequence.new(rgb(131,133,255),rgb(82,58,178))})
        local puntos={{19,35},{33,44},{46,25},{59,44},{73,35},{66,59},{26,59},{19,35}}
        for i=2,#puntos do
            local a,b=puntos[i-1],puntos[i]
            local dx,dy=b[1]-a[1],b[2]-a[2]
            pieza(icono,(a[1]+b[1])/2,(a[2]+b[2])/2,math.sqrt(dx*dx+dy*dy)+3,4,oro,2).Rotation=math.deg(math.atan2(dy,dx))
        end
        pieza(icono,46,66,38,4,oro,2)
        pieza(icono,46,25,7,7,oro,4)
        pieza(icono,82,82,23,23,rgb(37,33,69),12)
        pieza(icono,82,82,15,15,rgb(96,225,177),8)
        local function texto(s,y,h,color,font)
            return crear("TextLabel",panel,{AnchorPoint=centro,Position=px(210,y),Size=px(394,h),
                BackgroundTransparency=1,Text=s,TextScaled=true,TextColor3=color,Font=font})
        end
        texto(canal.."    /    DISCORD",137,14,rgb(188,185,255),Enum.Font.GothamMedium)
        texto(servidor,173,40,rgb(250,249,255),Enum.Font.GothamBold)
        local saludo=texto("¡Hola, "..me.DisplayName.."!",214,22,rgb(222,221,243),Enum.Font.GothamMedium)
        saludo.TextTransparency=1
        texto("Creado por CEN",240,14,rgb(185,182,213),Enum.Font.GothamMedium)
        local linea=pieza(panel,210,269,2,3,violeta,2)
        local omitir=crear("TextButton",fondo,{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-22,1,-20),
            Size=px(100,44),BackgroundTransparency=1,Text="Omitir",TextTransparency=1,
            TextSize=15,Font=Enum.Font.GothamMedium,TextColor3=rgb(229,228,255)})
        local salir=false
        omitir.Activated:Connect(function() salir=true end)
        local inicio=os.clock()
        local function esperar(hasta)
            while gui.Parent and not salir and os.clock()-inicio<hasta do task.wait() end
            return gui.Parent and not salir
        end
        animar(fondo,.32,{BackgroundTransparency=.04})
        animar(omitir,.32,{TextTransparency=0})
        animar(panel,.44,{GroupTransparency=0})
        if reducirMovimiento then
            linea.Size=px(110,3)
        else
            panel.Position=UDim2.new(.5,0,.5,9)
            animar(panel,.52,{Position=UDim2.fromScale(.5,.5)})
            animar(linea,1.6,{Size=px(110,3)})
        end
        if esperar(.25) then animar(saludo,.38,{TextTransparency=0}) end
        esperar(2.15)
        if not gui.Parent then return false end
        local t=salir and .14 or .35
        animar(panel,t,{GroupTransparency=1})
        animar(omitir,t,{TextTransparency=1})
        animar(fondo,t,{BackgroundTransparency=1})
        task.wait(t)
        if not gui.Parent then return false end
        gui:Destroy()
        return true
    end
local startupOk,authorized=pcall(showStartup)
status:Destroy()
if not startupOk then
    local leftover=pg:FindFirstChild('SH_Street_Startup'); if leftover then leftover:Destroy() end
    local welcome=pg:FindFirstChild('SH_Street_Welcome'); if welcome then welcome:Destroy() end
    warn('Script Hub startup failed: '..tostring(authorized))
    return
elseif not authorized then return end
end

-- Rayfield Gen2 stable: single interface library.
local loaded,Rayfield=pcall(function() return loadstring(game:HttpGet('https://sirius.menu/gen2'))() end)
if not loaded or not Rayfield or type(Rayfield.CreateWindow)~='function' then warn('[SH] Rayfield Gen2 unavailable'); return end
local canSave=type(writefile)=='function' and type(readfile)=='function' and type(isfile)=='function' and type(isfolder)=='function' and type(makefolder)=='function'
local okWindow,Window=pcall(function() return Rayfield:CreateWindow({name='SCRIPT HUB',subtitle='Street Life | V3.7.1 | CEN',sidebarLayout=true,theme='amethyst',profile='CEN Edition',showName='Script Hub',configuration=canSave and {autoSave=true,autoLoad=true,fileName='StreetLife_V32',customFolder='ScriptHub'} or nil}) end)
if not okWindow or not Window then warn('[SH] Rayfield window failed: '..tostring(Window)); return end
local C={Purple=Color3.fromRGB(190,160,255),Blue=Color3.fromRGB(65,155,255),Green=Color3.fromRGB(65,235,145),Red=Color3.fromRGB(255,75,100),White=Color3.fromRGB(245,247,255),Dark=Color3.fromRGB(13,16,23)}
local cfg={Ring=true,Dot=false,RingWidth=1,RingFade=25,RingColor=C.Purple,EdgeOnly=false,Occlude=false,MiniHP=false,HealthTint=false,Hitbox=false,Size=1.5,Part="Torso",HitboxRange=100,MaxTargets=3,ShowHitbox=false,Transparency=95,AimLock=false,AimPart="Head",AimRadius=120,AimDistance=350,AimSmoothness=8,ESP=false,FriendESP=true,MinimalESP=true,Distance=true,Health=true,ESPSize=50,MaxDistance=500,Color=C.Purple,Performance=true,InstantTouch=false,CombatBoost=false,BoostAmount=2}
local running=true
local con,markers,boxes,friends,prompts,durations,errors={},{},{},{},{},{},{}
local totalErrors=0
local locked,lastSearch=nil,0
local container=Instance.new("ScreenGui"); container.Name="SH_Street_V32"; container.ResetOnSpawn=false; container.Parent=pg
local function notify(title,content,duration) pcall(function() Window:Notify({title=title,content=content,duration=duration or 4}) end) end
local function safe(label,fn,...)
 local ok,result=pcall(fn,...)
 if not ok then
  totalErrors=totalErrors+1
  if not errors[label] or os.clock()-errors[label]>5 then errors[label]=os.clock(); warn("[SH "..label.."] "..tostring(result)) end
 end
 return ok,result
end
local function bind(signal,fn) local c=signal:Connect(function(...) if running then safe("event",fn,...) end end); con[#con+1]=c; return c end
local function new(class,parent,props) local o=Instance.new(class); for k,v in pairs(props or {}) do o[k]=v end; o.Parent=parent; return o end
local function hum(p) return p.Character and p.Character:FindFirstChildOfClass("Humanoid") end
local function alive(p) local h=hum(p); return h and h.Health>0 end
local function root(p) return p.Character and p.Character:FindFirstChild("HumanoidRootPart") end
local function body(p,name) local ch=p.Character; if not ch then return end; if name=="Head" then return ch:FindFirstChild("Head") end; return ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") end
local function friendStatus(p)
 if p==me then return true end
 local old=friends[p.UserId]
 if not old or (not old.pending and os.clock()-old.time>60) then
  local data={pending=true,time=os.clock(),value=old and old.value}; friends[p.UserId]=data
  task.spawn(function()
   local ok,v=pcall(function() return me:IsFriendsWithAsync(p.UserId) end)
   if not ok then ok,v=pcall(function() return me:IsFriendsWith(p.UserId) end) end
   if running and friends[p.UserId]==data then data.pending=false; data.time=os.clock(); if ok and type(v)=="boolean" then data.value=v end end
  end)
  old=data
 end
 return old.value
end
local excluded={}
local function enemy(p) return p and p~=me and not excluded[p.UserId] and p.Parent==P and alive(p) and friendStatus(p)==false end
local function same(a,b) return (a-b).Magnitude<.001 end
local function restoreBox(part)
 local d=boxes[part]; if not d then return end; boxes[part]=nil
 if d.visual then d.visual:Destroy() end
 if part.Parent and same(part.Size,d.applied) then safe("restore box",function() part.Size=d.original end) end
end
local function clearBoxes() for part in pairs(boxes) do restoreBox(part) end end
local hitboxToggle
local function stopBoxes() cfg.Hitbox=false; clearBoxes(); if hitboxToggle then safe("toggle",function() hitboxToggle:Set(false) end) end end
local function updateBoxes()
 local r=root(me); if not cfg.Hitbox or not alive(me) or not r then clearBoxes(); return end
 local candidates,active={},{}
 for _,p in ipairs(P:GetPlayers()) do if enemy(p) then local pr,part=root(p),body(p,cfg.Part); if pr and part and part:IsA("BasePart") then local d=(pr.Position-r.Position).Magnitude; if d<=cfg.HitboxRange then candidates[#candidates+1]={part=part,d=d} end end end end
 table.sort(candidates,function(a,b) return a.d<b.d end)
 for i=1,math.min(#candidates,cfg.MaxTargets) do active[candidates[i].part]=true end
 for part in pairs(boxes) do if not active[part] then restoreBox(part) end end
 for part in pairs(active) do
  local d=boxes[part]
  if not d then d={original=part.Size,applied=part.Size*math.clamp(cfg.Size,1.1,3)}; boxes[part]=d; part.Size=d.applied
  elseif not same(part.Size,d.applied) then stopBoxes(); notify("Hitbox stopped","Game changed the part size."); return end
  if cfg.ShowHitbox then
   if not d.visual then d.visual=new("SelectionBox",container,{Adornee=part,LineThickness=.01}) end
   d.visual.Color3=cfg.Color; d.visual.SurfaceColor3=cfg.Color; d.visual.SurfaceTransparency=cfg.Transparency/100
  elseif d.visual then d.visual:Destroy(); d.visual=nil end
 end
end
local ray=RaycastParams.new(); ray.FilterType=Enum.RaycastFilterType.Exclude; ray.IgnoreWater=true
local function visible(p,cam)
 if not enemy(p) then return false end
 local part=body(p,cfg.AimPart); if not part or part.Transparency>=1 then return false end
 local screen,on=cam:WorldToViewportPoint(part.Position); if not on or screen.Z<=0 then return false end
 local d=(Vector2.new(screen.X,screen.Y)-cam.ViewportSize/2).Magnitude; if d>cfg.AimRadius then return false end
 local dir=part.Position-cam.CFrame.Position; if dir.Magnitude>cfg.AimDistance or dir.Magnitude<.01 then return false end
 ray.FilterDescendantsInstances=me.Character and {me.Character} or {}
 local result=workspace:Raycast(cam.CFrame.Position,dir,ray)
 if not result or not p.Character or not result.Instance:IsDescendantOf(p.Character) then return false end
 return true,d,part
end
local function updateAim(dt)
 if not cfg.AimLock or not alive(me) then locked=nil; return end
 local cam=workspace.CurrentCamera; if not cam then return end
 local ok,_,part
 if locked then ok,_,part=visible(locked,cam); if not ok then locked=nil; part=nil end end
 if not locked then
  if os.clock()-lastSearch<(cfg.Performance and .2 or .08) then return end; lastSearch=os.clock()
  local best=math.huge
  for _,p in ipairs(P:GetPlayers()) do local valid,d,target=visible(p,cam); if valid and d<best then best=d; locked=p; part=target end end
 end
 if locked and part then cam.CFrame=cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position,part.Position),1-math.exp(-cfg.AimSmoothness*math.clamp(dt,0,.1))) end
end
local function removeESP(p) local d=markers[p]; if not d then return end; markers[p]=nil; d.h:Destroy(); d.bb:Destroy() end
local function clearESP() for p in pairs(markers) do removeESP(p) end end
local function createESP(p)
 local head=body(p,"Head"); if not head then return end
 local old=markers[p]; if old and (old.minimal~=nil)==cfg.MinimalESP and old.char==p.Character and old.bb.Parent and old.h.Parent and old.bb.Adornee==head then return old end; removeESP(p)
 local h=new("Highlight",container,{Adornee=p.Character,FillColor=cfg.Color,FillTransparency=.54,OutlineTransparency=0,OutlineColor=cfg.Color,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop})
 local bb=new("BillboardGui",container,{Adornee=head,Size=UDim2.fromOffset(85,34),StudsOffsetWorldSpace=Vector3.new(0,1.1,0),SizeOffset=Vector2.new(0,.55),AlwaysOnTop=true,LightInfluence=0,MaxDistance=cfg.MaxDistance})
 if cfg.MinimalESP then
 local minimal=new("TextLabel",bb,{Visible=true,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text="",TextColor3=cfg.Color,TextStrokeColor3=Color3.fromRGB(5,4,10),TextStrokeTransparency=.08,Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Center})
  h.OutlineTransparency=0
  h.FillTransparency=.46
  local m={char=p.Character,h=h,bb=bb,minimal=minimal,time=-math.huge}
  markers[p]=m
  return m
 end
 local card=new("Frame",bb,{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(15,12,23),BackgroundTransparency=.22,BorderSizePixel=0}); new("UICorner",card,{CornerRadius=UDim.new(0,7)})
 local scale=new("UIScale",card,{Scale=.72})
 local edge=new("UIStroke",card,{Color=cfg.Color,Thickness=1,Transparency=.62})
 local accent=new("Frame",card,{Position=UDim2.fromOffset(4,5),Size=UDim2.fromOffset(2,11),BackgroundColor3=cfg.Color,BackgroundTransparency=.12,BorderSizePixel=0}); new("UICorner",accent,{CornerRadius=UDim.new(1,0)})
 local name=new("TextLabel",card,{Size=UDim2.new(1,-13,0,15),Position=UDim2.fromOffset(9,2),BackgroundTransparency=1,TextColor3=C.White,Font=Enum.Font.GothamMedium,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})
 local dist=new("TextLabel",card,{Size=UDim2.new(1,-12,0,12),Position=UDim2.fromOffset(9,16),BackgroundTransparency=1,TextColor3=Color3.fromRGB(186,177,207),Font=Enum.Font.Gotham,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})
 local track=new("Frame",card,{Size=UDim2.new(1,-12,0,2),Position=UDim2.new(0,6,1,-5),BackgroundColor3=Color3.fromRGB(64,55,83),BackgroundTransparency=.2,BorderSizePixel=0,ClipsDescendants=true}); new("UICorner",track,{CornerRadius=UDim.new(1,0)})
 local bar=new("Frame",track,{Size=UDim2.fromScale(1,1),BackgroundColor3=C.Green,BorderSizePixel=0}); new("UICorner",bar,{CornerRadius=UDim.new(1,0)})
 local data={char=p.Character,h=h,bb=bb,scale=scale,card=card,name=name,dist=dist,track=track,bar=bar,edge=edge,accent=accent,time=-math.huge}; markers[p]=data; return data
end
local function updateESP()
 local my=root(me); if not cfg.ESP or not my or not alive(me) then clearESP(); return end
 local active,now={},os.clock()
 for _,p in ipairs(P:GetPlayers()) do
  local hp,r=hum(p),root(p)
  if p~=me and hp and hp.Health>0 and r then
   local d=(r.Position-my.Position).Magnitude; local f=nil; if d<=cfg.MaxDistance then f=friendStatus(p) end
   if f~=nil and (not f or cfg.FriendESP) and d<=cfg.MaxDistance then
    local m=createESP(p)
    if m then active[p]=true; if now-m.time>=(cfg.Performance and (d>300 and 1 or .3) or .15) then
     m.time=now
     local ratio=math.clamp(hp.Health/math.max(hp.MaxHealth,1),0,1)
     local color=f and C.Blue or (cfg.HealthTint and C.Red:Lerp(C.Green,ratio) or cfg.Color)
     m.h.DepthMode=cfg.Occlude and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop
     m.bb.AlwaysOnTop=not cfg.Occlude
     m.h.FillTransparency=cfg.EdgeOnly and 1 or (m.minimal and .46 or .54)
     m.h.OutlineColor=color; m.h.FillColor=color
     if m.minimal then
      local meters=math.floor(d)
      local label=cfg.Distance and meters.." st" or ""
      if cfg.MiniHP then label=label..(cfg.Distance and " · " or "")..math.floor(ratio*100+.5).."%" end
      if m.minimal.Text~=label then m.minimal.Text=label end
      m.bb.Enabled=label~=""
      if m.lastColor~=color then m.lastColor=color; m.minimal.TextColor3=color end
      if m.lastSize~=cfg.ESPSize or m.hpMode~=cfg.MiniHP then
       m.hpMode=cfg.MiniHP
       m.lastSize=cfg.ESPSize
       m.minimal.TextSize=math.clamp(math.floor(cfg.ESPSize/7),8,13)
       m.bb.Size=UDim2.fromOffset(math.clamp(cfg.ESPSize,40,85)+(cfg.MiniHP and 48 or 0),m.minimal.TextSize+3)
      end
      m.bb.MaxDistance=cfg.MaxDistance
     else
     m.edge.Color=color; m.accent.BackgroundColor3=color; m.name.TextColor3=f and C.Blue or C.White; m.name.Text=p.DisplayName
     m.dist.Text=math.floor(d).." studs"; m.dist.Visible=cfg.Distance; m.track.Visible=cfg.Health
     local scale=math.clamp(cfg.ESPSize/75,.65,1)
     local height=(cfg.Distance and 29 or 19)+(cfg.Health and 6 or 0)
     m.scale.Scale=scale
     m.card.Size=UDim2.fromOffset(cfg.ESPSize/scale,height)
     m.bb.Size=UDim2.fromOffset(cfg.ESPSize,math.ceil(height*scale)); m.bb.MaxDistance=cfg.MaxDistance; m.name.TextSize=math.clamp(math.floor(cfg.ESPSize/8.5),8,13)
     m.bar.Size=UDim2.fromScale(ratio,1); m.bar.BackgroundColor3=C.Red:Lerp(C.Green,ratio)
     end
    end end
   end
  end
 end
 for p in pairs(markers) do if not active[p] then removeESP(p) end end
end
local function applyPrompt(p) if not p.Parent or not p.Enabled then return end; if durations[p]==nil then durations[p]=p.HoldDuration end; if p.HoldDuration>0 then p.HoldDuration=0 end end
local function restorePrompt(p) local d=durations[p]; durations[p]=nil; if d~=nil and p.Parent and p.HoldDuration==0 then safe("prompt restore",function() p.HoldDuration=d end) end end
local function restorePrompts() for p in pairs(durations) do restorePrompt(p) end end
bind(PPS.PromptShown,function(p) prompts[p]=true; if cfg.InstantTouch then applyPrompt(p) end end)
bind(PPS.PromptHidden,function(p) prompts[p]=nil; restorePrompt(p) end)
-- Optional combat boost. One application per eligible interval; no fighting server corrections.
local boost={h=nil,base=nil,applied=nil,blocked=false,tool=nil,status="Off"}
local function releaseBoost()
 local h,base,applied=boost.h,boost.base,boost.applied
 boost.h,boost.base,boost.applied=nil,nil,nil
 if h and h.Parent and base and applied and math.abs(h.WalkSpeed-applied)<.01 then safe("boost restore",function() h.WalkSpeed=base end) end
end
local function updateBoost()
 local ch=me.Character; local h=hum(me); local tool=ch and ch:FindFirstChildOfClass("Tool")
 if not cfg.CombatBoost or not h or h.Health<=0 or not tool or h.Sit then releaseBoost(); boost.blocked=false; boost.tool=nil; boost.status=cfg.CombatBoost and "Waiting for equipped tool" or "Off"; return end
 if boost.tool~=tool then releaseBoost(); boost.tool=tool; boost.blocked=false end
 if boost.h and (boost.h~=h or math.abs(h.WalkSpeed-boost.applied)>.01) then
  boost.h,boost.base,boost.applied=nil,nil,nil; boost.blocked=true; boost.status="Game changed speed; paused"; notify("Combat Boost",boost.status); return
 end
 if boost.blocked then return end
 if h.MoveDirection.Magnitude<.05 then releaseBoost(); boost.status="Ready"; return end
 if boost.h then return end
 if h.WalkSpeed<=0 or h.WalkSpeed>40 then boost.status="Movement state unavailable"; return end
 boost.h=h; boost.base=h.WalkSpeed; boost.applied=h.WalkSpeed+math.clamp(cfg.BoostAmount,1,4)
 h.WalkSpeed=boost.applied; boost.status="Active +"..cfg.BoostAmount
end
-- Native Rayfield Gen2 controls and configuration.
local function callback(key,fn) return function(value) if not running then return end; if key then cfg[key]=value end; if fn then safe('control '..tostring(key),fn,value) end end end
local function toggle(tab,title,key,fn,volatile) return tab:CreateToggle({name=title,value=cfg[key],flag='SH_'..key,forgetState=volatile==true,callback=callback(key,fn)}) end
local function slider(tab,title,key,min,max,step,fn) return tab:CreateSlider({name=title,flag='SH_'..key,range={min,max},increment=step,value=cfg[key],callback=callback(key,fn)}) end
local function dropdown(tab,title,key,fn) return tab:CreateDropdown({name=title,options={'Head','Torso'},value=cfg[key],flag='SH_'..key,callback=function(v) local val=type(v)=='table' and v[1] or v; if val=='Head' or val=='Torso' then callback(key,fn)(val) end end}) end
local function section(tab,title) tab:CreateSection({name=title}); return tab end
local Combat=Window:CreateTab({name='Combat'}); local Visuals=Window:CreateTab({name='Visuals'}); local Player=Window:CreateTab({name='Player'}); local Performance=Window:CreateTab({name='Performance'}); local Settings=Window:CreateTab({name='Settings'})
do
 local tab=Window:CreateTab({name="Blacklist"})
 local selected
 local label=tab:CreateText({name="Jugador",text="Buscando jugadores..."})
 local summary=tab:CreateText({name="Excluidos de Aim Lock y Hitbox",text="Ninguno"})
 local function refresh(step)
  local list,seen,blocked={},{},{}
  for _,p in ipairs(P:GetPlayers()) do
   if p~=me and p.Parent==P then
    list[#list+1]={id=p.UserId,user=p.Name,title=p.DisplayName.." (@"..p.Name..")"}
    seen[p.UserId]=true
   end
  end
  for id,user in pairs(excluded) do
   blocked[#blocked+1]="@"..user
   if not seen[id] then list[#list+1]={id=id,user=user,title="@"..user.." (salió)"} end
  end
  table.sort(blocked)
  table.sort(list,function(a,b) return a.user:lower()<b.user:lower() end)
  local index=1
  for i,row in ipairs(list) do if selected and selected.id==row.id then index=i end end
  if #list>0 then index=(index-1+step)%#list+1 end
  selected=list[index]
  label:Set(selected and (index.."/"..#list.."  "..selected.title.." · "..(excluded[selected.id] and "Excluido" or "Sin excluir")) or "Sin jugadores")
  summary:Set(#blocked>0 and table.concat(blocked,", ") or "Ninguno")
 end
 local function change(block)
  if not selected then return end
  local id=selected.id
  excluded[id]=block and selected.user or nil
  if block then
   if locked and locked.UserId==id then locked=nil; lastSearch=0 end
   local p=P:GetPlayerByUserId(id)
   if p and p.Character then
    for part in pairs(boxes) do if part:IsDescendantOf(p.Character) then restoreBox(part) end end
   end
  end
  refresh(0)
 end
 tab:CreateButton({name="Anterior",callback=function() refresh(-1) end})
 tab:CreateButton({name="Siguiente",callback=function() refresh(1) end})
 tab:CreateButton({name="Excluir jugador",callback=function() change(true) end})
 tab:CreateButton({name="Quitar exclusión",callback=function() change(false) end})
 tab:CreateButton({name="Actualizar lista",callback=function() refresh(0) end})
 bind(P.PlayerAdded,function() refresh(0) end)
 bind(P.PlayerRemoving,function() task.defer(function() if running then safe("lista",refresh,0) end end) end)
 safe("lista",refresh,0)
end
local aim=section(Combat,"Aim Lock")
do
 local ring=new("Frame",container,{Visible=false,AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1})
 new("UICorner",ring,{CornerRadius=UDim.new(1,0)})
 local stroke=new("UIStroke",ring,{})
 local dot=new("Frame",ring,{Size=UDim2.fromOffset(4,4),AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),BorderSizePixel=0})
 new("UICorner",dot,{CornerRadius=UDim.new(1,0)})
 local gs=game:GetService("GuiService")
 local function draw()
    local cam=workspace.CurrentCamera
    ring.Visible=cfg.AimLock and cfg.Ring and cam~=nil and alive(me)==true
    if not ring.Visible then return end
    local center=cam.ViewportSize/2-gs:GetGuiInset()
    ring.Position=UDim2.fromOffset(center.X,center.Y)
    ring.Size=UDim2.fromOffset(cfg.AimRadius*2,cfg.AimRadius*2)
    stroke.Thickness=cfg.RingWidth
    stroke.Transparency=cfg.RingFade/100
    stroke.Color=locked and C.Green or cfg.RingColor
    dot.Visible=cfg.Dot
    dot.BackgroundColor3=stroke.Color
 end
 bind(RS.RenderStepped,draw)
end
toggle(aim,"Aimbot Lock","AimLock",function() locked=nil end,true)
slider(aim,"Aim Smoothness","AimSmoothness",2,25,1); slider(aim,"Aim FOV","AimRadius",40,300,10); slider(aim,"Aim Maximum Distance","AimDistance",50,800,25); dropdown(aim,"Aim Body Part","AimPart",function() locked=nil end)
toggle(aim,"Círculo FOV","Ring")
toggle(aim,"Punto central","Dot")
slider(aim,"Grosor del círculo","RingWidth",1,4,1)
slider(aim,"Transparencia FOV (%)","RingFade",0,90,5)
aim:CreateColorPicker({name="Color FOV · verde al fijar",color=C.Purple,flag="SH_RingColor",callback=callback("RingColor")})
aim:CreateText({name="VISIBLE CHECK",text="Friends excluded | Visible targets only"})
local hit=section(Combat,"Hitbox Expander"); hitboxToggle=toggle(hit,"Hitbox Expander","Hitbox",function(v) if not v then clearBoxes() end end,true); slider(hit,"Hitbox Size","Size",1.1,3,.1,clearBoxes); dropdown(hit,"Hitbox Body Part","Part",clearBoxes); slider(hit,"Box Transparency","Transparency",50,100,5)
local move=section(Combat,"Combat movement"); toggle(move,"Combat Boost","CombatBoost",function() releaseBoost(); boost.blocked=false; boost.tool=nil end,true); slider(move,"Boost amount (+ studs/s)","BoostAmount",1,4,1,function() releaseBoost() end); local boostLabel=move:CreateText({name="Boost status",text="Off | Equipped tool required"})
local vis=section(Visuals,"Eclipse ESP"); toggle(vis,"Player ESP","ESP",function(v) if not v then clearESP() end end); toggle(vis,"Friend ESP - Blue","FriendESP"); toggle(vis,"Etiqueta compacta","MinimalESP",function() for _,m in pairs(markers) do m.time=-math.huge end; updateESP() end); toggle(vis,"Show Distance","Distance"); toggle(vis,"Health Bar","Health"); slider(vis,"ESP Label Size","ESPSize",40,130,5); slider(vis,"ESP Maximum Distance","MaxDistance",100,2000,100)
toggle(vis,"Solo contorno","EdgeOnly")
toggle(vis,"Ocultar detrás de paredes","Occlude")
toggle(vis,"Vida en % en etiqueta compacta","MiniHP")
toggle(vis,"Color según vida","HealthTint")
vis:CreateColorPicker({name="Other Players Color",color=C.Purple,flag="SH_Color",callback=callback("Color")})
local interact=section(Player,"Interactions"); toggle(interact,"Instant Touch","InstantTouch",function(v) if v then for p in pairs(prompts) do safe("prompt",applyPrompt,p) end else restorePrompts() end end,true); interact:CreateText({name="Instant Touch",text="Local proximity prompt hold time only."})
local perf=section(Performance,"FPS Optimization"); toggle(perf,"Performance Mode","Performance"); slider(perf,"Hitbox Range","HitboxRange",25,250,25); slider(perf,"Maximum Targets","MaxTargets",1,10,1); toggle(perf,"Show Hitbox","ShowHitbox",function(v) if not v then for _,d in pairs(boxes) do if d.visual then d.visual:Destroy(); d.visual=nil end end end end)
local status=perf:CreateText({name="PERFORMANCE MONITOR",text="FPS: -- | Errors: 0"})
Settings:CreateText({name="Friend protection",text="Unknown friendship state is excluded from combat targeting."}); Settings:CreateText({name="Auto Save",text=canSave and "Available | Combat toggles start disabled" or "Storage unavailable"}); Settings:CreateText({name="Respawn support",text="Restores original properties and clears cached targets."})
Settings:CreateButton({name="Refresh ESP",callback=function() clearESP(); safe("ESP refresh",updateESP) end}); Settings:CreateButton({name="Reset Hitboxes",callback=stopBoxes}); Settings:CreateButton({name="Reset movement",callback=function() releaseBoost(); boost.blocked=true; boost.status="Paused; toggle to resume" end})
local aimBinding="SH_STREET_AIM_V32"
local cleanup
cleanup=function()
 if not running then return end; running=false; locked=nil; releaseBoost(); RS:UnbindFromRenderStep(aimBinding); clearBoxes(); clearESP(); restorePrompts()
 for _,c in ipairs(con) do c:Disconnect() end; table.clear(con)
 if container.Parent then container:Destroy() end
 if env.SHStreetCleanup==cleanup then env.SHStreetCleanup=nil end
 if not Window.unloaded then safe("window destroy",function() Window:Unload() end) end
end
env.SHStreetCleanup=cleanup
do
 local tab=Window:CreateTab({name="Premium"})
 section(tab,"Eclipse  /  CEN")
 local session=tab:CreateText({name="Sesión",text="00:00:00"})
 local start=os.clock()
 local hud=new("TextLabel",container,{Visible=false,AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-14,0,12),Size=UDim2.fromOffset(205,32),BackgroundColor3=C.Dark,BackgroundTransparency=.12,TextColor3=C.White,Font=Enum.Font.GothamBold,TextSize=12,Text="CEN   /   PREMIUM"})
 new("UICorner",hud,{CornerRadius=UDim.new(0,10)})
 new("UIStroke",hud,{Color=C.Purple,Transparency=.38})
 cfg.SessionHUD=false
 toggle(tab,"Mostrar FPS y tiempo en pantalla","SessionHUD",function(v) hud.Visible=v end)
 tab:CreateToggle({name="Inicio rápido durante esta sesión",value=env.SHQuickIntro==true,forgetState=true,callback=function(v) if running then env.SHQuickIntro=v end end})
 tab:CreateText({name="Inicio rápido",text="Al volver a ejecutar, abre directamente el menú."})
 local dtSum,count,alerted=0,0,false
 bind(RS.RenderStepped,function(dt)
    dtSum,count=dtSum+dt,count+1
    if dtSum<1 then return end
    local fps=math.floor(count/dtSum+.5)
    dtSum,count=0,0
    local elapsed=math.floor(os.clock()-start)
    local clock=string.format("%02d:%02d:%02d",math.floor(elapsed/3600),math.floor(elapsed/60)%60,elapsed%60)
    if hud.Visible then hud.Text="CEN   /   "..fps.." FPS   /   "..clock end
    session:Set(clock)
 end)
end
Settings:CreateButton({name="Unload Script Hub",callback=cleanup})
-- Detect external window unload with a lightweight lifecycle check.
bind(me.CharacterRemoving,function() locked=nil; releaseBoost(); boost.blocked=false; boost.tool=nil; clearBoxes(); clearESP(); restorePrompts(); table.clear(prompts) end)
bind(me.CharacterAdded,function() locked=nil; lastSearch=0; boost.blocked=false; boost.tool=nil end)
bind(P.PlayerRemoving,function(p) friends[p.UserId]=nil; removeESP(p); if locked==p then locked=nil end; if p.Character then for part in pairs(boxes) do if part:IsDescendantOf(p.Character) then restoreBox(part) end end end end)

RS:UnbindFromRenderStep(aimBinding); RS:BindToRenderStep(aimBinding,Enum.RenderPriority.Camera.Value+1,function(dt) if running then local ok=safe("aim",updateAim,dt); if not ok then cfg.AimLock=false; locked=nil end end end)
local frames,elapsed=0,0
bind(RS.RenderStepped,function(dt) frames=frames+1; elapsed=elapsed+dt; if elapsed>=1 then local n=0; for _ in pairs(boxes) do n=n+1 end; status:Set("FPS: "..math.floor(frames/elapsed+.5).." | Hitboxes: "..n.." | Errors: "..totalErrors); boostLabel:Set(boost.status); frames,elapsed=0,0 end end)
local function loop(label,fn,interval,onError) task.spawn(function() while running do if Window.unloaded then cleanup(); break end; local ok=safe(label,fn); if not ok and onError then safe(label.." cleanup",onError) end; task.wait(interval()) end end) end
loop("hitbox",updateBoxes,function() return cfg.Performance and .8 or .4 end,stopBoxes)
loop("ESP",updateESP,function() return not cfg.ESP and .7 or (cfg.Performance and .35 or .15) end,clearESP)
loop("boost",updateBoost,function() return .15 end,function() releaseBoost(); boost.blocked=true; boost.status="Error; paused" end)
-- Admin feed: JSON data only. No remote code execution. Notices and hub close only.
local function setupAdmin()
 local adminName="cesarjoan58"; local feed="https://raw.githubusercontent.com/licestherdiaz2525-commits/Street-life/refs/heads/main/HubCommands.json"
 local tab=Window:CreateTab({name="Hub Info"}); tab:CreateText({name="Hub notices",text="Public JSON messages, warnings and hub close requests. No forced game disconnect."}); local indicator=tab:CreateText({name="Admin feed",text="Waiting"})
 local seen=type(env.SHStreetAdminSeen)=="table" and env.SHStreetAdminSeen or {}; env.SHStreetAdminSeen=seen
 local valid={message=true,warn=true,close=true}
 local function apply(c)
  if type(c)~="table" or type(c.id)~="string" or #c.id==0 or #c.id>100 or c.targetUserId~=me.UserId or not valid[c.action] or type(c.expiresAt)~="number" or type(c.createdAt)~="number" or type(c.message)~="string" or #c.message>400 then return end
  local now=os.time(); if c.expiresAt<=now or c.createdAt>now+60 or c.expiresAt-c.createdAt>3600 or c.expiresAt<=c.createdAt or seen[c.id] then return end
  seen[c.id]=c.expiresAt; notify("SCRIPT HUB | "..c.action,c.message,8); if c.action=="close" then cleanup() end
 end
 task.spawn(function() while running do
  local ok,result=pcall(function() local raw=game:HttpGet(feed.."?t="..os.time()); if #raw>32768 then error("Feed too large") end; return HS:JSONDecode(raw) end)
  if not running then break end; for id,expiry in pairs(seen) do if type(expiry)~="number" or expiry<=os.time() then seen[id]=nil end end
  if ok and type(result)=="table" and result.version==1 and type(result.commands)=="table" then safe("admin status",function() indicator:Set("Connected | "..os.date("%H:%M:%S")) end); for i,c in ipairs(result.commands) do if not running or i>100 then break end; safe("admin command",apply,c) end
  else safe("admin status",function() indicator:Set("Feed unavailable; local functions remain active") end) end
  if running then task.wait(10) end
 end end)
 if me.Name:lower()~=adminName then return end
 local admin=Window:CreateTab({name="Admin"}); admin:CreateText({name="Administrator",text="Prepare JSON for publication to HubCommands.json. No GitHub credentials stored."})
 local input,generated="",nil; local output=admin:CreateText({name="Command status",text=";message USER text | ;warn USER text | ;close USER text"})
 local function show(s) safe("admin UI",function() output:Set(s) end) end
 admin:CreateInput({name="Admin command",placeholder=";warn Username Message",forgetState=true,callback=function(v) input=tostring(v or "") end})
 admin:CreateButton({name="Prepare command",callback=function() generated=nil; local action,target,message=input:match("^%s*;(%a+)%s+([%w_]+)%s+(.+)$"); if not action or not valid[action:lower()] or #message>400 then show("Invalid command"); return end; local ok,id=pcall(function() return P:GetUserIdFromNameAsync(target) end); if not ok then show("Username not found"); return end; local now=os.time(); generated=HS:JSONEncode({version=1,commands={{id=HS:GenerateGUID(false),action=action:lower(),targetUserId=id,message=message,createdAt=now,expiresAt=now+600}}}); show(generated) end})
 admin:CreateButton({name="Copy command JSON",callback=function() if not generated then show("Prepare a command first"); return end; if type(setclipboard)=="function" then safe("clipboard",setclipboard,generated) else print(generated) end end})
end
safe("admin setup",setupAdmin)
notify("SCRIPT HUB V3.7.1","Street Life | Creado por CEN | Uso bajo tu responsabilidad.",6)
