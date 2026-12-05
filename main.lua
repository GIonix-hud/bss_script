local P=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")local U=game:GetService("UserInputService")
local function n(c,p)local o=Instance.new(c)for k,v in pairs(p)do o[k]=v end return o end

local D={["CUB SKINS"]={{"Bee Cub","215–225","4/5"},{"Snow Cub","115–125","4/5"},{"Peppermint Cub","105–115","4/5"},{"Gloomy Cub","54–58","4/5"},{"Noob Cub","38–42","3/5"},{"Gingerbread Cub","31–33","3/5"},{"Petal Cub","27–29","3/5"},{"Doodle Cub","17–19","2/5"},{"Brown Cub","16–18","2/5"},{"Stick Cub","11–12","2/5"},{"Star Cub","8.5–9","3/5"},{"Robo Cub","7.5–8","3/5"}},["HIVE SKINS"]={{"Icy Crowned Hive Skin","35–38","3/5"},{"Wavy Purple Hive Skin","20–22","3/5"},{"Doodle Hive Skin","8–9","2/5"},{"Wavy Cyan Hive Skin","1.5–2","3/5"},{"Wavy Gold Hive Skin","0.75–1","3/5"},{"Wavy Festive Hive Skin","0.25–0.33"},{"Black Hive Skin","0.1–0.15"},{"White Hive Skin","0.1–0.15"},{"Blue Hive Skin","0.05–0.1"},{"Green Hive Skin","0.05–0.1"},{"Pink Hive Skin","0.05–0.1"},{"Red Hive Skin","0.05–0.1"}},["VOUCHERS"]={{"Offline Voucher","24–27"},{"Bear Bee Voucher","9–9.5"},{"Cub Buddy Voucher","7–7.25"},{"Bee Gather Voucher","6–6.25"},{"Convert Speed Voucher","3.75–4"},{"Ticket Voucher","0.9–1"}},["BEES"]={{"Round Basic Bee","5.5–6"},{"Bear Bee Offer","2–2.5"},{"Tabby From Behind","1.5–2"},{"Drooping Stubborn Bee","0.33–0.5"},{"Flying Photon Bee","0.33–0.5"},{"Wobbly Looker Bee","0.33–0.5"},{"4-Pronged Vector Bee","0.25–0.33"},{"Precise Eye","0.25–0.33"},{"Diamond Diamond Bee","0.2–0.25"},{"Shocked Hive Slot","0.2–0.25"},{"Flying Brave Bee","0.15–0.2"},{"Flying Ninja Bee","0.15–0.2"},{"Flying Rad Bee","0.15–0.2"},{"Tabby Scratch","0.15–0.2"},{"Blob Bumble","0.1–0.15"},{"Round Rascal Bee","0.1–0.15"},{"Fuzz Bomb","0.05–0.08"}},["BEARS"]={{"Stranded Sun Bear","14–15"},{"Glowering Gummy Bear","12–13"},{"Sitting Mother Bear","1.5–2"},{"Shy Brown Bear","0.5–0.75"},{"Dapper Bear From Above","0.5–0.66"},{"Sideways Spirit Bear","0.33–0.5"},{"Bomber Bear","0.05–0.1"},{"Squashed Head Bear","0.05–0.1"},{"Stretched Head Bear","0.05–0.1"},{"Chef Hat Polar Bear","0.03–0.05"},{"Honey Bee Bear","0.03–0.05"},{"Panicked Science Bear","0.03–0.05"},{"Sitting Green Shirt Bear","0.03–0.05"},{"Uplooking Bear","0.03–0.05"}},["MOBS"]={{"Small Blue Chick","0.33–0.5"},{"Blue Triangle Critter","0.15–0.2"},{"Orange Leg Critter","0.15–0.2"},{"Purple Pointed Critter","0.15–0.2"},{"Round Green Critter","0.15–0.2"},{"Standing Bean Bug","0.15–0.2"},{"Walking Stick Nymph","0.15–0.2"},{"Flying Magenta Critter","0.05–0.1"},{"Forward Facing Spider","0.05–0.1"},{"Left Facing Ant","0.05–0.1"},{"Little Scorpion","0.05–0.1"},{"Right Facing Stump Snail","0.05–0.1"},{"Coiled Snake","0.03–0.05"},{"Forward Facing Aphid","0.03–0.05"},{"Happy Fish","0.03–0.05"},{"Menacing Mantis","0.03–0.05"},{"Standing Caterpillar","0.03–0.05"},{"Tadpole","0.03–0.05"}},["STAR SIGNS"]={{"Aquarius Star Sign","1"},{"Aries Star Sign","1"},{"Cancer Star Sign","1"},{"Capricorn Star Sign","1"},{"Gemini Star Sign","1"},{"Leo Star Sign","1"},{"Libra Star Sign","1"},{"Pisces Star Sign","1"},{"Sagittarius Star Sign","1"},{"Scorpio Star Sign","1"},{"Taurus Star Sign","1"},{"Virgo Star Sign","1"}},["SERVICES"]={{"Debug Wax","≥260"},{"Glitched Drives (1x)","2.5–3"},{"Tadpole Alt (24 Hours)","2–3"},{"Turpentine","1.5–2"},{"Fuzzy Alt (30-45 Minutes)","1–1.5"},{"Caustic Waxes (3-4 Waxes)","1"},{"Colored Drives (9-10x)","1","3/5"},{"Nectar Shower Vial (1-2 Vials)","1"},{"Sprouts (50-55x)","1"},{"Swirled Waxes (3-4 Waxes)","1"},{"Gumdrops (30-45...)","0.75–1"}},["BEESMAS"]={{"Flying Festive Bee","0.75–1"},{"Party Robo Bear","0.75–1"},{"Festive Pea","0.33–0.5"},{"Festive Pufferfish","0.2–0.25"},{"Blue Beesmas Light","0.1–0.15"},{"Green Beesmas Light","0.1–0.15"},{"Red Beesmas Light","0.1–0.15"},{"Yellow Beesmas Light","0.1–0.15"},{"Critter In A Stocking","0.05–0.1"},{"Flying Bee Bear","0–0.03"},{"BBM From Below","TBD"}},["MUSHROOMS"]={{"Prismatic Mushroom","0.75–1"},{"Chanterelle Mushroom","0.15–0.2"},{"Morel Mushroom","0.15–0.2"},{"Oiler Mushroom","0.15–0.2"},{"Shiitake Mushroom","0.15–0.2"},{"Black Truffle Mushroom","0.1–0.15"},{"Fly Agaric Mushroom","0.05–0.1"},{"Porcini Mushroom","0.05–0.1"},{"White Button Mushroom","0.03–0.05"},{"Spore Covered Puffshroom","0–0.03"}},["ART"]={{"Nessie","35–40"},{"Ionic Column Base","20–22"},{"Ionic Column Top","20–22"},{"Ionic Column Middle","5–6"},{"Abstract Color Painting","3.5–4"},{"Pearl Girl","0.5–1"},{"Banana Painting","0.25–0.33"},{"Prism Painting","0.25–0.33"},{"Orange Green Tri Deco","0.15–0.2"},{"Orange Step Array","0.1–0.15"},{"Moai","0.05–0.1"},{"Red Doodle Person","0–0.05"}},["STAMPS"]={{"Pepper Patch Stamp","2.5–3"},{"Pine Tree Forest Stamp","2.5–3"},{"Rose Field Stamp","0.5–0.75"},{"Spider Field Stamp","0.5–0.75"},{"Bamboo Field Stamp","0.33–0.5"},{"Blue Flower Field Stamp","0.33–0.5"},{"Cactus Field Stamp","0.33–0.5"},{"Clover Field Stamp","0.33–0.5"},{"Coconut Field Stamp","0.33–0.5"},{"Dandelion Field Stamp","0.33–0.5"},{"Mountain Top Field Stamp","0.33–0.5"},{"Mushroom Field Stamp","0.33–0.5"},{"Pineapple Patch Stamp","0.33–0.5"},{"Pumpkin Patch Stamp","0.33–0.5"},{"Strawberry Field Stamp","0.33–0.5"},{"Stump Field Stamp","0.33–0.5"},{"Sunflower Field Stamp","0.33–0.5"},{"Hub Field Stamp","0.25–0.33"},{"Ant Field Stamp","0.2–0.25"}},["GEMS"]={{"Royal Symbol","9–10"},{"Left Gold Swirl Fleuron","1.5–2"},{"Left Mythic Gem Fleuron","1.5–2"},{"Left Shining Diamond Fleuron","1.5–2"},{"Right Gold Swirl Fleuron","1.5–2"},{"Right Mythic Gem Fleuron","1.5–2"},{"Right Shining Diamond Fleuron","1.5–2"},{"Mythic M","0.15–0.2"},{"Purple Fleuron","0.15–0.2"},{"Royal Bear","0.15–0.2"},{"Cyan Decorative Marble","0.05–0.1"},{"Blue And Green Marble","0–0.05"},{"Diamond Cluster","0–0.05"},{"Diamond Trim","0–0.05"},{"Orange Swirled Marble","0–0.05"},{"Yellow Swirled Marble","0–0.05"}},["NECTAR ICONS"]={{"Comforting Nectar Icon","0.25–0.33"},{"Invigorating Nectar Icon","0.25–0.33"},{"Motivating Nectar Icon","0.25–0.33"},{"Refreshing Nectar Icon","0.25–0.33"},{"Satisfying Nectar Icon","0.25–0.33"}},["FLOWERS"]={{"Purple 4-Point Flower","0.25–0.33"},{"Small Dandelion","0.03–0.05"},{"Small Pink Tulip","0.03–0.05"},{"Small Tickseed","0.03–0.05"},{"Small White Daisy","0.03–0.05"}},["TOOLS"]={{"Gummyballer","0.25–0.33"},{"Clippers","0.2–0.25"},{"Electro-Magnet","0.2–0.25"},{"Magnet","0.2–0.25"},{"Pulsar","0.2–0.25"},{"Rake","0.2–0.25"},{"Scissors","0.2–0.25"},{"Scooper","0.2–0.25"},{"Scythe","0.2–0.25"},{"Spark Staff","0.2–0.25"},{"Super-Scooper","0.2–0.25"},{"Vacuum","0.2–0.25"},{"Honey Dipper","0.15–0.2"},{"Golden Rake","0.1–0.15"},{"Bubble Wand","0.05–0.1"},{"Dark Scythe","0.03–0.05"},{"Porcelain Dipper","0.03–0.05"},{"Tide Popper","0.03–0.05"},{"Petal Wand","0–0.03"}},["LEAVES"]={{"Blowing Leaf","0–0.03"},{"Cordate Leaf","0–0.03"},{"Cunate Leaf","0–0.03"},{"Elliptic Leaf","0–0.03"},{"Hastate Leaf","0–0.03"},{"Lanceolate Leaf","0–0.03"},{"Lyrate Leaf","0–0.03"},{"Oblique Leaf","0–0.03"},{"Reniform Leaf","0–0.03"},{"Rhomboid Leaf","0–0.03"},{"Spatulate Leaf","0–0.03"}},["MISC"]={{"Cyan Hilted Sword","4–4.5"},{"Wall Crack","2–3"},{"Eviction","1.5–2"},{"Auryn","1–1.5"},{"Tornado","0.75–1"},{"Glowing Smile","0.33–0.5"},{"Black Diamond","0.33–0.4"},{"Black Star","0.33–0.4"},{"Dark Flame","0.33–0.4"},{"Cool Backpack","0.25–0.33"},{"Hourglass","0.25–0.33"},{"Jack-O'-Lantern","0.25–0.33"},{"Robot Head","0.25–0.33"},{"Taunting Doodle Person","0.25–0.33"},{"Yellow Sticky Hand","0.25–0.33"},{"Cyan Star","0.2–0.25"},{"Palm Tree","0.2–0.25"},{"Prehistoric Hand","0.2–0.25"},{"Shining Star","0.2–0.25"},{"Shining Halo","0.15–0.2"},{"Prehistoric Boar","0.1–0.15"},{"AFK","0.05–0.1"},{"Grey Raining Cloud","0.05–0.1"},{"Lightning","0.05–0.1"},{"Saturn","0.05–0.1"},{"Small Shield","0.05–0.1"},{"Tiny House","0.05–0.1"},{"Waxing Crescent Moon","0.05–0.1"},{"Wishbone","0.05–0.1"},{"Yellow Left Arrow","0.05–0.1"},{"Red Wailing Cry","0.05–0.08"},{"Shrugging Heart","0.05–0.08"},{"Standing Beekeeper","0.05–0.08"},{"TNT","0.05–0.08"},{"Barcode","0.03–0.05"},{"Doodle S","0.03–0.05"},{"Eighth Note","0.03–0.05"},{"Fork And Knife","0.03–0.05"},{"Grey Diamond Logo","0.03–0.05"},{"Pale Heart","0.03–0.05"},{"Peace Sign Hand","0.03–0.05"},{"Pink Chair","0.03–0.05"},{"Pink Cupcake","0.03–0.05"},{"Red Palm Hand","0.03–0.05"},{"Silly Tongue","0.03–0.05"},{"Simple Mountain","0.03–0.05"},{"Small Flame","0.03–0.05"},{"Theatrical Intruder","0.03–0.05"},{"Thumbs Up Hand","0.03–0.05"},{"Triple Exclamation","0.03–0.05"},{"White Flag","0.03–0.05"},{"Window","0.03–0.05"},{"Yellow Right Arrow","0.03–0.05"},{"Waving Townsperson","0–0.05"},{"Alert Icon","0–0.03"},{"Atom Symbol","0–0.03"},{"Baseball Swing","0–0.03"},{"Blue Square","0–0.03"},{"Built Ship","0–0.03"},{"Classic Killroy","0–0.03"},{"Colorful Buttons","0–0.03"},{"Cop And Robber","0–0.03"},{"Desperate Booth","0–0.03"},{"Evil Pig","0–0.03"},{"Giraffe","0–0.03"},{"Green Check Mark","0–0.03"},{"Green Circle","0–0.03"},{"Green Plus Sign","0–0.03"},{"Green Sell","0–0.03"},{"Grey Shape Companion","0–0.03"},{"Interrobang Block","0–0.03"},{"Killroy With Hair","0–0.03"},{"Launching Rocket","0–0.03"},{"Orphan Dog","0–0.03"},{"Pizza Delivery Man","0–0.03"},{"Pyramid","0–0.03"},{"Red X","0–0.03"},{"Rhubarb","0–0.03"},{"Rubber Duck","0–0.03"},{"Simple Cloud","0–0.03"},{"Simple Skyscraper","0–0.03"},{"Simple Sun","0–0.03"},{"Sprout","0–0.03"},{"Tough Potato","0–0.03"},{"Traffic Light","0–0.03"},{"Yellow Coffee Mug","0–0.03"},{"Yellow Hi","0–0.03"},{"Yellow Umbrella","0–0.03"},{"Yellow Walking Wiggly Person","0–0.03"},{"Young Elf","0–0.03"}}}

