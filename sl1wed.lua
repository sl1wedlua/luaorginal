-- 🛑 HARD ANTI LOOP (NAJWAŻNIEJSZE)
if shared.SL1WED_LOCK then return end
shared.SL1WED_LOCK = true

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- 🔑 KEY
local key = getgenv().script_key
if not key then
    task.wait(0.5)
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

-- 📥 KEYS
local success, rawKeys = pcall(function()
    return game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/keyslua/main/keys.lua")
end)

if not success then
    task.wait(0.5)
    LocalPlayer:Kick("Key system error")
    return
end

local func = loadstring(rawKeys)
if not func then
    task.wait(0.5)
    LocalPlayer:Kick("Key load error")
    return
end

local ok, keys = pcall(func)
if not ok or type(keys) ~= "table" then
    task.wait(0.5)
    LocalPlayer:Kick("Invalid key data")
    return
end

-- ❌ ZŁY KEY
if not keys[key] then
    task.wait(0.5)
    LocalPlayer:Kick("Buy The Lua First To Use It :<")
    return
end

-- ✅ DOBRY KEY → tylko raz
if not shared.SL1WED_SUCCESS then
    shared.SL1WED_SUCCESS = true
    print("KEY OK ✅")
end

-- 🚀 SCRIPT
local success2, rawScript = pcall(function()
    return game:HttpGet("https://raw.githubusercontent.com/sl1wedlua/fullsl1wedlua/main/sl1wed.lua")
end)

if not success2 then
    LocalPlayer:Kick("Script load error")
    return
end

local scriptFunc = loadstring(rawScript)
if scriptFunc then
    scriptFunc()
end
