-- ======================
-- PANEL ADMIN FINAL
-- ======================

local HttpService = game:GetService("HttpService")
local FILE = "keysystem_all.txt"

if not isfile(FILE) then
    warn("No hay datos")
    return
end

local data = HttpService:JSONDecode(readfile(FILE))

local gui = Instance.new("ScreenGui", game.CoreGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,350,0,300)
frame.Position = UDim2.new(.5,-175,.5,-150)
frame.BackgroundColor3 = Color3.new(0,0,0)
frame.BackgroundTransparency = 0.3
frame.Active = true
frame.Draggable = true

local layout = Instance.new("UIListLayout", frame)

for id,player in pairs(data) do

    if player.bloqueado then

        local row = Instance.new("Frame", frame)
        row.Size = UDim2.new(1,0,0,40)
        row.BackgroundTransparency = 1

        local name = Instance.new("TextLabel", row)
        name.Size = UDim2.new(.6,0,1,0)
        name.BackgroundTransparency = 1
        name.TextColor3 = Color3.new(1,1,1)
        name.Text = player.name.." ("..player.intentos..")"

        local btn = Instance.new("TextButton", row)
        btn.Size = UDim2.new(.4,0,1,0)
        btn.Position = UDim2.new(.6,0,0,0)
        btn.Text = "UNBLOCK"

        btn.MouseButton1Click:Connect(function()

            player.bloqueado = false
            player.intentos = 0

            writefile(FILE, HttpService:JSONEncode(data))

            row:Destroy()

        end)

    end

end
