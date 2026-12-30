-- Sustituye la introducción anterior completa. Usa me, pg y env del encabezado.
do
    local servidor = "Script Hub"
    local canal = "# bienvenida"
    local reducirMovimiento = false

    local function bienvenida()
        if env.SHQuickIntro then return end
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
        if not gui.Parent then return end
        local t=salir and .14 or .35
        animar(panel,t,{GroupTransparency=1})
        animar(omitir,t,{TextTransparency=1})
        animar(fondo,t,{BackgroundTransparency=1})
        task.wait(t)
        gui:Destroy()
    end
    local ok,err=pcall(bienvenida)
    if not ok then
        local g=pg:FindFirstChild("SH_Street_Startup")
        if g then g:Destroy() end
        warn(tostring(err))
    end
end
