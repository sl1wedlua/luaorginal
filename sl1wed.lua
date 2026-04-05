local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local key = (getgenv and getgenv().script_key) or nil
if not key then
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

-- KEYS
local rawKeys = game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/keyslua/main/keys.lua")
local func = loadstring(rawKeys)

if not func then
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

local keys = func()
if type(keys) ~= "table" then
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

if not keys[key] then
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

print("KEY OK ✅")

-- SCRIPT
local rawScript = game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/fullsl1wedlua/main/sl1wed.lua")
local scriptFunc = loadstring(rawScript)

if not scriptFunc then
    LocalPlayer:Kick("Script error. Rejoin.")
    return
end

scriptFunc()