local G=n("ScreenGui",{Name="BSS_UI",ResetOnSpawn=false,Parent=P})
local M=n("Frame",{Size=UDim2.new(0,750,0,500),Position=UDim2.new(0.5,-375,0.5,-250),BackgroundColor3=Color3.fromRGB(18,18,18),Visible=false,Active=true,Draggable=true,Parent=G})
n("UICorner",{CornerRadius=UDim.new(0,8),Parent=M})

U.InputBegan:Connect(function(i,g)if not g and i.KeyCode==Enum.KeyCode.RightControl then M.Visible=not M.Visible end end)

-- Шапка
local H=n("Frame",{Size=UDim2.new(1,0,0,40),BackgroundTransparency=1,Parent=M})
n("TextLabel",{Size=UDim2.new(1,-100,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,Text="Gionix hub",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,Parent=H})
local Gear=n("TextButton",{Size=UDim2.new(0,30,0,30),Position=UDim2.new(1,-75,0,5),BackgroundColor3=Color3.fromRGB(60,60,70),Text="⚙️",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=16,Parent=M})
n("UICorner",{CornerRadius=UDim.new(0,4),Parent=Gear})
local C=n("TextButton",{Size=UDim2.new(0,30,0,30),Position=UDim2.new(1,-35,0,5),BackgroundColor3=Color3.fromRGB(200,50,50),Text="X",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,Parent=M})
n("UICorner",{CornerRadius=UDim.new(0,4),Parent=C})
C.MouseButton1Click:Connect(function()M.Visible=false end)

-- Растягивание
local RZ=n("TextButton",{Size=UDim2.new(0,15,0,15),Position=UDim2.new(1,-15,1,-15),BackgroundColor3=Color3.fromRGB(60,60,70),Text="◢",TextColor3=Color3.new(1,1,1),TextSize=10,Parent=M})
n("UICorner",{CornerRadius=UDim.new(0,4),Parent=RZ})
local dragR, sSize, sPosR
RZ.MouseButton1Down:Connect(function() dragR=true; sSize=M.AbsoluteSize; sPosR=U:GetMouseLocation() end)
U.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragR=false end end)
U.InputChanged:Connect(function(i)
    if dragR and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
        local d=U:GetMouseLocation()-sPosR
        M.Size=UDim2.new(0,math.max(500, sSize.X+d.X),0,math.max(350, sSize.Y+d.Y))
    end
end)

