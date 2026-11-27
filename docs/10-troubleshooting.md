[← Trang bắt đầu](../README.md)

# Phần X. Xử lý các lỗi thường gặp

## 26. Tra cứu lỗi và cách khắc phục

| Lỗi / hiện tượng | Nguyên nhân có thể | Cách xử lý |
| --- | --- | --- |
| Không tìm thấy MSSQL | Chưa cài / sai extension | Kiểm tra ms-mssql.mssql |
| Connection refused | Dịch vụ chưa chạy / sai cổng | Kiểm tra Services và TCP/IP |
| Connection timeout | Sai tên instance, dịch vụ chưa chạy hoặc sai cổng TCP local | Kiểm tra dịch vụ SQL Server và Server trong VS Code. Nếu dùng TCP, đối chiếu cổng đã cấu hình. |
| Login failed – 18456 | Sai phương thức xác thực hoặc tài khoản chưa có quyền | Chọn Windows Authentication và kiểm tra tài khoản Windows đã thêm khi cài SQL Server. |
| Certificate not trusted | Không tin cậy chứng chỉ server | Theo hướng dẫn xác thực chứng chỉ |
| Cannot open database – 4060 | DB không có, không khả dụng / thiếu quyền | Kiểm tra tên DB, liên hệ GV |
| Invalid object name – 208 | Sai bảng, schema hoặc database | Kiểm tra DB_NAME() và Object Explorer |
| Permission denied – 229 | Thiếu quyền | Liên hệ giảng viên |
| Git is not recognized | Git chưa cài / không có PATH | Cài hoặc khởi động lại VS Code |
| Không tải được MSSQL dependencies | Mạng hoặc thành phần phụ thuộc | Kiểm tra mạng và log extension |
| Cài đặt báo "Wait on the Database Engine recovery handle failed" | Một khả năng: sector ổ dữ liệu lớn hơn 4 KB; cần đọc log để xác định | Kiểm tra Setup Log/ERRORLOG và sector ổ dữ liệu; xem quy trình bên dưới. Không tự sửa Registry. |

Nếu Database Engine không khởi động khi cài: kiểm tra Setup Log và ERRORLOG. Chạy PowerShell/Terminal Windows với quyền quản trị nếu cần:

```powershell
fsutil fsinfo sectorinfo C:
```

Thay C: bằng ổ chứa dữ liệu. Đối chiếu hai giá trị PhysicalBytesPerSectorForAtomicity và PhysicalBytesPerSectorForPerformance. Nếu giá trị lớn nhất vượt 4096 byte và log phù hợp với lỗi sector, liên hệ giảng viên và làm theo [8]. Nếu không, tiếp tục chẩn đoán log. Không tự sửa Registry, xóa dữ liệu hoặc gỡ SQL Server.

## 27. Quy trình chẩn đoán lỗi kết nối

1. Mở **Services** và kiểm tra đúng dịch vụ SQL Server đang chạy.
2. Kiểm tra ô **Server**. Dùng `localhost` cho default instance hoặc `localhost\TEN_INSTANCE` cho named instance.
3. Nếu đã cấu hình TCP, kiểm tra cổng local bằng `Test-NetConnection -ComputerName localhost -Port 1433` trong PowerShell. Thay `1433` bằng cổng đã đặt.
4. Kiểm tra **Windows Authentication**, mã hóa và chứng chỉ theo [hướng dẫn kết nối](07-connection.md). Chạy lại file kiểm tra sau khi kết nối thành công.

Nếu còn lỗi, gửi giảng viên phiên bản Windows, tên instance, bước đang làm và thông báo lỗi. Che thông tin cá nhân trong ảnh hoặc log.

[← Trang bắt đầu](../README.md)
