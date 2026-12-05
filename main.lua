local P=game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local function n(c,p)local o=Instance.new(c)for k,v in pairs(p)do o[k]=v end return o end

local D = {
    ["CUB SKINS"] = {{"Bee Cub","215–225","4/5"},{"Snow Cub","115–125","4/5"},{"Peppermint Cub","105–115","4/5"},{"Gloomy Cub","54–58","4/5"},{"Noob Cub","38–42","3/5"},{"Gingerbread Cub","31–33","3/5"},{"Petal Cub","27–29","3/5"},{"Doodle Cub","17–19","2/5"},{"Brown Cub","16–18","2/5"},{"Stick Cub","11–12","2/5"},{"Star Cub","8.5–9","3/5"},{"Robo Cub","7.5–8","3/5"}},
    ["HIVE SKINS"] = {{"Icy Crowned Hive Skin","35–38","3/5"},{"Wavy Purple Hive Skin","20–22","3/5"},{"Doodle Hive Skin","8–9","2/5"},{"Wavy Cyan Hive Skin","1.5–2","3/5"},{"Wavy Gold Hive Skin","0.75–1","3/5"},{"Wavy Festive Hive Skin","0.25–0.33"},{"Black Hive Skin","0.1–0.15"},{"White Hive Skin","0.1–0.15"},{"Blue Hive Skin","0.05–0.1"},{"Green Hive Skin","0.05–0.1"},{"Pink Hive Skin","0.05–0.1"},{"Red Hive Skin","0.05–0.1"}},
    ["VOUCHERS"] = {{"Offline Voucher","24–27"},{"Bear Bee Voucher","9–9.5"},{"Cub Buddy Voucher","7–7.25"},{"Bee Gather Voucher","6–6.25"},{"Convert Speed Voucher","3.75–4"},{"Ticket Voucher","0.9–1"}},
    ["BEES"] = {{"Round Basic Bee","5.5–6"},{"Bear Bee Offer","2–2.5"},{"Tabby From Behind","1.5–2"},{"Drooping Stubborn Bee","0.33–0.5"},{"Flying Photon Bee","0.33–0.5"},{"Wobbly Looker Bee","0.33–0.5"},{"4-Pronged Vector Bee","0.25–0.33"},{"Precise Eye","0.25–0.33"},{"Diamond Diamond Bee","0.2–0.25"},{"Shocked Hive Slot","0.2–0.25"},{"Flying Brave Bee","0.15–0.2"},{"Flying Ninja Bee","0.15–0.2"},{"Flying Rad Bee","0.15–0.2"},{"Tabby Scratch","0.15–0.2"},{"Blob Bumble","0.1–0.15"},{"Round Rascal Bee","0.1–0.15"},{"Fuzz Bomb","0.05–0.08"}},
    ["BEARS"] = {{"Stranded Sun Bear","14–15"},{"Glowering Gummy Bear","12–13"},{"Sitting Mother Bear","1.5–2"},{"Shy Brown Bear","0.5–0.75"},{"Dapper Bear From Above","0.5–0.66"},{"Sideways Spirit Bear","0.33–0.5"},{"Bomber Bear","0.05–0.1"},{"Squashed Head Bear","0.05–0.1"},{"Stretched Head Bear","0.05–0.1"},{"Chef Hat Polar Bear","0.03–0.05"},{"Honey Bee Bear","0.03–0.05"},{"Panicked Science Bear","0.03–0.05"},{"Sitting Green Shirt Bear","0.03–0.05"},{"Uplooking Bear","0.03–0.05"}},
    ["MOBS"] = {{"Small Blue Chick","0.33–0.5"},{"Blue Triangle Critter","0.15–0.2"},{"Orange Leg Critter","0.15–0.2"},{"Purple Pointed Critter","0.15–0.2"},{"Round Green Critter","0.15–0.2"},{"Standing Bean Bug","0.15–0.2"},{"Walking Stick Nymph","0.15–0.2"},{"Flying Magenta Critter","0.05–0.1"},{"Forward Facing Spider","0.05–0.1"},{"Left Facing Ant","0.05–0.1"},{"Little Scorpion","0.05–0.1"},{"Right Facing Stump Snail","0.05–0.1"},{"Coiled Snake","0.03–0.05"},{"Forward Facing Aphid","0.03–0.05"},{"Happy Fish","0.03–0.05"},{"Menacing Mantis","0.03–0.05"},{"Standing Caterpillar","0.03–0.05"},{"Tadpole","0.03–0.05"}},
    ["STAR SIGNS"] = {{"Aquarius Star Sign","1"},{"Aries Star Sign","1"},{"Cancer Star Sign","1"},{"Capricorn Star Sign","1"},{"Gemini Star Sign","1"},{"Leo Star Sign","1"},{"Libra Star Sign","1"},{"Pisces Star Sign","1"},{"Sagittarius Star Sign","1"},{"Scorpio Star Sign","1"},{"Taurus Star Sign","1"},{"Virgo Star Sign","1"}},
    ["SERVICES"] = {{"Debug Wax","≥260"},{"Glitched Drives (1x)","2.5–3"},{"Tadpole Alt (24 Hours)","2–3"},{"Turpentine","1.5–2"},{"Fuzzy Alt (30-45 Minutes)","1–1.5"},{"Caustic Waxes (3-4 Waxes)","1"},{"Colored Drives (9-10x)","1","3/5"},{"Nectar Shower Vial (1-2 Vials)","1"},{"Sprouts (50-55x)","1"},{"Swirled Waxes (3-4 Waxes)","1"},{"Gumdrops (30-45...)","0.75–1"}},
    ["BEESMAS"] = {{"Flying Festive Bee","0.75–1"},{"Party Robo Bear","0.75–1"},{"Festive Pea","0.33–0.5"},{"Festive Pufferfish","0.2–0.25"},{"Blue Beesmas Light","0.1–0.15"},{"Green Beesmas Light","0.1–0.15"},{"Red Beesmas Light","0.1–0.15"},{"Yellow Beesmas Light","0.1–0.15"},{"Critter In A Stocking","0.05–0.1"},{"Flying Bee Bear","0–0.03"},{"BBM From Below","TBD"}},
    ["MUSHROOMS"] = {{"Prismatic Mushroom","0.75–1"},{"Chanterelle Mushroom","0.15–0.2"},{"Morel Mushroom","0.15–0.2"},{"Oiler Mushroom","0.15–0.2"},{"Shiitake Mushroom","0.15–0.2"},{"Black Truffle Mushroom","0.1–0.15"},{"Fly Agaric Mushroom","0.05–0.1"},{"Porcini Mushroom","0.05–0.1"},{"White Button Mushroom","0.03–0.05"},{"Spore Covered Puffshroom","0–0.03"}},
    ["ART"] = {{"Nessie","35–40"},{"Ionic Column Base","20–22"},{"Ionic Column Top","20–22"},{"Ionic Column Middle","5–6"},{"Abstract Color Painting","3.5–4"},{"Pearl Girl","0.5–1"},{"Banana Painting","0.25–0.33"},{"Prism Painting","0.25–0.33"},{"Orange Green Tri Deco","0.15–0.2"},{"Orange Step Array","0.1–0.15"},{"Moai","0.05–0.1"},{"Red Doodle Person","0–0.05"}},
    ["STAMPS"] = {{"Pepper Patch Stamp","2.5–3"},{"Pine Tree Forest Stamp","2.5–3"},{"Rose Field Stamp","0.5–0.75"},{"Spider Field Stamp","0.5–0.75"},{"Bamboo Field Stamp","0.33–0.5"},{"Blue Flower Field Stamp","0.33–0.5"},{"Cactus Field Stamp","0.33–0.5"},{"Clover Field Stamp","0.33–0.5"},{"Coconut Field Stamp","0.33–0.5"},{"Dandelion Field Stamp","0.33–0.5"},{"Mountain Top Field Stamp","0.33–0.5"},{"Mushroom Field Stamp","0.33–0.5"},{"Pineapple Patch Stamp","0.33–0.5"},{"Pumpkin Patch Stamp","0.33–0.5"},{"Strawberry Field Stamp","0.33–0.5"},{"Stump Field Stamp","0.33–0.5"},{"Sunflower Field Stamp","0.33–0.5"},{"Hub Field Stamp","0.25–0.33"},{"Ant Field Stamp","0.2–0.25"}},
    ["GEMS"] = {{"Royal Symbol","9–10"},{"Left Gold Swirl Fleuron","1.5–2"},{"Left Mythic Gem Fleuron","1.5–2"},{"Left Shining Diamond Fleuron","1.5–2"},{"Right Gold Swirl Fleuron","1.5–2"},{"Right Mythic Gem Fleuron","1.5–2"},{"Right Shining Diamond Fleuron","1.5–2"},{"Mythic M","0.15–0.2"},{"Purple Fleuron","0.15–0.2"},{"Royal Bear","0.15–0.2"},{"Cyan Decorative Marble","0.05–0.1"},{"Blue And Green Marble","0–0.05"},{"Diamond Cluster","0–0.05"},{"Diamond Trim","0–0.05"},{"Orange Swirled Marble","0–0.05"},{"Yellow Swirled Marble","0–0.05"}},
    ["NECTAR ICONS"] = {{"Comforting Nectar Icon","0.25–0.33"},{"Invigorating Nectar Icon","0.25–0.33"},{"Motivating Nectar Icon","0.25–0.33"},{"Refreshing Nectar Icon","0.25–0.33"},{"Satisfying Nectar Icon","0.25–0.33"}},
    ["FLOWERS"] = {{"Purple 4-Point Flower","0.25–0.33"},{"Small Dandelion","0.03–0.05"},{"Small Pink Tulip","0.03–0.05"},{"Small Tickseed","0.03–0.05"},{"Small White Daisy","0.03–0.05"}},
    ["TOOLS"] = {{"Gummyballer","0.25–0.33"},{"Clippers","0.2–0.25"},{"Electro-Magnet","0.2–0.25"},{"Magnet","0.2–0.25"},{"Pulsar","0.2–0.25"},{"Rake","0.2–0.25"},{"Scissors","0.2–0.25"},{"Scooper","0.2–0.25"},{"Scythe","0.2–0.25"},{"Spark Staff","0.2–0.25"},{"Super-Scooper","0.2–0.25"},{"Vacuum","0.2–0.25"},{"Honey Dipper","0.15–0.2"},{"Golden Rake","0.1–0.15"},{"Bubble Wand","0.05–0.1"},{"Dark Scythe","0.03–0.05"},{"Porcelain Dipper","0.03–0.05"},{"Tide Popper","0.03–0.05"},{"Petal Wand","0–0.03"}},
    ["LEAVES"] = {{"Blowing Leaf","0–0.03"},{"Cordate Leaf","0–0.03"},{"Cunate Leaf","0–0.03"},{"Elliptic Leaf","0–0.03"},{"Hastate Leaf","0–0.03"},{"Lanceolate Leaf","0–0.03"},{"Lyrate Leaf","0–0.03"},{"Oblique Leaf","0–0.03"},{"Reniform Leaf","0–0.03"},{"Rhomboid Leaf","0–0.03"},{"Spatulate Leaf","0–0.03"}},
    ["MISC"] = {{"Cyan Hilted Sword","4–4.5"},{"Wall Crack","2–3"},{"Eviction","1.5–2"},{"Auryn","1–1.5"},{"Tornado","0.75–1"},{"Glowing Smile","0.33–0.5"},{"Black Diamond","0.33–0.4"},{"Black Star","0.33–0.4"},{"Dark Flame","0.33–0.4"},{"Cool Backpack","0.25–0.33"},{"Hourglass","0.25–0.33"},{"Jack-O'-Lantern","0.25–0.33"},{"Robot Head","0.25–0.33"},{"Taunting Doodle Person","0.25–0.33"},{"Yellow Sticky Hand","0.25–0.33"},{"Cyan Star","0.2–0.25"},{"Palm Tree","0.2–0.25"},{"Prehistoric Hand","0.2–0.25"},{"Shining Star","0.2–0.25"},{"Shining Halo","0.15–0.2"},{"Prehistoric Boar","0.1–0.15"},{"AFK","0.05–0.1"},{"Grey Raining Cloud","0.05–0.1"},{"Lightning","0.05–0.1"},{"Saturn","0.05–0.1"},{"Small Shield","0.05–0.1"},{"Tiny House","0.05–0.1"},{"Waxing Crescent Moon","0.05–0.1"},{"Wishbone","0.05–0.1"},{"Yellow Left Arrow","0.05–0.1"},{"Red Wailing Cry","0.05–0.08"},{"Shrugging Heart","0.05–0.08"},{"Standing Beekeeper","0.05–0.08"},{"TNT","0.05–0.08"},{"Barcode","0.03–0.05"},{"Doodle S","0.03–0.05"},{"Eighth Note","0.03–0.05"},{"Fork And Knife","0.03–0.05"},{"Grey Diamond Logo","0.03–0.05"},{"Pale Heart","0.03–0.05"},{"Peace Sign Hand","0.03–0.05"},{"Pink Chair","0.03–0.05"},{"Pink Cupcake","0.03–0.05"},{"Red Palm Hand","0.03–0.05"},{"Silly Tongue","0.03–0.05"},{"Simple Mountain","0.03–0.05"},{"Small Flame","0.03–0.05"},{"Theatrical Intruder","0.03–0.05"},{"Thumbs Up Hand","0.03–0.05"},{"Triple Exclamation","0.03–0.05"},{"White Flag","0.03–0.05"},{"Window","0.03–0.05"},{"Yellow Right Arrow","0.03–0.05"},{"Waving Townsperson","0–0.05"},{"Alert Icon","0–0.03"},{"Atom Symbol","0–0.03"},{"Baseball Swing","0–0.03"},{"Blue Square","0–0.03"},{"Built Ship","0–0.03"},{"Classic Killroy","0–0.03"},{"Colorful Buttons","0–0.03"},{"Cop And Robber","0–0.03"},{"Desperate Booth","0–0.03"},{"Evil Pig","0–0.03"},{"Giraffe","0–0.03"},{"Green Check Mark","0–0.03"},{"Green Circle","0–0.03"},{"Green Plus Sign","0–0.03"},{"Green Sell","0–0.03"},{"Grey Shape Companion","0–0.03"},{"Interrobang Block","0–0.03"},{"Killroy With Hair","0–0.03"},{"Launching Rocket","0–0.03"},{"Orphan Dog","0–0.03"},{"Pizza Delivery Man","0–0.03"},{"Pyramid","0–0.03"},{"Red X","0–0.03"},{"Rhubarb","0–0.03"},{"Rubber Duck","0–0.03"},{"Simple Cloud","0–0.03"},{"Simple Skyscraper","0–0.03"},{"Simple Sun","0–0.03"},{"Sprout","0–0.03"},{"Tough Potato","0–0.03"},{"Traffic Light","0–0.03"},{"Yellow Coffee Mug","0–0.03"},{"Yellow Hi","0–0.03"},{"Yellow Umbrella","0–0.03"},{"Yellow Walking Wiggly Person","0–0.03"},{"Young Elf","0–0.03"}}
}