-- Левая панель
local S=n("Frame",{Size=UDim2.new(0,200,1,-40),Position=UDim2.new(0,0,0,40),BackgroundColor3=Color3.fromRGB(25,25,25),Parent=M})
n("UICorner",{CornerRadius=UDim.new(0,8),Parent=S})
n("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,80),BackgroundColor3=Color3.fromRGB(40,40,40),BorderSizePixel=0,Parent=S})
local Pr=n("Frame",{Size=UDim2.new(1,-20,0,70),Position=UDim2.new(0,10,0,10),BackgroundTransparency=1,Parent=S})
n("ImageLabel",{Size=UDim2.new(0,50,0,50),Position=UDim2.new(0,0,0,10),BackgroundColor3=Color3.fromRGB(50,50,60),Image="rbxassetid://6035047409",Parent=Pr})
n("TextLabel",{Size=UDim2.new(1,-60,0,20),Position=UDim2.new(0,60,0,15),BackgroundTransparency=1,Text="Gionix hub",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,Parent=Pr})
n("TextLabel",{Size=UDim2.new(1,-60,0,20),Position=UDim2.new(0,60,0,35),BackgroundTransparency=1,Text="Трейд-помощник",TextColor3=Color3.fromRGB(150,150,150),Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,Parent=Pr})
local Sc=n("ScrollingFrame",{Size=UDim2.new(1,0,1,-150),Position=UDim2.new(0,0,0,85),BackgroundTransparency=1,ScrollBarThickness=4,CanvasSize=UDim2.new(0,0,0,0),Parent=S})
n("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=Sc})
n("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),Parent=Sc})
local CB=n("TextButton",{Size=UDim2.new(1,-20,0,40),Position=UDim2.new(0,10,1,-50),BackgroundColor3=Color3.fromRGB(45,120,255),Text="  Калькулятор",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,Parent=S})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=CB})

-- Правая панель (Исправлено Parent=M)
local Ma=n("Frame",{Size=UDim2.new(1,-200,1,-40),Position=UDim2.new(0,200,0,40),BackgroundTransparency=1,Parent=M})
local Sb=n("Frame",{Size=UDim2.new(1,-20,0,40),Position=UDim2.new(0,10,0,10),BackgroundColor3=Color3.fromRGB(30,30,30),Parent=Ma})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=Sb})
local Se=n("TextBox",{Size=UDim2.new(1,-40,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,PlaceholderText="Поиск...",TextColor3=Color3.new(1,1,1),PlaceholderColor3=Color3.fromRGB(120,120,120),Font=Enum.Font.Gotham,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,Parent=Sb})

local Ls=n("ScrollingFrame",{Size=UDim2.new(1,-20,1,-65),Position=UDim2.new(0,10,0,55),BackgroundTransparency=1,ScrollBarThickness=4,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(0,0,0,0),Parent=Ma})
local Gr=n("UIGridLayout",{CellSize=UDim2.new(0,260,0,70),CellPadding=UDim2.new(0,10,0,10),SortOrder=Enum.SortOrder.LayoutOrder,Parent=Ls})

-- Экран настроек
local SetF=n("Frame",{Size=UDim2.new(1,-20,1,-20),Position=UDim2.new(0,10,0,10),BackgroundColor3=Color3.fromRGB(25,25,30),Visible=false,Parent=Ma})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=SetF})
n("TextLabel",{Size=UDim2.new(1,0,0,40),BackgroundTransparency=1,Text="Настройки",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=18,Parent=SetF})
local ThemeBtn=n("TextButton",{Size=UDim2.new(1,-20,0,40),Position=UDim2.new(0,10,0,50),BackgroundColor3=Color3.fromRGB(40,40,50),Text="Темы",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,Parent=SetF})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=ThemeBtn})
local PurpleBtn=n("TextButton",{Size=UDim2.new(1,-20,0,40),Position=UDim2.new(0,10,0,100),BackgroundColor3=Color3.fromRGB(130,60,200),Text="Purple Theme",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,Visible=false,Parent=SetF})
n("UICorner",{CornerRadius=UDim.new(0,6),Parent=PurpleBtn})

