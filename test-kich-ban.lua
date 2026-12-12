-- ===== TEST CHAN DOAN - Aquafinal Hub =====
-- Chay file nay TRUOC khi chay script chinh.
-- Xem tab Console/log cua executor de ket qua.

local function log(msg) print("[TEST] " .. tostring(msg)) end

log("Bat dau test...")

-- Buoc 1: ham co ban
log("getgenv: " .. tostring(getgenv ~= nil))
log("loadstring: " .. tostring(loadstring ~= nil))
log("HttpGet: " .. tostring(game.HttpGet ~= nil))
log("writefile: " .. tostring(writefile ~= nil))
log("getcustomasset: " .. tostring(getcustomasset ~= nil))
log("identifyexecutor: " .. tostring((identifyexecutor and identifyexecutor()) or "khong biet"))

-- Buoc 2: getgenv luu du lieu
getgenv().WindyGuiBefore0 = getgenv().WindyGuiBefore0 or {}
log("getgenv OK")

-- Buoc 3: tai thu vien Redz GUI (giong script chinh)
local REDZ_URLS = {
    "https://raw.githubusercontent.com/actualtestsxd/redz/refs/heads/main/redz.lua",
    "https://raw.githubusercontent.com/actualtestsxd/redz/refs/heads/main/redz64.lua",
}
local loaded = false
for _, u in ipairs(REDZ_URLS) do
    local ok, err = pcall(function()
        local code = game:HttpGet(u)
        local fn, lerr = loadstring(code)
        if not fn then error("loadstring loi: " .. tostring(lerr)) end
        local res = fn()
        if type(res) ~= "table" or not res.MakeWindow then error("khong phai thu vien GUI") end
        loaded = true
    end)
    log(u .. " => " .. (ok and "OK" or ("LOI: " .. tostring(err))))
    if loaded then break end
end

if loaded then
    log("KET QUA: Thu vien GUI tai OK -> script chinh PHAI chay duoc. Neu van ko chay, gui loi cua script chinh.")
else
    log("KET QUA: Khong tai duoc thu vien GUI -> day la nguyen nhan script chinh ko chay (HttpGet bi chan / khong co mang).")
end
