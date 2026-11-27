[← Trang bắt đầu](../README.md)

# Phần I. Giới thiệu chung

## 1. Mục tiêu

- Cài đặt các công cụ cần thiết cho học phần.

- Kết nối SQL Server trên máy cá nhân hoặc máy chủ từ xa.

- Chạy thành công truy vấn kiểm tra để xác nhận môi trường hoạt động.

## 2. Mô hình môi trường thực hành của học phần

Sinh viên có thể cài SQL Server 2022 trên máy cá nhân hoặc dùng SQL Server trên máy chủ độc lập. Các sơ đồ dưới đây chỉ giúp chọn cách kết nối; lý thuyết chuyên sâu sẽ học trên lớp.

![Minh họa 1](../assets/images/fig-01.png)

*Hình 1. Mô hình Client–Server với nhiều máy khách kết nối SQL Server trên Ubuntu.*

| Thành phần | Vai trò |
| --- | --- |
| Client | Máy tính sinh viên |
| SQL Client | Gửi câu lệnh SQL và nhận kết quả |
| Network | Truyền yêu cầu và kết quả |
| Server | Máy cung cấp dịch vụ cơ sở dữ liệu |
| DBMS | Phần mềm quản lý và xử lý dữ liệu |
| Database | Tập hợp dữ liệu được DBMS quản lý |

Khi sinh viên thực hiện câu lệnh SQL trên VS Code, yêu cầu được gửi đến SQL Server. DBMS xử lý yêu cầu, truy xuất dữ liệu và trả kết quả về máy tính sinh viên.

## 3. Lựa chọn phương án cài đặt

![Minh họa 2](../assets/images/fig-02.png)

*Hình 2. Lựa chọn phương án cài đặt. Windows cấu hình thấp cũng có thể kết nối từ xa khi được cấp quyền.*

[← Trang bắt đầu](../README.md)
