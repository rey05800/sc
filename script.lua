-- ==============================================
-- Jabar Hub • Gabungan Auto Marshmallow + Hapus Benda
-- ALUR SESUAI PERMINTAAN: Gula + Gelatin sekaligus, otomatis tekan E
-- ==============================================
if not game:IsLoaded() then game.Loaded:Wait() end

-- Layanan Roblox
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Mouse = Players.LocalPlayer:GetMouse()

-- Hapus tampilan lama jika ada
if CoreGui:FindFirstChild("JabarHub") then
    CoreGui.JabarHub:Destroy()
    task.wait(0.2)
end

-- ==============================================
-- TAMPILAN MENU UTAMA
-- ==============================================
local JabarHub = Instance.new("ScreenGui")
JabarHub.Name = "JabarHub"
JabarHub.ResetOnSpawn = false
JabarHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
JabarHub.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 360, 0, 420)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
MainFrame.Parent = JabarHub
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)

-- Judul
local Judul = Instance.new("TextLabel", MainFrame)
Judul.Size = UDim2.new(1,0,0,40)
Judul.Position = UDim2.new(0,0,0,10)
Judul.BackgroundTransparency = 1
Judul.Text = "Jabar Hub • Fitur Lengkap"
Judul.TextColor3 = Color3.new(1,1,1)
Judul.TextSize = 18
Judul.Font = Enum.Font.SourceSansBold

-- ==============================================
-- BAGIAN AUTO MARSHMALLOW
-- ==============================================
local JudulMS = Instance.new("TextLabel", MainFrame)
JudulMS.Size = UDim2.new(1,-20,0,25)
JudulMS.Position = UDim2.new(0,10,0,50)
JudulMS.BackgroundTransparency = 1
JudulMS.Text = "🍡 Auto Marshmallow"
JudulMS.TextColor3 = Color3.fromRGB(255,245,120)
JudulMS.TextSize = 16
JudulMS.Font = Enum.Font.SourceSansBold
JudulMS.TextXAlignment = Enum.TextXAlignment.Left

-- Status
local Status = Instance.new("TextLabel", MainFrame)
Status.Size = UDim2.new(1,-20,0,22)
Status.Position = UDim2.new(0,15,0,75)
Status.BackgroundTransparency = 1
Status.Text = "Status: Menunggu"
Status.TextColor3 = Color3.fromRGB(180,180,180)
Status.TextSize = 13
Status.Font = Enum.Font.SourceSansItalic
Status.TextXAlignment = Enum.TextXAlignment.Left

-- Statistik Marshmallow
local BagianStat = Instance.new("Frame", MainFrame)
BagianStat.Size = UDim2.new(1,-30,0,80)
BagianStat.Position = UDim2.new(0,15,0,100)
BagianStat.BackgroundTransparency = 1

local function TeksHijau(isi, posisi)
    local teks = Instance.new("TextLabel", BagianStat)
    teks.Size = UDim2.new(1,0,0,18)
    teks.Position = posisi
    teks.BackgroundTransparency = 1
    teks.Text = isi
    teks.TextColor3 = Color3.fromRGB(140,220,130)
    teks.TextSize = 15
    teks.Font = Enum.Font.SourceSans
    teks.TextXAlignment = Enum.TextXAlignment.Left
    return teks
end

local Kecil = TeksHijau("Kecil: 0", UDim2.new(0,0,0,0))
local Sedang = TeksHijau("Sedang: 0", UDim2.new(0,0,0,18))
local Besar = TeksHijau("Besar: 0", UDim2.new(0,0,0,36))

-- Bahan-Bahan
local BagianBahan = Instance.new("Frame", MainFrame)
BagianBahan.Size = UDim2.new(1,-30,0,60)
BagianBahan.Position = UDim2.new(0,15,0,190)
BagianBahan.BackgroundTransparency = 1

local function TeksUngu(isi, posisi)
    local teks = Instance.new("TextLabel", BagianBahan)
    teks.Size = UDim2.new(1,0,0,18)
    teks.Position = posisi
    teks.BackgroundTransparency = 1
    teks.Text = isi
    teks.TextColor3 = Color3.fromRGB(170,170,230)
    teks.TextSize = 15
    teks.Font = Enum.Font.SourceSans
    teks.TextXAlignment = Enum.TextXAlignment.Left
    return teks
