[← Trang bắt đầu](../README.md)

# Phần VI. Cài đặt SSMS trên Windows (tùy chọn)

## 15. SQL Server Management Studio là gì?

SSMS là công cụ đồ họa của Microsoft hỗ trợ quản lý cơ sở dữ liệu, người dùng, phân quyền, sao lưu, phục hồi và theo dõi hoạt động SQL Server.

![Minh họa 19](../assets/images/fig-19.png)

*Hình 19. Giao diện SSMS. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

| Tiêu chí | VS Code + MSSQL | SSMS |
| --- | --- | --- |
| Windows | Có | Có |
| macOS | Có | Không hỗ trợ trực tiếp |
| Soạn thảo SQL | Có | Có |
| Thực thi truy vấn | Có | Có |
| Tích hợp Git | Thuận tiện | Không phải thế mạnh chính |
| Quản trị SQL Server | Có chức năng hỗ trợ | Chuyên sâu |
| Vai trò | Công cụ chính | Công cụ bổ sung |

## 16. Cài đặt SSMS

Truy cập https://learn.microsoft.com/en-us/ssms/install/install. Tải và cài SSMS theo hướng dẫn [5]. Khi mở SSMS, kết nối SQL Server cá nhân bằng localhost hoặc localhost\SQL2022 (named instance ví dụ), Windows Authentication, Encryption = Mandatory. Giữ Trust server certificate = False nếu chứng chỉ hợp lệ; chỉ bật trên SQL Server cá nhân có chứng chỉ tự ký/chưa được tin cậy khi cần. Tùy chọn này bỏ qua xác thực chứng chỉ máy chủ; không tự áp dụng cho máy chủ dùng chung.

Lưu ý. SSMS không phải Database Engine. Cài SSMS không đồng nghĩa đã cài SQL Server.

[← Trang bắt đầu](../README.md)
