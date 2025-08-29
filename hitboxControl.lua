-- hitbox Control
-- Script para reduzir a hitbox do personagem do jogador
-- Ajuste o valor de 'hitboxScale' entre 0.3 e 1 para controlar o tamanho da hitbox
-- 1 = tamanho original, 0.5 = metade do tamanho original, etc.

local Players = game:GetService("Players")

-- Regule aqui o tamanho da hitbox (entre 0.3 e 1)
local hitboxScale = 0.5

local function adjustPartHitbox(part, scale)
    if part and part:IsA("BasePart") then
        part.Size = part.Size * scale
        part.CanCollide = true
    end
end

local function adjustCharacterHitbox(character, scale)
    local partsToAdjust = {
        "Head",
        "UpperTorso",
        "LowerTorso",
        "LeftUpperArm",
        "LeftLowerArm",
        "LeftHand",
        "RightUpperArm",
        "RightLowerArm",
        "RightHand",
        "LeftUpperLeg",
        "LeftLowerLeg",
        "LeftFoot",
        "RightUpperLeg",
        "RightLowerLeg",
        "RightFoot"
    }

    for _, partName in ipairs(partsToAdjust) do
        local part = character:FindFirstChild(partName)
        if part then
            adjustPartHitbox(part, scale)
        end
    end
end

local function onCharacterAdded(character)
    character:WaitForChild("HumanoidRootPart", 5)
    adjustCharacterHitbox(character, hitboxScale)
end

local player = Players.LocalPlayer
if player then
    if player.Character then
        onCharacterAdded(player.Character)
    end
    player.CharacterAdded:Connect(onCharacterAdded)
end
Add hitboxControl.lua script