-- Логика калькулятора
local CS=n("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Visible=false,Parent=Ma})
local O,L={},{}
local function A(p)
    if not p or p=="" or p=="TBD" then return 0 end
    p=p:gsub("–","-"):gsub("≥","")
    local l,u=p:match("([%d%.]+)%-([%d%.]+)")
    if l and u then return (tonumber(l)+tonumber(u))/2 end
    local s=p:match("([%d%.]+)")
    return s and tonumber(s) or 0
end

-- ТЕМЫ
local function applyTheme(theme)
    if theme == "purple" then
        M.BackgroundColor3 = Color3.fromRGB(30,20,40)
        S.BackgroundColor3 = Color3.fromRGB(40,25,60)
        CB.BackgroundColor3 = Color3.fromRGB(120,50,200)
        Sb.BackgroundColor3 = Color3.fromRGB(40,25,60)
        for _,child in ipairs(Sc:GetChildren()) do if child:IsA("TextButton") then child.BackgroundColor3=Color3.fromRGB(40,25,60) end end
    else
        M.BackgroundColor3 = Color3.fromRGB(18,18,18)
        S.BackgroundColor3 = Color3.fromRGB(25,25,25)
        CB.BackgroundColor3 = Color3.fromRGB(45,120,255)
        Sb.BackgroundColor3 = Color3.fromRGB(30,30,30)
        for _,child in ipairs(Sc:GetChildren()) do if child:IsA("TextButton") then child.BackgroundColor3=Color3.fromRGB(30,30,30) end end
    end
end

ThemeBtn.MouseButton1Click:Connect(function() PurpleBtn.Visible = not PurpleBtn.Visible end)
PurpleBtn.MouseButton1Click:Connect(function() applyTheme("purple"); SetF.Visible = false; Ls.Visible = true; Sb.Visible = true end)

Gear.MouseButton1Click:Connect(function() 
    SetF.Visible = not SetF.Visible
    Ls.Visible = not SetF.Visible
    Sb.Visible = not SetF.Visible
    CS.Visible = false 
end)

-- Отрисовка Калькулятора
local CSb, F1, F2, Sc1, Sc2, T1, T2, ResF
local function BuildCalc()
    CS:ClearAllChildren()
    
    -- Поиск в калькуляторе
    CSb=n("Frame",{Size=UDim2.new(1,0,0,30),BackgroundColor3=Color3.fromRGB(30,30,30),Parent=CS})
    n("UICorner",{CornerRadius=UDim.new(0,6),Parent=CSb})
    local CSe=n("TextBox",{Size=UDim2.new(1,-20,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,PlaceholderText="Поиск для добавления...",TextColor3=Color3.new(1,1,1),Font=Enum.Font.Gotham,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,Parent=CSb})
    
    -- Панели Offering / Looking For (по умолчанию видны)
    F1=n("Frame",{Size=UDim2.new(0.5,-15,1,-40),Position=UDim2.new(0,10,0,40),BackgroundColor3=Color3.fromRGB(25,25,30),Parent=CS})
    n("UICorner",{CornerRadius=UDim.new(0,6),Parent=F1})
    local H1=n("Frame",{Size=UDim2.new(1,0,0,30),BackgroundColor3=Color3.fromRGB(220,50,50),Parent=F1})
    n("UICorner",{CornerRadius=UDim.new(0,6),Parent=H1})
    n("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="Offering",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,Parent=H1})
    local Clr1=n("TextButton",{Size=UDim2.new(0,50,0,20),Position=UDim2.new(1,-55,0,5),BackgroundColor3=Color3.fromRGB(150,30,30),Text="Clear",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,Parent=H1})
    n("UICorner",{CornerRadius=UDim.new(0,4),Parent=Clr1})
    Clr1.MouseButton1Click:Connect(function() O={}; UpdateCalcLists() end)

    Sc1=n("ScrollingFrame",{Size=UDim2.new(1,-10,1,-70),Position=UDim2.new(0,5,0,35),BackgroundTransparency=1,ScrollBarThickness=2,CanvasSize=UDim2.new(0,0,0,0),Parent=F1})
    n("UIGridLayout",{CellSize=UDim2.new(0,35,0,35),CellPadding=UDim2.new(0,5,0,5),Parent=Sc1})
    T1=n("TextLabel",{Size=UDim2.new(1,-10,0,25),Position=UDim2.new(0,5,1,-30),BackgroundTransparency=1,Text="Total: 0.00 Signs",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Right,Parent=F1})

    F2=n("Frame",{Size=UDim2.new(0.5,-15,1,-40),Position=UDim2.new(0.5,5,0,40),BackgroundColor3=Color3.fromRGB(25,25,30),Parent=CS})
    n("UICorner",{CornerRadius=UDim.new(0,6),Parent=F2})
    local H2=n("Frame",{Size=UDim2.new(1,0,0,30),BackgroundColor3=Color3.fromRGB(50,200,50),Parent=F2})
    n("UICorner",{CornerRadius=UDim.new(0,6),Parent=H2})
    n("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="Looking For",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,Parent=H2})
    local Clr2=n("TextButton",{Size=UDim2.new(0,50,0,20),Position=UDim2.new(1,-55,0,5),BackgroundColor3=Color3.fromRGB(30,150,30),Text="Clear",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,Parent=H2})
    n("UICorner",{CornerRadius=UDim.new(0,4),Parent=Clr2})
    Clr2.MouseButton1Click:Connect(function() L={}; UpdateCalcLists() end)

    Sc2=n("ScrollingFrame",{Size=UDim2.new(1,-10,1,-70),Position=UDim2.new(0,5,0,35),BackgroundTransparency=1,ScrollBarThickness=2,CanvasSize=UDim2.new(0,0,0,0),Parent=F2})
    n("UIGridLayout",{CellSize=UDim2.new(0,35,0,35),CellPadding=UDim2.new(0,5,0,5),Parent=Sc2})
    T2=n("TextLabel",{Size=UDim2.new(1,-10,0,25),Position=UDim2.new(0,5,1,-30),BackgroundTransparency=1,Text="Total: 0.00 Signs",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Right,Parent=F2})

    -- Панель результатов поиска (скрыта по умолчанию)
    ResF=n("Frame",{Size=UDim2.new(1,-20,1,-40),Position=UDim2.new(0,10,0,40),BackgroundColor3=Color3.fromRGB(25,25,30),Visible=false,Parent=CS})
    n("UICorner",{CornerRadius=UDim.new(0,6),Parent=ResF})
    local RSc=n("ScrollingFrame",{Size=UDim2.new(1,-10,1,-10),Position=UDim2.new(0,5,0,5),BackgroundTransparency=1,ScrollBarThickness=2,CanvasSize=UDim2.new(0,0,0,0),Parent=ResF})
    local RG=n("UIGridLayout",{CellSize=UDim2.new(0,260,0,50),CellPadding=UDim2.new(0,10,0,10),Parent=RSc})
    
    -- Обработка ввода в поиск
    CSe:GetPropertyChangedSignal("Text"):Connect(function()
        local txt = CSe.Text:lower()
        if txt == "" then
            F1.Visible=true; F2.Visible=true; ResF.Visible=false
            UpdateCalcLists()
        else
            F1.Visible=false; F2.Visible=false; ResF.Visible=true
            RSc:ClearAllChildren()
            n("UIGridLayout",{CellSize=UDim2.new(0,260,0,50),CellPadding=UDim2.new(0,10,0,10),Parent=RSc})
            local res={}
            for _,v in pairs(D) do for _,i in ipairs(v) do if i[1]:lower():find(txt) then table.insert(res,i) end end end
            for _,v in ipairs(res) do
                local Crd=n("Frame",{BackgroundColor3=Color3.fromRGB(35,35,40),Parent=RSc})
                n("UICorner",{CornerRadius=UDim.new(0,6),Parent=Crd})
                n("TextLabel",{Size=UDim2.new(1,-100,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,Text=v[1],TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,Parent=Crd})
                local B1=n("TextButton",{Size=UDim2.new(0,25,0,25),Position=UDim2.new(1,-60,0.5,-12.5),BackgroundColor3=Color3.fromRGB(220,50,50),Text="O",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,Parent=Crd})
                n("UICorner",{CornerRadius=UDim.new(0,4),Parent=B1})
                B1.MouseButton1Click:Connect(function()table.insert(O,v); UpdateCalcLists(); CSe.Text="" end)
                local B2=n("TextButton",{Size=UDim2.new(0,25,0,25),Position=UDim2.new(1,-30,0.5,-12.5),BackgroundColor3=Color3.fromRGB(50,200,50),Text="L",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,Parent=Crd})
                n("UICorner",{CornerRadius=UDim.new(0,4),Parent=B2})
                B2.MouseButton1Click:Connect(function()table.insert(L,v); UpdateCalcLists(); CSe.Text="" end)
            end
            task.wait() RSc.CanvasSize=UDim2.new(0,0,0,RG.AbsoluteContentSize.Y)
        end
    end)
    
    UpdateCalcLists()
end

function UpdateCalcLists()
    if not Sc1 or not Sc2 then return end
    Sc1:ClearAllChildren(); n("UIGridLayout",{CellSize=UDim2.new(0,35,0,35),CellPadding=UDim2.new(0,5,0,5),Parent=Sc1})
    Sc2:ClearAllChildren(); n("UIGridLayout",{CellSize=UDim2.new(0,35,0,35),CellPadding=UDim2.new(0,5,0,5),Parent=Sc2})
    
    local t1,t2=0,0
    for i,v in ipairs(O) do
        t1=t1+A(v[2])
        local Sl=n("Frame",{BackgroundColor3=Color3.fromRGB(40,40,45),Parent=Sc1})
        n("UICorner",{CornerRadius=UDim.new(0,4),Parent=Sl})
        n("TextLabel",{Size=UDim2.new(1,-4,1,-4),Position=UDim2.new(0,2,0,2),BackgroundTransparency=1,Text=v[1]:sub(1,4).."..",TextColor3=Color3.new(1,1,1),Font=Enum.Font.Gotham,TextSize=9,TextWrapped=true,Parent=Sl})
        local R=n("TextButton",{Size=UDim2.new(0,15,0,15),Position=UDim2.new(1,-17,1,-17),BackgroundColor3=Color3.fromRGB(200,50,50),Text="x",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=10,Parent=Sl})
        n("UICorner",{CornerRadius=UDim.new(1,0),Parent=R})
        R.MouseButton1Click:Connect(function()table.remove(O,i);UpdateCalcLists() end)
    end
    for i,v in ipairs(L) do
        t2=t2+A(v[2])
        local Sl=n("Frame",{BackgroundColor3=Color3.fromRGB(40,40,45),Parent=Sc2})
        n("UICorner",{CornerRadius=UDim.new(0,4),Parent=Sl})
        n("TextLabel",{Size=UDim2.new(1,-4,1,-4),Position=UDim2.new(0,2,0,2),BackgroundTransparency=1,Text=v[1]:sub(1,4).."..",TextColor3=Color3.new(1,1,1),Font=Enum.Font.Gotham,TextSize=9,TextWrapped=true,Parent=Sl})
        local R=n("TextButton",{Size=UDim2.new(0,15,0,15),Position=UDim2.new(1,-17,1,-17),BackgroundColor3=Color3.fromRGB(200,50,50),Text="x",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=10,Parent=Sl})
        n("UICorner",{CornerRadius=UDim.new(1,0),Parent=R})
        R.MouseButton1Click:Connect(function()table.remove(L,i);UpdateCalcLists() end)
    end
    if T1 and T2 then
        T1.Text="Total: "..string.format("%.2f",t1).." Signs"
        T2.Text="Total: "..string.format("%.2f",t2).." Signs"
    end
    task.wait() if Sc1 then Sc1.CanvasSize=UDim2.new(0,0,0,Sc1.UIListLayout.AbsoluteContentSize.Y+50) end
    task.wait() if Sc2 then Sc2.CanvasSize=UDim2.new(0,0,0,Sc2.UIListLayout.AbsoluteContentSize.Y+50) end
end

-- Рендер стикеров
local function R(it)
    Ls:ClearAllChildren()
    n("UIGridLayout",{CellSize=UDim2.new(0,260,0,70),CellPadding=UDim2.new(0,10,0,10),SortOrder=Enum.SortOrder.LayoutOrder,Parent=Ls})
    for _,v in ipairs(it) do
        local Crd=n("Frame",{BackgroundColor3=Color3.fromRGB(30,30,30),Parent=Ls})
        n("UICorner",{CornerRadius=UDim.new(0,6),Parent=Crd})
        local I=n("ImageLabel",{Size=UDim2.new(0,40,0,40),Position=UDim2.new(0,10,0.5,-20),BackgroundColor3=Color3.fromRGB(50,50,50),Image=v[4] or "rbxassetid://6035047409",Parent=Crd})
        n("UICorner",{CornerRadius=UDim.new(0,4),Parent=I})
        n("TextLabel",{Size=UDim2.new(1,-130,0,20),Position=UDim2.new(0,60,0,15),BackgroundTransparency=1,Text=v[1],TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,TextXAlignment=Enum.TextXAlignment.Left,Parent=Crd})
        n("TextLabel",{Size=UDim2.new(1,-130,0,20),Position=UDim2.new(0,60,0,35),BackgroundTransparency=1,Text=v[2].." Signs",TextColor3=Color3.fromRGB(200,200,200),Font=Enum.Font.Gotham,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left,Parent=Crd})
        
        local B1=n("TextButton",{Size=UDim2.new(0,25,0,25),Position=UDim2.new(1,-60,0.5,-12.5),BackgroundColor3=Color3.fromRGB(220,50,50),Text="O",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,Parent=Crd})
        n("UICorner",{CornerRadius=UDim.new(0,4),Parent=B1})
        B1.MouseButton1Click:Connect(function()table.insert(O,v); if CS.Visible then UpdateCalcLists() end end)
        local B2=n("TextButton",{Size=UDim2.new(0,25,0,25),Position=UDim2.new(1,-30,0.5,-12.5),BackgroundColor3=Color3.fromRGB(50,200,50),Text="L",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,Parent=Crd})
        n("UICorner",{CornerRadius=UDim.new(0,4),Parent=B2})
        B2.MouseButton1Click:Connect(function()table.insert(L,v); if CS.Visible then UpdateCalcLists() end end)
    end
end

local Cc
for k,v in pairs(D) do
    local B=n("TextButton",{Size=UDim2.new(1,0,0,36),BackgroundColor3=Color3.fromRGB(30,30,30),Text="  "..k,TextColor3=Color3.fromRGB(200,200,200),Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,Parent=Sc})
    n("UICorner",{CornerRadius=UDim.new(0,6),Parent=B})
    B.MouseButton1Click:Connect(function()
        if Cc then Cc.BackgroundColor3=Color3.fromRGB(30,30,30); Cc.TextColor3=Color3.fromRGB(200,200,200) end
        B.BackgroundColor3=Color3.fromRGB(45,120,255); B.TextColor3=Color3.new(1,1,1); Cc=B
        CS.Visible=false; SetF.Visible=false; Ls.Visible=true; Sb.Visible=true; R(v)
    end)
end

CB.MouseButton1Click:Connect(function()
    if Cc then Cc.BackgroundColor3=Color3.fromRGB(30,30,30); Cc.TextColor3=Color3.fromRGB(200,200,200) end
    Cc=nil; SetF.Visible=false; CS.Visible=true; Ls.Visible=false; Sb.Visible=false
    if not CSb then BuildCalc() else UpdateCalcLists() end
end)

-- Поиск
Se:GetPropertyChangedSignal("Text"):Connect(function()
    SetF.Visible=false; CS.Visible=false; Sb.Visible=true; Ls.Visible=true
    local t=Se.Text:lower()
    if t=="" then
        if Cc then for k,v in pairs(D) do if Cc.Text=="  "..k then R(v); break end end
        else Ls:ClearAllChildren(); n("UIGridLayout",{CellSize=UDim2.new(0,260,0,70),CellPadding=UDim2.new(0,10,0,10),SortOrder=Enum.SortOrder.LayoutOrder,Parent=Ls}) end
    else
        if Cc then Cc.BackgroundColor3=Color3.fromRGB(30,30,30); Cc.TextColor3=Color3.fromRGB(200,200,200); Cc=nil end
        local r={}
        for _,v in pairs(D) do for _,i in ipairs(v) do if i[1]:lower():find(t) then table.insert(r,i) end end end
        R(r)
    end
end)
