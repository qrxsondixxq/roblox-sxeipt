
-- WORD HELPER | TEST BUILD

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local success, err = pcall(function()

    local old = CoreGui:FindFirstChild("WordHelper")
    if old then old:Destroy() end

    local words = {
        А={"арбуз","апельсин","ананас","автобус"},
        Б={"банан","бегемот","барабан","берёза"},
        В={"вода","волк","вагон","вертолёт"},
        Г={"гриб","город","гитара","гора"},
        Д={"дом","дерево","диван","дорога"},
        Е={"ель","еда","ежевика"},
        Ё={"ёж","ёлка"},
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
        Щ={"щука","щётка"},
        Э={"экран","эскимо"},
        Ю={"юбка","юла"},
        Я={"яблоко","якорь","ящик"}
    }

    local alphabet = {
        ["А"]="А",["Б"]="Б",["В"]="В",["Г"]="Г",
        ["Д"]="Д",["Е"]="Е",["Ё"]="Ё",["Ж"]="Ж",
        ["З"]="З",["И"]="И",["К"]="К",["Л"]="Л",
        ["М"]="М",["Н"]="Н",["О"]="О",["П"]="П",
        ["Р"]="Р",["С"]="С",["Т"]="Т",["У"]="У",
        ["Ф"]="Ф",["Х"]="Х",["Ц"]="Ц",["Ч"]="Ч",
        ["Ш"]="Ш",["Щ"]="Щ",["Э"]="Э",["Ю"]="Ю",
        ["Я"]="Я"
    }

    local used = {}
    local lastWord = ""
    local currentLetter = "К"

    local gui = Instance.new("ScreenGui")
    gui.Name = "WordHelper"
    gui.ResetOnSpawn = false
    gui.Parent = CoreGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(280,245)
    frame.Position = UDim2.new(.5,-140,.5,-122)
    frame.BackgroundColor3 = Color3.fromRGB(25,27,38)
    frame.Active = true
    frame.Draggable = true
    frame.Parent = gui

    Instance.new("UICorner",frame).CornerRadius = UDim.new(0,12)

    local function create(class,size,pos,text,parent)
        local obj = Instance.new(class)
        obj.Size = size
        obj.Position = pos
        obj.Text = text
        obj.Parent = parent or frame
        return obj
    end

    local title = create("TextLabel",
        UDim2.new(1,0,0,32),UDim2.fromOffset(0,0),
        "WORD HELPER")
    title.BackgroundTransparency = 1
    title.TextColor3 = Color3.new(1,1,1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18

    local letter = create("TextBox",
        UDim2.new(1,-20,0,32),UDim2.fromOffset(10,38),"К")
    letter.BackgroundColor3 = Color3.fromRGB(45,48,65)
    letter.TextColor3 = Color3.new(1,1,1)
    letter.PlaceholderText = "Буква"
    letter.ClearTextOnFocus = false
    letter.TextSize = 16

    local answer = create("TextLabel",
        UDim2.new(1,-20,0,42),UDim2.fromOffset(10,76),
        "Ожидание...")
    answer.BackgroundTransparency = 1
    answer.TextColor3 = Color3.fromRGB(130,190,255)
    answer.Font = Enum.Font.GothamBold
    answer.TextSize = 21

    local status = create("TextLabel",
        UDim2.new(1,-20,0,20),UDim2.fromOffset(10,116),
        "Статус: готов")
    status.BackgroundTransparency = 1
    status.TextColor3 = Color3.fromRGB(180,180,190)
    status.TextSize = 12

    local function makeButton(text,y,color)
        local b = create("TextButton",
            UDim2.new(1,-20,0,34),
            UDim2.fromOffset(10,y),text)
        b.BackgroundColor3 = color
        b.TextColor3 = Color3.new(1,1,1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 13
        Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
        return b
    end

    local function normalize(text)
        text = tostring(text or ""):upper()
        text = text:gsub("[%p%c%s%d]", "")
        return text
    end

    local function lastLetter(text)
        local result
        for _,code in utf8.codes(text) do
            result = utf8.char(code)
        end
        return result
    end

    local function pick()
        local l = normalize(letter.Text)

        if not alphabet[l] then
            answer.Text = "Неверная буква"
            return
        end

        currentLetter = l
        local list = words[l]
        local available = {}

        for _,word in ipairs(list) do
            if not used[word] then
                table.insert(available,word)
            end
        end

        if #available == 0 then
            answer.Text = "Слова закончились"
            status.Text = "Добавь новые слова"
            return
        end

        local word = available[math.random(#available)]
        used[word] = true

        answer.Text = word
        answer.TextTransparency = 1
        TweenService:Create(answer,TweenInfo.new(.25),{
            TextTransparency = 0
        }):Play()

        status.Text = "Буква: "..l.." | Использовано: "..tostring(#available)
        print("[WordHelper] Слово:",word)
    end

    local function acceptWord(text)
        text = normalize(text)
        if #text < 2 or text == lastWord then return end

        local ending = lastLetter(text)
        if not ending then return end

        lastWord = text
        letter.Text = ending
        status.Text = "Обнаружено: "..text

        task.defer(pick)
    end

    local choose = makeButton(
        "ПОДОБРАТЬ СЛОВО",145,
        Color3.fromRGB(55,100,190))
    choose.MouseButton1Click:Connect(pick)

    local reset = makeButton(
        "СБРОСИТЬ ПОВТОРЫ",185,
        Color3.fromRGB(85,75,130))
    reset.MouseButton1Click:Connect(function()
        used = {}
        status.Text = "Повторы сброшены"
        answer.Text = "Готово"
    end)

    letter.FocusLost:Connect(pick)

    -- Наблюдение за доступным текстом интерфейса
    local watched = {}
    local function watch(obj)
        if not (obj:IsA("TextLabel")
            or obj:IsA("TextButton")
            or obj:IsA("TextBox")) then return end

        if watched[obj] then return end
        watched[obj] = true

        local function changed()
            local text = obj.Text
            if not text or text == "" then return end

            -- Игнорируем собственное меню
            if obj:IsDescendantOf(gui) then return end

            -- Не принимаем произвольные длинные фразы
            local clean = normalize(text)
            if utf8.len(clean) and utf8.len(clean) <= 25 then
                acceptWord(clean)
            end
        end

        obj:GetPropertyChangedSignal("Text"):Connect(changed)
    end

    for _,obj in ipairs(game:GetDescendants()) do
        watch(obj)
    end

    game.DescendantAdded:Connect(watch)

    pick()
    print("[WordHelper] Запущен")

end)

if not success then
    warn("[WordHelper ERROR]",err)
end
