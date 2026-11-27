[← Trang bắt đầu](../README.md)

# Phần VII. Kết nối SQL Server từ VS Code

## 17. Lựa chọn hình thức kết nối

![Minh họa 20](../assets/images/fig-20.png)

*Hình 20. So sánh kết nối local và remote.*

## 18. Kết nối SQL Server trên máy cá nhân

Bước 1. Mở VS Code.

Bước 2. Chọn biểu tượng SQL Server bên trái.

Bước 3. Chọn Add Connection hoặc MS SQL: Connect.

Bước 4. Nhập thông tin kết nối theo bảng.

Bước 5. Chọn Connect.

![Minh họa 21](../assets/images/fig-21.png)

*Hình 21. Ví dụ kết nối local khi cần bật Trust Server Certificate. Hình tái dựng, không phải ảnh chụp màn hình thật.*

| Tham số | Giá trị |
| --- | --- |
| Server | localhost (default) hoặc localhost\SQL2022 (named instance ví dụ) |
| Server TCP 1433 | tcp:localhost,1433 (nếu đã cấu hình; thay bằng cổng thực tế) |
| Authentication Type | Windows Authentication / Integrated |
| Database | master |
| Encrypt | Mandatory / bật mã hóa |
| Trust Server Certificate | False nếu chứng chỉ hợp lệ; True chỉ khi cần trên máy cá nhân |
| Profile Name | HQTCSDL-Local |

Lưu ý. Nếu SQL Server cá nhân sử dụng chứng chỉ tự ký và VS Code báo lỗi chứng chỉ không được tin cậy, có thể bật Trust Server Certificate cho kết nối local thử nghiệm, giữ Encrypt = Mandatory. Thao tác này bỏ qua xác thực chứng chỉ máy chủ. Với máy chủ dùng chung, làm theo Mục 19.4.

Khi kết nối thành công, Object Explorer hiển thị các đối tượng được phép xem.

![Minh họa 22](../assets/images/fig-22.png)

*Hình 22. Danh sách database minh họa. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

## 19. Kết nối SQL Server trên máy chủ từ xa

### 19.1. Thông tin do giảng viên cung cấp

| Tham số | Giá trị |
| --- | --- |
| Địa chỉ máy chủ | SERVER_IP hoặc tên được cấp |
| Port | 1433 hoặc cổng được thông báo |
| Username | Tài khoản sinh viên |
| Password | Mật khẩu được cấp riêng |
| Database | Database kiểm tra do giảng viên chỉ định (không yêu cầu EventPass) |
| Truy cập mạng | Theo thông báo giảng viên |

Nếu giảng viên yêu cầu Tailscale, làm theo [hướng dẫn Tailscale](08-tailscale.md) trước khi kiểm tra mạng. Chỉ dùng tài khoản và địa chỉ được cấp. Nếu chưa nhận được thông tin, báo CHỜ CẤP QUYỀN; không dùng tài khoản người khác.

### 19.2. Kiểm tra kết nối trên Windows

```powershell
Test-NetConnection -ComputerName SERVER_IP -Port 1433
```

Thay `SERVER_IP` bằng địa chỉ được cấp và `1433` bằng cổng được thông báo. Kết quả mong đợi là `TcpTestSucceeded : True`.

### 19.3. Kiểm tra kết nối trên macOS

```bash
nc -vz -G 5 SERVER_IP 1433
```

Thay địa chỉ và cổng như trên. Khi kiểm tra thành công, Terminal hiện thông báo có chữ `succeeded`.

Kết quả TCP thành công chỉ chứng minh kết nối mạng; vẫn phải đăng nhập SQL Server và chạy truy vấn kiểm tra.

### 19.4. Tạo kết nối từ VS Code

| Tham số | Giá trị |
| --- | --- |
| Server | `SERVER_IP,1433` (thay cả địa chỉ và cổng theo thông tin được cấp) |
| Authentication Type | SQL Login |
| User Name | Tài khoản được cấp |
| Password | Mật khẩu được cấp |
| Database | Tên database kiểm tra được cấp; không tự tạo EventPass |
| Encrypt | Mandatory / bật mã hóa |
| Trust Server Certificate | False theo mặc định |
| Profile Name | HQTCSDL-Remote |

Chọn Connect. Nếu có lỗi chứng chỉ, báo giảng viên để nhận cấu hình chứng chỉ đáng tin cậy hoặc ngoại lệ đã được phê duyệt cho lab. Không tự tắt mã hóa. Nếu chưa kết nối được, xem [xử lý lỗi](10-troubleshooting.md). Sau khi kết nối, chạy [truy vấn kiểm tra](09-environment-check.md).

[← Trang bắt đầu](../README.md)
