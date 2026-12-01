[← Trang bắt đầu](../README.md)

# Phần IX. Kiểm tra môi trường thực hành

## 23. Tạo file kiểm tra

1. Mở [`scripts/environment_check.sql`](../scripts/environment_check.sql) trên GitHub và chọn **Download raw file**, hoặc lấy file từ bản ZIP của repo. Bạn cũng có thể lưu khối mã bên dưới thành `environment_check.sql`.
2. Mở file trong VS Code. Chọn kết nối **HQTCSDL-Local** và kiểm tra database đang dùng là `master`.
3. Bỏ vùng chọn văn bản nếu đang bôi đen một đoạn. Chọn **Run Query** để chạy toàn bộ file và xem đủ ba bảng kết quả.

## 24. Chạy truy vấn kiểm tra (chỉ đọc)

```sql
-- LAB00 - Kiem tra moi truong (chi doc)
SELECT 1 AS ConnectionTest;

SELECT @@VERSION AS SQLServerVersion;

SELECT
    SERVERPROPERTY('MachineName') AS ServerName,
    SERVERPROPERTY('ProductVersion') AS ProductVersion,
    SERVERPROPERTY('Edition') AS Edition,
    DB_NAME() AS CurrentDatabase;
```

Kết quả mong đợi (minh họa):

| ConnectionTest |
| --- |
| 1 |

Ba truy vấn chỉ đọc thông tin, không tạo database, bảng hoặc thay đổi dữ liệu. Phiên bản SQL Server 2022 có `ProductVersion` bắt đầu bằng `16.`. Nếu khác, báo giảng viên; không tự gỡ/cài lại.

## 25. Xác nhận kết quả

Đạt khi cả ba truy vấn chạy không lỗi, ConnectionTest = 1 và kết quả phiên bản, máy chủ, database được hiển thị. Nếu phiên bản khác SQL Server 2022 hoặc kết nối chưa thành công, ghi trạng thái CẦN HỖ TRỢ.

## Kiểm tra hỗ trợ bằng PowerShell (tùy chọn)

Script chỉ đọc thông tin Git, dịch vụ SQL Server và cổng TCP khi được yêu cầu. Mở PowerShell tại **thư mục gốc của repo Lab00** (thư mục chứa `README.md`, `scripts/` và `docs/`).

Nếu chạy file `.ps1` báo "running scripts is disabled" hoặc bị ExecutionPolicy chặn, dùng lệnh sau với script đã tải từ repo học phần:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\check_windows.ps1
```

`-ExecutionPolicy Bypass` trong lệnh này chỉ áp dụng cho tiến trình PowerShell vừa mở, không đổi chính sách lâu dài của máy và không cần mở PowerShell bằng quyền quản trị. Nếu máy được quản lý bằng Group Policy và vẫn chặn script, chạy trực tiếp hai lệnh kiểm tra sau rồi báo giảng viên:

```powershell
git --version
Get-Service -Name 'MSSQL*' -ErrorAction SilentlyContinue | Select-Object Name,Status
```

Mặc định, script hiển thị thông báo **đã bỏ qua kiểm tra TCP**. Chỉ khi cần chẩn đoán kết nối TCP và đã biết cổng của instance, thêm `-Port` (thay `1433` bằng cổng thực tế):

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\check_windows.ps1 -Port 1433
```

Named instance như `localhost\SQLEXPRESS` hoặc `localhost\SQL2022` có thể dùng cổng động; kết nối local cũng có thể dùng giao thức khác TCP. Vì vậy, `TcpTestSucceeded = False` trên cổng 1433 **không tự động có nghĩa Lab00 chưa đạt**. Đối chiếu kết nối VS Code và ba truy vấn ở trên; chỉ chẩn đoán cổng nếu đang cần kết nối qua TCP. Không đổi cổng chỉ để có kết quả True nếu đã kết nối local thành công.

[← Trang bắt đầu](../README.md)