end

local Air = TeksUngu("Air: 0", UDim2.new(0,0,0,0))
local Gula = TeksUngu("Kantong Gula: 0", UDim2.new(0,0,0,18))
local Gelatin = TeksUngu("Gelatin: 0", UDim2.new(0,0,0,36))

-- Tombol Mulai/Hentikan MS
local TombolMS = Instance.new("TextButton", MainFrame)
TombolMS.Size = UDim2.new(1,-20,0,40)
TombolMS.Position = UDim2.new(0,10,0,260)
TombolMS.BackgroundColor3 = Color3.fromRGB(0,170,10)
TombolMS.Text = "Mulai Otomatis MS"
TombolMS.TextColor3 = Color3.new(1,1,1)
TombolMS.TextSize = 18
TombolMS.Font = Enum.Font.SourceSansBold
TombolMS.AutoButtonColor = false
Instance.new("UICorner", TombolMS).CornerRadius = UDim.new(0,8)

-- ==============================================
-- BAGIAN HAPUS & KEMBALIKAN BENDA
-- ==============================================
local JudulHapus = Instance.new("TextLabel", MainFrame)
JudulHapus.Size = UDim2.new(1,-20,0,25)
JudulHapus.Position = UDim2.new(0,10,0,310)
JudulHapus.BackgroundTransparency = 1
JudulHapus.Text = "🗑️ Hapus / Kembalikan Benda"
JudulHapus.TextColor3 = Color3.fromRGB(255,120,120)
JudulHapus.TextSize = 16
JudulHapus.Font = Enum.Font.SourceSansBold
JudulHapus.TextXAlignment = Enum.TextXAlignment.Left

-- Tombol Aktifkan Mode Hapus
local TombolHapus = Instance.new("TextButton", MainFrame)
TombolHapus.Size = UDim2.new(0.47,-5,0,40)
TombolHapus.Position = UDim2.new(0,10,0,340)
TombolHapus.BackgroundColor3 = Color3.fromRGB(150,50,50)
TombolHapus.Text = "Mode Hapus"
TombolHapus.TextColor3 = Color3.new(1,1,1)
TombolHapus.TextSize = 16
TombolHapus.Font = Enum.Font.SourceSansBold
TombolHapus.AutoButtonColor = false
Instance.new("UICorner", TombolHapus).CornerRadius = UDim.new(0,8)

-- Tombol Aktifkan Mode Kembalikan
local TombolKembali = Instance.new("TextButton", MainFrame)
TombolKembali.Size = UDim2.new(0.47,-5,0,40)
TombolKembali.Position = UDim2.new(0.53,5,0,340)
TombolKembali.BackgroundColor3 = Color3.fromRGB(50,100,150)
TombolKembali.Text = "Kembalikan Terakhir"
TombolKembali.TextColor3 = Color3.new(1,1,1)
TombolKembali.TextSize = 16
TombolKembali.Font = Enum.Font.SourceSansBold
TombolKembali.AutoButtonColor = false
Instance.new("UICorner", TombolKembali).CornerRadius = UDim.new(0,8)

-- ==============================================
-- SISTEM KERJA AUTO MARSHMALLOW
-- ==============================================
local AktifMS = false
local PemainLokal = Players.LocalPlayer

local function AmbilKarakter()
    return PemainLokal.Character or PemainLokal.CharacterAdded:Wait()
end

local function PegangBarang(namaBarang)
    local karakter = AmbilKarakter()
    local tubuh = karakter:FindFirstChildOfClass("Humanoid")
    if not tubuh or tubuh.Health <= 0 then return false end
    local tas = PemainLokal:FindFirstChild("Backpack")
    if not tas then return false end
    if karakter:FindFirstChild(namaBarang) then return true end
    local barang = tas:FindFirstChild(namaBarang)
    if not barang then return false end
    tubuh:EquipTool(barang)
    task.wait(0.35)
    return true
