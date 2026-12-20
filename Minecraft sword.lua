-- This file was deobfuscated & Cleaned using SigmaBot V7 | .gg/Zame2JAGDr

local workspaceService = game:GetService("Workspace")
local v1 = {}
local seen = {}
local v2 = {}

for _, value in ipairs(({
replacement_rules = {
{
name = "Profile 1", replace_ids = { 12482022259 }, mode = "id", enabled = true, }, {
name = "Profile 2", replace_ids = { 12482022430 }, mode = "id", enabled = true, }, {
name = "iyfngfx", replace_ids = { 12482022363 }, mode = "id", enabled = true, with_id = 80284807452756, }, {
name = "minecraft hitmarker", replace_ids = { 13455968853 }, mode = "id", enabled = true, with_id = 135681095320980, }, {
name = "minecraft hitmarker", replace_ids = { 13455968789 }, mode = "id", enabled = true, with_id = 135681095320980, }, {
name = "minecraft backstab sound", replace_ids = { 13160400909 }, mode = "id", enabled = true, with_id = 127482304281110, }, {
name = "inspect might be buggy", replace_ids = { 12613329711 }, mode = "id", enabled = true, with_id = 18742879471, }, {
name = "wowwow Mojang sorry", replace_ids = { 17160800983 }, mode = "cdn", enabled = true, cdn_url = "https://cdn.jsdelivr.net/gh/mizcanscripts/Fleasion-Mods@main/BYDEFAULT/KNIFE/MINECRAFT/Images/sword.png", }, }, }).replacement_rules) do
    if value.enabled ~= false and type(value.replace_ids) == "table" then
        for _, value2 in ipairs(value.replace_ids) do
            local v3 = tostring(value2)

            if value.mode == "id" then
                if value.with_id ~= nil then
                    v1[v3] = "rbxassetid://" .. tostring(value.with_id)
                else
                    seen[v3] = true
                end
        elseif value.mode == "cdn" and type(value.cdn_url) == "string" then
            v2[v3] = value.cdn_url
        end
end
end
end

if not isfolder("MZX") then
end

if not isfolder("MZX/assets") then
end

if not isfolder("MZX/assets/Fleasion") then
end

if not isfolder("MZX/assets/Fleasion/Assets") then
end

local v4 = {}
local v5 = setmetatable({}, { __mode = "k" })

local function f1(p1)
    if p1 == nil then
        return nil
    end

local text = tostring(p1)
local rbxassetidD = text:match("^rbxassetid://(%d+)$")

if rbxassetidD then
    return rbxassetidD
end

local idD = text:match("[?&]id=(%d+)")

if idD then
    return idD
end

if text:match("^%d+$") then
    return text
end

return nil
end

local function getLower(text2)
    local w = (text2:match("^[^?]+") or text2):match("(%.[%w]+)$")
    return w and w:lower() or ".asset"
end

local function getText(p2)
    local v6 = 2166136261

    for i = 1, #p2 do
        v6 = bit32.bxor(v6, string.byte(p2, i)) * 16777619 % 4294967296
    end

return string.format("%08x", v6)
end

local function f2(key)
    if v4[key] then
        return v4[key]
    end

local message = "MZX/assets/Fleasion/Assets" .. "/" .. getText(key) .. getLower(key)
local v7

if not isfile(message) then
    local v8
    v8, v7 = pcall(function() return game:HttpGet(key) end)

    if not v8 or type(v7) ~= "string" or #v7 == 0 then
        warn("[r37q] Download failed:", key)
        return nil
    end

if not pcall(function() writefile(message, v7) end) or not isfile(message) then
warn("[r37q] Cache write failed:", message)
return nil
end
end

local ok, result = pcall(function() return getcustomasset(message) end)

if not ok or not result then
    warn("[r37q] getcustomasset failed:", message)
    return nil
end

v4[key] = result
return result
end

local function f3(instance, key2)
    if not instance or not instance.Parent then
        return
    end

local ok2, result2 = pcall(function() return instance[key2] end)

if not ok2 then
    return
end

local v9 = f1(result2)

if not v9 then
    return
end

if seen[v9] then
    pcall(function() instance:Destroy() end)
    return
end

local v10 = v1[v9]

if v10 then
    pcall(function() instance[key2] = v10 end)
    return
end

local v11 = v2[v9]

if not v11 then
    return
end

local v12 = f2(v11)

if not v12 then
    return
end

pcall(function() instance[key2] = v12 end)
end

local v13 = {
MeshPart = { "MeshId", "TextureID" }, SpecialMesh = { "MeshId", "TextureId" }, Decal = { "Texture" }, Texture = { "Texture" }, ImageLabel = { "Image" }, ImageButton = { "Image" }, Sound = { "SoundId" }, }

local function f4(descendant)
    if not descendant or not descendant.Parent then
        return
    end

local list = v13[descendant.ClassName]

if not list then
    return
end

for _, value3 in ipairs(list) do
    f3(descendant, value3)
end

if v5[descendant] then
    return
end

local list2 = {}

for _, value4 in ipairs(list) do
    local ok3, result3 = pcall(function() return descendant:GetPropertyChangedSignal(value4) end)

    if ok3 and result3 then
        list2[#list2 + 1] = result3:Connect(function() f3(descendant, value4) end)
    end
end

v5[descendant] = list2
end

for _, value5 in ipairs(workspaceService:GetDescendants()) do
    f4(value5)
end

workspaceService.DescendantAdded:Connect(function(descendant2) f4(descendant2) end)

print("[r37q] Loaded")
print("[r37q] Cache:", "MZX/assets/Fleasion/Assets")