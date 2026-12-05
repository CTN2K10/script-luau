-- Khai báo đường dẫn tới tệp mã nguồn Luau từ xa (ví dụ trên GitHub)
local duongDanScript = "https://raw.githubusercontent.com/tai-khoan-cua-ban/kho-luu-tru/main/script-tieng-viet.luau"

-- Bước 1: Tải nội dung mã nguồn dưới dạng chuỗi văn bản
local taiThanhCong, noiDungMa = pcall(function()
    return game:HttpGet(duongDanScript)
end)

-- Kiểm tra xem quá trình tải có thành công hay không
if not taiThanhCong or not noiDungMa or noiDungMa == "" then
    warn("Lỗi: Không thể tải dữ liệu từ đường dẫn được cung cấp.")
    return
end

-- Bước 2: Biên dịch chuỗi mã vừa tải thành một hàm thực thi
local hamThucThi, loiBienDich = loadstring(noiDungMa)

if not hamThucThi then
    warn("Lỗi cú pháp khi biên dịch mã: " .. tostring(loiBienDich))
    return
end

-- Bước 3: Chạy hàm đã biên dịch và bắt lỗi nếu xảy ra trong lúc thực thi
local chayThanhCong, loiThucThi = pcall(hamThucThi)

if not chayThanhCong then
    warn("Lỗi trong quá trình chạy script: " .. tostring(loiThucThi))
else
    print("Đã tải và thực thi script thành công!")
end