end

-- ✅ Otomatis Tekan E
local function TekanE()
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.1)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    task.wait(0.3)
end

local function GunakanKompor(kataKunci)
    local karakter = AmbilKarakter()
    local posisi = karakter:FindFirstChild("HumanoidRootPart")
    if not posisi then return false end
    local perintahTerbaik, jarakTerbaik = nil, math.huge
    kataKunci = kataKunci:lower()

    for _, benda in ipairs(Workspace:GetDescendants()) do
        if benda:IsA("ProximityPrompt") and benda.Enabled then
            local induk = benda.Parent
            local posInduk = induk:IsA("BasePart") and induk.Position
                or induk:FindFirstChild("HumanoidRootPart") and induk.HumanoidRootPart.Position
                or induk:IsA("Model") and induk:GetPivot().Position
            if posInduk then
                local jarak = (posisi.Position - posInduk).Magnitude
                if jarak < benda.MaxActivationDistance and jarak < jarakTerbaik and induk.Name:lower():find(kataKunci) then
                    perintahTerbaik = benda
                    jarakTerbaik = jarak
                end
            end
        end
    end

    if perintahTerbaik then
        if type(fireproximityprompt) == "function" then
            fireproximityprompt(perintahTerbaik)
        else
            perintahTerbaik:InputHoldBegin()
            TekanE()
            task.wait(perintahTerbaik.HoldDuration + 0.15)
            perintahTerbaik:InputHoldEnd()
        end
        task.wait(0.4)
        return true
    end
    return false
end

-- Cek Barang
task.spawn(function()
    while task.wait(0.5) do
        if not JabarHub:IsDescendantOf(CoreGui) then break end
        local a, g, ge, k, s, b = 0,0,0,0,0,0
        local function CekBarang(induk)
            if not induk then return end
            for _, barang in ipairs(induk:GetChildren()) do
                if barang:IsA("Tool") then
                    local nama = barang.Name
                    if nama == "Water" then a +=1
                    elseif nama == "Sugar Block Bag" then g +=1
                    elseif nama == "Gelatin" then ge +=1
                    elseif nama:lower():find("small marshmallow") then k +=1
                    elseif nama:lower():find("medium marshmallow") then s +=1
                    elseif nama:lower():find("large marshmallow") then b +=1
                    end
                end
            end
        end
        CekBarang(PemainLokal:FindFirstChild("Backpack"))
        CekBarang(AmbilKarakter())
        Kecil.Text = "Kecil: "..k
        Sedang.Text = "Sedang: "..s
        Besar.Text = "Besar: "..b
        Air.Text = "Air: "..a
        Gula.Text = "Kantong Gula: "..g
        Gelatin.Text = "Gelatin: "..ge
    end
end)

-- ✅ PROSES SESUAI PERMINTAAN
task.spawn(function()
    while task.wait(0.6) do
        if not AktifMS then
            if Status.Text ~= "Status: Menunggu" then Status.Text = "Status: Menunggu" end
            continue
        end
        local tubuh = AmbilKarakter():FindFirstChildOfClass("Humanoid")
        if not tubuh or tubuh.Health <= 0 then
            Status.Text = "Status: Menunggu karakter..."
            task.wait(2)
            continue
        end

        -- Langkah 1: Masukkan Air
        Status.Text = "Memasukkan Air..."
        if not PegangBarang("Water") then Status.Text = "Air habis!"; task.wait(2); continue end
        TekanE() -- Tekan E setelah pegang
        if not GunakanKompor("stove") and not GunakanKompor("cook") then Status.Text = "Kompor tidak ditemukan!"; task.wait(2); continue end
        for detik = 10,1,-1 do if not AktifMS then break end; Status.Text = "Mencampur Air: "..detik.." dtk"; task.wait(1) end

        -- Langkah 2: Masukkan Gula + Gelatin SEKALIGUS
        if not AktifMS then continue end
        Status.Text = "Memasukkan Gula..."
        if not PegangBarang("Sugar Block Bag") then Status.Text = "Gula habis!"; task.wait(2); continue end
        TekanE() -- Tekan E
        GunakanKompor("stove")
        task.wait(1.2)

        if not AktifMS then continue end
        Status.Text = "Memasukkan Gelatin..."
        if not PegangBarang("Gelatin") then Status.Text = "Gelatin habis!"; task.wait(2); continue end
        TekanE() -- Tekan E
        GunakanKompor("stove")
        task.wait(1.5)

        -- Langkah 3: Tunggu 45 Detik
        if not AktifMS then continue end
        for detik = 45,1,-1 do if not AktifMS then break end; Status.Text = "Mengental: "..detik.." dtk"; task.wait(1) end

        -- Langkah 4: Ambil dengan Kantong Kosong
        if not AktifMS then continue end
        Status.Text = "Mengambil dengan Kantong Kosong..."
        if PegangBarang("Empty Bag") or PegangBarang("Bag") then
            TekanE() -- Tekan E
            GunakanKompor("stove")
            task.wait(2.2)
        else
            Status.Text = "Kantong kosong tidak ada!"
            task.wait(2)
        end
    end
end)

