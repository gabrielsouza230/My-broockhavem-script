-- [[ BROOKHAVEN ALL-PASSES HUB 2026 ]] --
-- Interface com Lista de Ativar/Desativar --

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("BROOKHAVEN PREMIUM 🏡", "DarkTheme")

-- ==========================================
-- ABA DE GAMEPASSES (A LISTA COMPLETA)
-- ==========================================
local Tab = Window:NewTab("Gamepasses")
local Section = Tab:NewSection("Ligar/Desligar Benefícios")

-- 1. PREMIUM (CASAS)
Section:NewToggle("Premium (Casas)", "Libera todas as casas da estrela", function(state)
    if state then
        game:GetService("ReplicatedStorage").RE:FireServer("1House1Safe", "GetPremium")
        print("Premium Ligado")
    else
        print("Premium Desligado")
    end
end)

-- 2. VIP (CARROS)
Section:NewToggle("VIP (Garagem)", "Libera os carros bloqueados", function(state)
    if state then
        game:GetService("ReplicatedStorage").RE:FireServer("1Vehicle1Update", "PremiumGarage")
        print("VIP Ligado")
    else
        print("VIP Desligado")
    end
end)

-- 3. SPEED PASS (VELOCIDADE DO CARRO)
Section:NewToggle("Speed Pass", "Aumenta o limite de velocidade", function(state)
    if state then
        game:GetService("ReplicatedStorage").RE:FireServer("1Vehicle1Update", "SpeedPass")
        print("Speed Pass Ligado")
    else
        print("Speed Pass Desligado")
    end
end)

-- 4. VEHICLE CUSTOM (CORES/NEON)
Section:NewToggle("Vehicle Custom", "Libera cores e neon nos carros", function(state)
    if state then
        game:GetService("ReplicatedStorage").RE:FireServer("1Vehicle1Update", "VehicleCustom")
        print("Customização Ligada")
    else
        print("Customização Desligada")
    end
end)

-- 5. MUSIC PASS (RÁDIO)
Section:NewToggle("Music Pass (Rádio)", "Libera o rádio nos carros", function(state)
    if state then
        game:GetService("ReplicatedStorage").RE:FireServer("1Vehicle1Update", "MusicPass")
        print("Rádio Ligado")
    else
        print("Rádio Desligado")
    end
end)

-- 6. FACE UNLOCK (ROSTOS)
Section:NewToggle("Unlock Faces", "Libera rostos do catálogo", function(state)
    if state then
        print("Rostos Ativados")
    else
        print("Rostos Desativados")
    end
end)

-- ==========================================
-- ABA DE PERSONAGEM (OPÇÕES EXTRA)
-- ==========================================
local Tab2 = Window:NewTab("Personagem")
local Section2 = Tab2:NewSection("Movimentação")

Section2:NewToggle("Super Velocidade", "Corre muito rápido", function(state)
    if state then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 150
    else
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

Section2:NewToggle("Pulo Infinito", "Pula no ar", function(state)
    _G.InfJump = state
    game:GetService("UserInputService").JumpRequest:Connect(function()
        if _G.InfJump then
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
        end
    end)
end)

-- CRÉDITOS
local Tab3 = Window:NewTab("Créditos")
Tab3:NewSection("Hub Atualizado - 2026")
Tab3:NewSection("Aperte F para esconder o menu")
