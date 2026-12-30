
-- WORDER HELPER v2

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local ok, err = pcall(function()

    local old = CoreGui:FindFirstChild("WordHelper")
    if old then old:Destroy() end

    local words = {
        А={"арбуз","апельсин","ананас","автобус","акула","адрес","аптека"},
        Б={"банан","бегемот","барабан","берёза","билет","бабочка"},
        В={"вода","волк","вагон","вертолёт","ветер","вишня"},
        Г={"гриб","город","гитара","гора","гусь","газета"},
        Д={"дом","дерево","диван","дорога","дождь","дракон"},
        Е={"ель","еда","ежевика","енот"},
        Ё={"ёж","ёлка"},
        Ж={"жук","жираф","железо","журнал"},
        З={"заяц","зебра","зеркало","звезда"},
        И={"игра","ирис","индюк","интернет"},
        Й={"йогурт"},
        К={"кот","книга","корабль","карандаш","крокодил","компьютер"},
        Л={"лев","лампа","лимон","лошадь","лес"},
        М={"мост","молоко","медведь","машина","море"},
        Н={"нос","небо","ножницы","ночь"},
        О={"облако","огурец","орёл","озеро"},
        П={"парк","пила","помидор","птица","пингвин"},
        Р={"рыба","ракета","ромашка","радуга"},
        С={"солнце","собака","самолёт","стол","снег"},
        Т={"тигр","трактор","телефон","тетрадь"},
        У={"утка","улица","улитка","утро"},
        Ф={"флаг","фонарь","футбол","филин"},
        Х={"хлеб","хомяк","холод","халат"},
        Ц={"цветок","цапля","цирк"},
        Ч={"чай","часы","черепаха","человек"},
        Ш={"шар","школа","шапка","шоколад"},
        Щ={"щука","щётка"},
        Э={"экран","эскимо","этаж"},
        Ю={"юбка","юла","юрист"},
        Я={"яблоко","якорь","ящик","ягода"}
    }

    local used = {}
    local lastDetected = ""
    local autoEnabled = true

    local function chars(s)
        local result = {}
        for _,code in utf8.codes(s) do
            table.insert(result,utf8.char(code))
        end
        return result
    end

    local function clean(s)
        s = tostring(s or ""):lower()
        s = s:gsub("[%p%c%s%d]", "")
        return s
    end

    local function firstLetter(s)
        return chars(s)[1]
    end

    local function lastLetter(s)
        local c = chars(s)
        return c[#c]
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "WordHelper"
    gui.ResetOnSpawn = false
    gui.Parent = CoreGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(280,250)
    frame.Position = UDim2.new(.5,-140,.5,-125)
    frame.BackgroundColor3 = Color3.fromRGB(25,27,38)
    frame.Active = true
    frame.Draggable = true
    frame.Parent = gui

    Instance.new("UICorner",frame).CornerRadius = UDim.new(0,12)

    local function make(class,size,pos,text)
        local obj = Instance.new(class)
        obj.Size = size
        obj.Position = pos
        obj.Text = text
        obj.Parent = frame
        return obj
    end

    local title = make("TextLabel",
        UDim2.new(1,0,0,32),
        UDim2.fromOffset(0,0),
        "WORDER HELPER")
    title.BackgroundTransparency = 1
    title.TextColor3 = Color3.new(1,1,1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18

    local input = make("TextBox",
        UDim2.new(1,-20,0,32),
        UDim2.fromOffset(10,40),
        "К")
    input.BackgroundColor3 = Color3.fromRGB(45,48,65)
    input.TextColor3 = Color3.new(1,1,1)
    input.TextSize = 16
    input.ClearTextOnFocus = false

    local answer = make("TextLabel",
        UDim2.new(1,-20,0,42),
        UDim2.fromOffset(10,80),
        "Ожидание...")
    answer.BackgroundTransparency = 1
    answer.TextColor3 = Color3.fromRGB(130,190,255)
    answer.Font = Enum.Font.GothamBold
    answer.TextSize = 21

    local status = make("TextLabel",
        UDim2.new(1,-20,0,22),
        UDim2.fromOffset(10,122),
        "Авто: включено")
    status.BackgroundTransparency = 1
    status.TextColor3 = Color3.fromRGB(180,180,190)
    status.TextSize = 12

    local function button(text,y,color)
        local b = make("TextButton",
            UDim2.new(1,-20,0,34),
            UDim2.fromOffset(10,y),
            text)
        b.BackgroundColor3 = color
        b.TextColor3 = Color3.new(1,1,1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 13
        Instance.new("UICorner",b).CornerRadius = UDim.new(0,7)
        return b
    end

    local function animate(text)
        answer.Text = text
        answer.TextTransparency = 1

        TweenService:Create(answer,TweenInfo.new(.25),{
            TextTransparency = 0
        }):Play()
    end

    local function pick(letter)
        letter = string.upper(letter or "")
        local list = words[letter]

        if not list then
            animate("Нет слов: "..letter)
            return
        end

        local available = {}

        for _,word in ipairs(list) do
            if not used[word] then
                table.insert(available,word)
            end
        end

        if #available == 0 then
            animate("Слова закончились")
            return
        end

        local word = available[math.random(1,#available)]
        used[word] = true

        animate(word)
        status.Text = "Использовано: "..tostring(
            (function()
                local n=0
                for _ in pairs(used) do n=n+1 end
                return n
            end)()
        )
    end

    button("ПОДОБРАТЬ СЛОВО",155,
        Color3.fromRGB(55,100,190)).MouseButton1Click:Connect(function()
        local l = firstLetter(clean(input.Text))
        if l then pick(string.upper(l)) end
    end)

    button("СБРОСИТЬ ПОВТОРЫ",195,
        Color3.fromRGB(85,75,130)).MouseButton1Click:Connect(function()
        used = {}
        animate("Повторы сброшены")
        status.Text = "Авто: "..(autoEnabled and "включено" or "выключено")
    end)

    input.FocusLost:Connect(function()
        local l = firstLetter(clean(input.Text))
        if l then pick(string.upper(l)) end
    end)

    -- Автоматическое наблюдение за доступным текстом игры
    local watched = {}

    local function watch(obj)
        if not (obj:IsA("TextLabel")
            or obj:IsA("TextButton")
            or obj:IsA("TextBox")) then return end

        if obj:IsDescendantOf(gui) or watched[obj] then return end
        watched[obj] = true

        obj:GetPropertyChangedSignal("Text"):Connect(function()
            if not autoEnabled then return end

            local text = clean(obj.Text)
            local count = utf8.len(text)

            if not count or count < 2 or count > 25 then return end
            if text == lastDetected then return end

            local first = firstLetter(text)
            if not first or not words[string.upper(first)] then return end

            lastDetected = text

            local ending = lastLetter(text)
            if ending then
                input.Text = string.upper(ending)
                pick(string.upper(ending))
                status.Text = "Обнаружено: "..text
            end
        end)
    end

    for _,obj in ipairs(game:GetDescendants()) do
        watch(obj)
    end

    game.DescendantAdded:Connect(watch)

    pick("К")
    print("[WORDER] Запущен")

end)

if not ok then
    warn("[WORDER ERROR]",err)
end
