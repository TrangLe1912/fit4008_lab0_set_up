[← Trang bắt đầu](../README.md)

# Phần X. Xử lý các lỗi thường gặp

## 26. Tra cứu lỗi và cách khắc phục

| Lỗi / hiện tượng | Nguyên nhân có thể | Cách xử lý |
| --- | --- | --- |
| Không tìm thấy MSSQL | Chưa cài / sai extension | Kiểm tra ms-mssql.mssql |
| Connection refused | Dịch vụ chưa chạy / sai cổng | Kiểm tra Services và TCP/IP |
| Connection timeout | Mạng, firewall, VPN, địa chỉ | Kiểm tra IP, port, Tailscale |
| Login failed – 18456 | Sai login, bị vô hiệu hóa, lỗi xác thực | Kiểm tra Authentication và tài khoản |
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

Thay C: bằng ổ chứa dữ liệu. Đối chiếu hai giá trị PhysicalBytesPerSectorForAtomicity và PhysicalBytesPerSectorForPerformance. Nếu giá trị lớn nhất vượt 4096 byte và log phù hợp với lỗi sector, liên hệ giảng viên và làm theo [9]. Nếu không, tiếp tục chẩn đoán log. Không tự sửa Registry, xóa dữ liệu hoặc gỡ SQL Server.

## 27. Quy trình chẩn đoán lỗi kết nối

Không cài lại toàn bộ SQL Server ngay khi gặp lỗi. Bỏ qua bước kiểm tra cổng nếu kết nối local không dùng TCP.

![Minh họa 26](../assets/images/fig-26.png)

*Hình 26. Quy trình chẩn đoán lỗi theo từng lớp.*

Khi cần hỗ trợ, gửi hệ điều hành, hình thức kết nối, bước đang thực hiện và thông báo lỗi. Che mật khẩu, token, tên tài khoản, IP và hostname riêng trước khi chia sẻ ảnh hoặc log.

[← Trang bắt đầu](../README.md)
