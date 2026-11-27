[← Trang bắt đầu](../README.md)

# Phần IX. Kiểm tra môi trường thực hành

## 23. Tạo file kiểm tra

1. Mở [`scripts/environment_check.sql`](../scripts/environment_check.sql) trên GitHub và chọn **Download raw file**, hoặc lấy file từ bản ZIP của repo. Bạn cũng có thể lưu khối mã bên dưới thành `environment_check.sql`.
2. Mở file trong VS Code. Chọn kết nối **HQTCSDL-Local** hoặc **HQTCSDL-Remote** đã tạo và kiểm tra database đang dùng.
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

Đạt khi cả ba truy vấn chạy không lỗi, ConnectionTest = 1 và kết quả phiên bản, máy chủ, database được hiển thị. Nếu phiên bản khác SQL Server 2022 hoặc kết nối chưa thành công, ghi trạng thái CẦN HỖ TRỢ. Nếu chưa được cấp quyền máy chủ, ghi CHỜ CẤP QUYỀN.

[← Trang bắt đầu](../README.md)
