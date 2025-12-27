-- Murderers VS Sheriffs Duels Script with Fixed Shoot Through Walls, Hitbox Opt
-- Load the GUI library
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard"))()
local Window = Library:NewWindow("Murderers VS Sheriffs Script")

-- Create sections for the GUI
local CombatSection = Window:NewSection("Combat")
local VisualSection = Window:NewSection("Visuals")
local MovementSection = Window:NewSection("Movement")

-- Variables for settings
_G.HitboxEnabled = false
_G.HitboxSize = 5
_G.ESPEnabled = false
_G.ShootThroughWallsEnabled = false
_G.NoClipEnabled = false

-- Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

-- Hitbox Expander Function
local function UpdateHitboxes()
    while _G.HitboxEnabled do
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                pcall(function()
                    local humanoidRootPart = player.Character.HumanoidRootPart
                    if humanoidRootPart then
                        humanoidRootPart.Size = Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize)
                        humanoidRootPart.Transparency = 0.7
                        humanoidRootPart.BrickColor = BrickColor.new("Really blue")
                        humanoidRootPart.Material = "Neon"
                        humanoidRootPart.CanCollide =
