--// OBI74Z VIP KEY SYSTEM - FULL VERSION
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- CONFIG
local KEY_URL = "https://raw.githubusercontent.com/monsterx173/anti/refs/heads/main/anti.json"
local MAIN_SCRIPT = "https://raw.githubusercontent.com/monsterx173/monsterxobi/refs/heads/main/monstermodredz.lua"

-- DATE -> TIMESTAMP
local function dateToTimestamp(dateStr)
    local d, m, y = dateStr:match("(%d+)/(%d+)/(%d+)")
    if not d then return nil end

    return os.time({
        day = tonumber(d),
        month = tonumber(m),
        year = tonumber(y),
        hour = 23,
        min = 59,
        sec = 59
    })
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "OBI74Z_KEY"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromScale(1,1)
main.BackgroundColor3 = Color3.fromRGB(0,0,0)
main.BorderSizePixel = 0

-- TITLE
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0.25,0)
title.Position = UDim2.fromScale(0,0.15)
title.Text = "OBI74Z VIP"
title.Font = Enum.Font.GothamBlack
title.TextSize = 70
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1

-- KEY BOX
local keyBox = Instance.new("TextBox", main)
keyBox.Size = UDim2.new(0.45,0,0.08,0)
keyBox.Position = UDim2.fromScale(0.275,0.45)
keyBox.PlaceholderText = "NHẬP KEY VIP"
keyBox.ClearTextOnFocus = false
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 20
keyBox.TextColor3 = Color3.new(1,1,1)
keyBox.BackgroundColor3 = Color3.fromRGB(20,20,20)
keyBox.BorderSizePixel = 0
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0,12)

-- PASTE
local paste = Instance.new("TextButton", main)
paste.Size = UDim2.new(0.12,0,0.08,0)
paste.Position = UDim2.fromScale(0.73,0.45)
paste.Text = "PASTE"
paste.Font = Enum.Font.GothamBold
paste.TextSize = 18
paste.TextColor3 = Color3.new(1,1,1)
paste.BackgroundColor3 = Color3.fromRGB(35,35,35)
Instance.new("UICorner", paste)

paste.MouseButton1Click:Connect(function()
    if getclipboard then
        keyBox.Text = getclipboard()
    end
end)

-- SUBMIT
local submit = Instance.new("TextButton", main)
submit.Size = UDim2.new(0.25,0,0.07,0)
submit.Position = UDim2.fromScale(0.375,0.60)
submit.Text = "SUBMIT KEY"
submit.Font = Enum.Font.GothamBold
submit.TextSize = 18
submit.TextColor3 = Color3.new(1,1,1)
submit.BackgroundColor3 = Color3.fromRGB(80,80,80)
Instance.new("UICorner", submit)

-- STATUS
local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1,0,0.05,0)
status.Position = UDim2.fromScale(0,0.72)
status.Font = Enum.Font.Gotham
status.TextSize = 16
status.TextColor3 = Color3.fromRGB(0,255,120)
status.BackgroundTransparency = 1
status.Text = ""

-- CHECK KEY
local function CheckKey(inputKey)
    local data = game:HttpGet(KEY_URL)

    for line in string.gmatch(data, "[^\r\n]+") do
        local key, dateStr, maxUser = line:match("([^|]+)|([^|]+)|([^|]+)")
        if key == inputKey then
            local expire = dateToTimestamp(dateStr)
            maxUser = tonumber(maxUser)

            if not expire then
                return false, "NGÀY KEY LỖI"
            end

            if os.time() > expire then
                return false, "KEY HẾT HẠN"
            end

            return true, dateStr, maxUser
        end
    end

    return false, "KEY KHÔNG ĐÚNG"
end

-- SUBMIT CLICK
submit.MouseButton1Click:Connect(function()
    local ok, dateStr, maxUser = CheckKey(keyBox.Text)

    if ok then
        status.Text =
            "KEY HỢP LỆ | HẾT HẠN: "
            .. dateStr
            .. " | GIỚI HẠN: "
            .. maxUser .. " NGƯỜI"

        task.wait(0.8)
        gui:Destroy()
        loadstring(game:HttpGet(MAIN_SCRIPT))()
    else
        status.Text = dateStr
    end
end)