local G=n("ScreenGui",{Name="BSS",ResetOnSpawn=false,Parent=P})
local T=n("TextButton",{Size=UDim2.new(0,60,0,60),Position=UDim2.new(0,20,0.5,-30),BackgroundColor3=Color3.fromRGB(45,45,60),Text="🐝",TextSize=30,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),Draggable=true,Parent=G})
n("UICorner",{CornerRadius=UDim.new(1,0),Parent=T})
n("UIStroke",{Color=Color3.fromRGB(200,220,255),Thickness=2,Parent=T})

local M=n("Frame",{Size=UDim2.new(0,600,0,450),Position=UDim2.new(0.5,-300,0.5,-225),BackgroundColor3=Color3.fromRGB(30,30,40),Draggable=true,Parent=G})
n("UICorner",{CornerRadius=UDim.new(0,8),Parent=M})
T.MouseButton1Click:Connect(function()M.Visible=not M.Visible end)

local Ti=n("TextLabel",{Size=UDim2.new(1,0,0,40),BackgroundColor3=Color3.fromRGB(45,45,60),Text="🐝 BSS Sticker Values (Signs)",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=18,Parent=M})
n("UICorner",{CornerRadius=UDim.new(0,8),Parent=Ti})

local Cb=n("TextButton",{Size=UDim2.new(0,30,0,30),Position=UDim2.new(1,-35,0,5),BackgroundColor3=Color3.fromRGB(200,50,50),Text="X",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=14,Parent=M})
n("UICorner",{CornerRadius=UDim.new(0,4),Parent=Cb})
Cb.MouseButton1Click:Connect(function()M.Visible=false end)