-- ==============================================
-- SISTEM HAPUS & KEMBALIKAN BENDA
-- ==============================================
local DeletedObjects = {}
local MAX_SAVED = 100
local ModeHapusAktif = false

local function saveDeletedObject(obj)
    if not obj then return end
    local clone = obj:Clone()
    local parent = obj.Parent
    local cf = nil
    if obj:IsA("BasePart") then
        cf = obj.CFrame
    elseif obj:IsA("Model") and obj.PrimaryPart then
        cf = obj.PrimaryPart.CFrame
    end
    table.insert(DeletedObjects, {Clone = clone, Parent = parent, CFrame = cf})
    if #DeletedObjects > MAX_SAVED then table.remove(DeletedObjects, 1) end
end

local function restoreLast()
    if #DeletedObjects == 0 then
        Status.Text = "⚠️ Tidak ada benda yang dikembalikan"
        return
    end
    local data = table.remove(DeletedObjects)
    local obj = data.Clone
    local parent = data.Parent
    local cf = data.CFrame
    obj.Parent = parent
    if cf then
        if obj:IsA("BasePart") then obj.CFrame = cf
        elseif obj:IsA("Model") and obj.PrimaryPart then obj:SetPrimaryPartCFrame(cf) end
    end
    Status.Text = "✅ Benda terakhir dikembalikan"
end

-- Klik untuk hapus
Mouse.Button1Down:Connect(function()
    if not ModeHapusAktif then return end
    if not Mouse.Target then return end
    local target = Mouse.Target
    local model = target:FindFirstAncestorOfClass("Model")
    if model and model:FindFirstChild("Humanoid") and model == AmbilKarakter() then return end
    saveDeletedObject(target)
    pcall(function() target:Destroy() end)
    Status.Text = "🗑️ Benda dihapus"
end)

-- ==============================================
-- TOMBOL PENGATURAN
-- ==============================================
TombolMS.MouseButton1Click:Connect(function()
    AktifMS = not AktifMS
    TombolMS.BackgroundColor3 = AktifMS and Color3.fromRGB(170,0,10) or Color3.fromRGB(0,170,10)
    TombolMS.Text = AktifMS and "Hentikan Otomatis MS" or "Mulai Otomatis MS"
end)

TombolHapus.MouseButton1Click:Connect(function()
    ModeHapusAktif = not ModeHapusAktif
    TombolHapus.BackgroundColor3 = ModeHapusAktif and Color3.fromRGB(200,0,0) or Color3.fromRGB(150,50,50)
    Status.Text = ModeHapusAktif and "🖱️ Klik benda untuk menghapus" or "Mode Hapus dimatikan"
end)

TombolKembali.MouseButton1Click:Connect(function()
    restoreLast()
end)

-- Sembunyi/Tampil menu dengan tombol K
UserInputService.InputBegan:Connect(function(input, diproses)
    if diproses then return end
    if input.KeyCode == Enum.KeyCode.K then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

print("✅ Skrip sesuai permintaan berhasil dimuat!")
