
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local old = CoreGui:FindFirstChild("WordHelper")
if old then old:Destroy() end

local words = {
А={"арбуз","апельсин","ананас","акула","автобус"},
Б={"банан","бегемот","барабан","берёза"},
В={"вода","волк","вагон","вертолёт"},
Г={"гриб","город","гитара","гора"},
Д={"дом","дерево","диван","дорога"},
Е={"ель","еда","ежевика"},
Ж={"жук","жираф","железо"},
З={"заяц","зебра","зеркало"},
И={"игра","ирис","индюк"},
К={"кот","книга","корабль","карандаш"},
Л={"лев","лампа","лимон","лошадь"},
М={"мост","молоко","медведь","машина"},
Н={"нос","небо","ножницы"},
О={"облако","огурец","орёл"},
П={"парк","пила","помидор","птица"},
Р={"рыба","ракета","ромашка"},
С={"солнце","собака","самолёт"},
Т={"тигр","трактор","телефон"},
У={"утка","улица","улитка"},
Ф={"флаг","фонарь","футбол"},
Х={"хлеб","хомяк","холод"},
Ц={"цветок","цапля"},
Ч={"чай","часы","черепаха"},
Ш={"шар","школа","шапка"},
Э={"экран","эскимо"},
Ю={"юбка","юла"},
Я={"яблоко","якорь","ящерица"}
}

local used = {}
local current = "К"
local lastText = {}

local gui = Instance.new("ScreenGui")
gui.Name = "WordHelper"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame",gui)
frame.Size = UDim2.fromOffset(250,205)
frame.Position = UDim2.new(.5,-125,.5,-100)
frame.BackgroundColor3 = Color3.fromRGB(28,30,40)
frame.Active = true
frame.Draggable = true

local corner = Instance.new("UICorner",frame)
corner.CornerRadius = UDim.new(0,10)

local function make(class,parent,size,pos,text)
    local obj = Instance.new(class,parent)
    obj.Size = size
    obj.Position = pos
    obj.Text = text or ""
    obj.Parent = parent
    return obj
end

local title = make("TextLabel",frame,UDim2.new(1,0,0,30),UDim2.fromOffset(0,0),"ИГРА В СЛОВА")
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 16

local letter = make("TextLabel",frame,UDim2.new(1,0,0,30),UDim2.fromOffset(0,35),"Буква: К")
letter.BackgroundTransparency = 1
letter.TextColor3 = Color3.fromRGB(150,190,255)
letter.TextSize = 18

local answer = make("TextLabel",frame,UDim2.new(1,0,0,40),UDim2.fromOffset(0,70),"Слово: кот")
answer.BackgroundTransparency = 1
answer.TextColor3 = Color3.new(1,1,1)
answer.Font = Enum.Font.GothamBold
answer.TextSize = 20

local input = make("TextBox",frame,UDim2.new(1,-20,0,30),UDim2.fromOffset(10,115),"")
input.PlaceholderText = "Введи букву вручную"
input.BackgroundColor3 = Color3.fromRGB(48,50,65)
input.TextColor3 = Color3.new(1,1,1)
input.TextSize = 14

local choose = make("TextButton",frame,UDim2.new(1,-20,0,30),UDim2.fromOffset(10,155),"НОВОЕ СЛОВО")
choose.BackgroundColor3 = Color3.fromRGB(65,100,180)
choose.TextColor3 = Color3.new(1,1,1)
choose.Font = Enum.Font.GothamBold

local toggle = make("TextButton",gui,UDim2.fromOffset(90,38),UDim2.fromOffset(15,150),"ЗАКРЫТЬ")
toggle.BackgroundColor3 = Color3.fromRGB(55,80,150)
toggle.TextColor3 = Color3.new(1,1,1)

local opened = true
toggle.MouseButton1Click:Connect(function()
    opened = not opened
    frame.Visible = opened
    toggle.Text = opened and "ЗАКРЫТЬ" or "МЕНЮ"
end)

local function animate(text)
    answer.Text = text
    answer.TextTransparency = 1
    answer.Size = UDim2.new(1,0,0,34)

    TweenService:Create(answer,TweenInfo.new(
        .22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out
    ),{
        TextTransparency = 0,
        Size = UDim2.new(1,0,0,40)
    }):Play()
end

local function pick()
    local list = words[current] or {}
    local available = {}

    for _,word in ipairs(list) do
        if not used[word] then
            table.insert(available,word)
        end
    end

    if #available == 0 then
        animate("Нет слов на "..current)
        return
    end

    local word = available[math.random(#available)]
    used[word] = true
    animate(word)
end

input.FocusLost:Connect(function()
    local s = input.Text:upper():gsub("%s","")
    if s ~= "" then
        current = s:sub(1,1)
        letter.Text = "Буква: "..current
        input.Text = ""
        pick()
    end
end)

choose.MouseButton1Click:Connect(pick)

-- Сканирование доступных текстовых элементов
local function scan()
    for _,obj in ipairs(game:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            local s = obj.Text:upper()

            if s ~= "" and s ~= lastText[obj] then
                lastText[obj] = s

                for word in s:gmatch("[%wА-ЯЁ]+") do
                    if #word >= 2 and #word <= 25 then
                        used[word:lower()] = true
                    end
                end
            end
        end
    end
end

task.spawn(function()
    while gui.Parent do
        scan()
        task.wait(1)
    end
end)

pick()