local S=n("ScrollingFrame",{Size=UDim2.new(1,-20,1,-60),Position=UDim2.new(0,10,0,50),BackgroundTransparency=1,ScrollBarThickness=6,CanvasSize=UDim2.new(0,0,0,0),Parent=M})
local L=n("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=S})
n("UIPadding",{PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4),Parent=S})

local function U()S.CanvasSize=UDim2.new(0,0,0,L.AbsoluteContentSize.Y)end
L:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(U)

local function A(c,it)
    local CF=n("Frame",{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.Y,Parent=S})
    n("UIListLayout",{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=CF})
    
    local CB=n("TextButton",{Size=UDim2.new(1,0,0,35),BackgroundColor3=Color3.fromRGB(55,55,75),Text="  ▶  "..c.."  ("..#it..")",TextColor3=Color3.fromRGB(200,220,255),Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,Parent=CF})
    n("UICorner",{CornerRadius=UDim.new(0,4),Parent=CB})
    
    local IC=n("Frame",{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Visible=false,AutomaticSize=Enum.AutomaticSize.Y,Parent=CF})
    n("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder,Parent=IC})
    
    for _,v in ipairs(it) do
        local IF=n("Frame",{Size=UDim2.new(1,0,0,60),BackgroundColor3=Color3.fromRGB(40,40,55),Parent=IC})
        n("UICorner",{CornerRadius=UDim.new(0,6),Parent=IF})
        
        local ImF=n("Frame",{Size=UDim2.new(0,60,1,-10),Position=UDim2.new(0,5,0,5),BackgroundColor3=Color3.fromRGB(60,60,80),Parent=IF})
        n("UICorner",{CornerRadius=UDim.new(0,6),Parent=ImF})
        
        if v[4] and v[4]~="" then n("ImageLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Image=v[4],ScaleType=Enum.ScaleType.Fit,Parent=ImF})
        else n("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="IMG",TextColor3=Color3.fromRGB(150,150,170),Font=Enum.Font.Gotham,TextSize=12,Parent=ImF})end
        
        n("TextLabel",{Size=UDim2.new(1,-200,0,20),Position=UDim2.new(0,75,0,8),BackgroundTransparency=1,Text=v[1],TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamSemibold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,Parent=IF})
        n("TextLabel",{Size=UDim2.new(1,-200,0,20),Position=UDim2.new(0,75,0,30),BackgroundTransparency=1,Text=v[2].." Signs",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left,Parent=IF})
        
        if v[3] and v[3]~="" then
            local DL=n("TextLabel",{Size=UDim2.new(0,60,1,0),Position=UDim2.new(1,-70,0,0),BackgroundTransparency=1,Text=v[3],TextColor3=Color3.fromRGB(200,200,200),Font=Enum.Font.GothamBlack,TextSize=16,TextXAlignment=Enum.TextXAlignment.Right,Parent=IF})
            local dv=tonumber(string.match(v[3], "(%d+)/")) or 0
            if dv>=4 then DL.TextColor3=Color3.fromRGB(100,255,100) 
            elseif dv==3 then DL.TextColor3=Color3.fromRGB(255,100,200) 
            else DL.TextColor3=Color3.fromRGB(100,200,255) end
        end
    end
    
    local o=false
    CB.MouseButton1Click:Connect(function()
        o=not o 
        IC.Visible=o 
        CB.Text=(o and "  ▼  " or "  ▶  ")..c.."  ("..#it..")" 
        task.wait() 
        U()
    end)
end

for k,v in pairs(D) do A(k,v) end
U()
