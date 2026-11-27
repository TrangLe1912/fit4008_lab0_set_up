[← Trang bắt đầu](../README.md)

# Phần VII. Kết nối SQL Server từ VS Code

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

Lưu ý. Nếu SQL Server cá nhân sử dụng chứng chỉ tự ký và VS Code báo lỗi chứng chỉ không được tin cậy, có thể bật Trust Server Certificate cho kết nối local thử nghiệm, giữ Encrypt = Mandatory. Thao tác này bỏ qua xác thực chứng chỉ máy chủ.

Khi kết nối thành công, Object Explorer hiển thị các đối tượng được phép xem.

![Minh họa 22](../assets/images/fig-22.png)

*Hình 22. Danh sách database minh họa. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Tiếp tục [kiểm tra môi trường](09-environment-check.md).

[← Trang bắt đầu](../README.md)
