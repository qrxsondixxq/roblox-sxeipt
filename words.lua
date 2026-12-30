
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local old = CoreGui:FindFirstChild("WordHelper")
if old then old:Destroy() end

local words = {
А={"арбуз","апельсин","ананас","автобус"},
Б={"банан","бегемот","барабан"},
В={"вода","волк","вагон"},
Г={"гриб","город","гитара"},
Д={"дом","дерево","диван"},
Е={"ель","еда","ежевика"},
Ж={"жук","жираф"},
З={"заяц","зебра","зеркало"},
И={"игра","ирис","индюк"},
К={"кот","книга","корабль","карандаш"},
Л={"лев","лампа","лимон"},
М={"мост","молоко","медведь"},
Н={"нос","небо","ножницы"},
О={"облако","огурец","орёл"},
П={"парк","пила","помидор"},
Р={"рыба","ракета","ромашка"},
С={"солнце","собака","самолёт"},
Т={"тигр","трактор","телефон"},
У={"утка","улица","улитка"},
Ф={"флаг","фонарь"},
Х={"хлеб","хомяк"},
Ц={"цветок","цапля"},
Ч={"чай","часы","черепаха"},
Ш={"шар","школа","шапка"},
Э={"экран","эскимо"},
Ю={"юбка","юла"},
Я={"яблоко","якорь","ящик"}
}

local used = {}
local current = "К"

local gui = Instance.new("ScreenGui")
gui.Name = "WordHelper"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260,210)
frame.Position = UDim2.new(.5,-130,.5,-105)
frame.BackgroundColor3 = Color3.fromRGB(25,27,38)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner",frame).CornerRadius = UDim.new(0,12)

local function button(text,y,color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,35)
    b.Position = UDim2.fromOffset(10,y)
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Text = text
    b.Parent = frame
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
    return b
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.BackgroundTransparency = 1
title.Text = "WORD HELPER"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.Parent = frame

local letter = Instance.new("TextBox")
letter.Size = UDim2.new(1,-20,0,30)
letter.Position = UDim2.fromOffset(10,35)
letter.BackgroundColor3 = Color3.fromRGB(45,48,65)
letter.TextColor3 = Color3.new(1,1,1)
letter.PlaceholderText = "Нужная буква"
letter.Text = "К"
letter.TextSize = 16
letter.Parent = frame

local answer = Instance.new("TextLabel")
answer.Size = UDim2.new(1,-20,0,35)
answer.Position = UDim2.fromOffset(10,70)
answer.BackgroundTransparency = 1
answer.TextColor3 = Color3.fromRGB(130,190,255)
answer.Text = "Нажми подобрать"
answer.TextSize = 20
answer.Font = Enum.Font.GothamBold
answer.Parent = frame

local function pick()
    current = string.upper(letter.Text):sub(1,1)
    local list = words[current]

    if not list then
        answer.Text = "Нет слов на эту букву"
        return
    end

    local available = {}
    for _,word in ipairs(list) do
        if not used[word] then
            table.insert(available,word)
        end
    end

    if #available == 0 then
        answer.Text = "Слова закончились"
        return
    end

    local word = available[math.random(1,#available)]
    used[word] = true
    answer.TextTransparency = 1
    answer.Text = word

    TweenService:Create(answer,TweenInfo.new(.3),{
        TextTransparency = 0
    }):Play()
end

local choose = button("ПОДОБРАТЬ СЛОВО",115,Color3.fromRGB(55,100,190))
choose.MouseButton1Click:Connect(pick)

local reset = button("СБРОСИТЬ ПОВТОРЫ",155,Color3.fromRGB(85,75,130))
reset.MouseButton1Click:Connect(function()
    used = {}
    answer.Text = "Повторы сброшены"
end)

letter.FocusLost:Connect(pick)

print("WordHelper loaded")
