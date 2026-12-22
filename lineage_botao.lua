-- Carrega o script original do Lineage Piece
loadstring(game:HttpGet("https://raw.githubusercontent.com/dom57213310/sdasdasdasd/main/LineagePiece_latest.lua"))()

-- Espera o Fluent carregar
task.wait(1.5)

-- ============================================
-- BOTÃO FLUTUANTE MOBILE - LINEAGE PIECE
-- ============================================
local _LP_Players = game:GetService("Players")
local _LP_UIS = game:GetService("UserInputService")
local _LP_player = _LP_Players.LocalPlayer
local _LP_env = (getgenv and getgenv()) or _G

if _LP_env.__LP_ToggleBtn then
    pcall(function() _LP_env.__LP_ToggleBtn:Destroy() end)
    _LP_env.__LP_ToggleBtn = nil
end

local _LP_ScreenGui = Instance.new("ScreenGui")
_LP_ScreenGui.Name = "LP_Toggle"
_LP_ScreenGui.ResetOnSpawn = false
_LP_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_LP_ScreenGui.DisplayOrder = 99999
_LP_ScreenGui.Parent = _LP_player:WaitForChild("PlayerGui")
_LP_env.__LP_ToggleBtn = _LP_ScreenGui

local _LP_Botao = Instance.new("TextButton")
_LP_Botao.Size = UDim2.new(0, 58, 0, 58)
_LP_Botao.Position = UDim2.new(0, 15, 0, 15)
_LP_Botao.Text = "👁"
_LP_Botao.TextSize = 26
_LP_Botao.Font = Enum.Font.GothamBold
_LP_Botao.BackgroundColor3 = Color3.fromRGB(28, 32, 42)
_LP_Botao.TextColor3 = Color3.fromRGB(105, 205, 255)
_LP_Botao.AutoButtonColor = false
_LP_Botao.Parent = _LP_ScreenGui
Instance.new("UICorner", _LP_Botao).CornerRadius = UDim.new(1, 0)

local _LP_Stroke = Instance.new("UIStroke")
_LP_Stroke.Color = Color3.fromRGB(80, 190, 255)
_LP_Stroke.Thickness = 2
_LP_Stroke.Transparency = 0.2
_LP_Stroke.Parent = _LP_Botao

local _LP_visivel = true

local function _LP_acharJanela()
    local pg = _LP_player:FindFirstChildOfClass("PlayerGui")
    if not pg then return nil end
    for _, gui in ipairs(pg:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "LP_Toggle" then
            if gui.Name == "Fluent" or gui.Name:find("Fluent", 1, true) then
                return gui
            end
        end
    end
    for _, gui in ipairs(pg:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "LP_Toggle" and gui.Enabled then
            if gui:FindFirstChild("MainFrame", true)
            or gui:FindFirstChild("RootFrame", true) then
                return gui
            end
        end
    end
    return nil
end

local function _LP_setVisivel(v)
    _LP_visivel = v
    local janela = _LP_acharJanela()
    if janela then janela.Enabled = v end
    _LP_Botao.Text = v and "👁" or "🚫"
    _LP_Botao.TextColor3 = v and Color3.fromRGB(105, 205, 255) or Color3.fromRGB(255, 100, 100)
    _LP_Stroke.Color = v and Color3.fromRGB(80, 190, 255) or Color3.fromRGB(255, 100, 100)
end

_LP_Botao.MouseButton1Click:Connect(function()
    _LP_setVisivel(not _LP_visivel)
end)

local _LP_dragging, _LP_dragInput, _LP_dragStart, _LP_startPos
_LP_Botao.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        _LP_dragging = true
        _LP_dragStart = input.Position
        _LP_startPos = _LP_Botao.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                _LP_dragging = false
            end
        end)
    end
end)
_LP_Botao.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseMovement then
        _LP_dragInput = input
    end
end)
_LP_UIS.InputChanged:Connect(function(input)
    if input == _LP_dragInput and _LP_dragging then
        local delta = input.Position - _LP_dragStart
        _LP_Botao.Position = UDim2.new(
            _LP_startPos.X.Scale, _LP_startPos.X.Offset + delta.X,
            _LP_startPos.Y.Scale, _LP_startPos.Y.Offset + delta.Y
        )
    end
end)

print("[LP] Botão flutuante carregado ✓")
