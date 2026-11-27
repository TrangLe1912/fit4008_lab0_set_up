[← Trang bắt đầu](../README.md)

# Phần VIII. Kết nối máy chủ thông qua Tailscale

## 20. Tailscale là gì?

Tailscale hỗ trợ kết nối các thiết bị qua mạng riêng ảo để truy cập SQL Server mà không cần công khai cổng dịch vụ ra Internet. Không phải DBMS hay SQL Client. Chỉ bắt buộc khi giảng viên thông báo triển khai.

![Minh họa 23](../assets/images/fig-23.png)

*Hình 23. Kết nối máy chủ SQL Server qua mạng riêng.*

## 21. Cài đặt Tailscale trên Windows

Truy cập https://tailscale.com/download/windows. Tải bộ cài, cài đặt và mở Tailscale. Đăng nhập bằng tài khoản được hướng dẫn, chấp nhận lời mời truy cập máy chủ hoặc mạng thực hành. Kiểm tra Connected trước khi kết nối SQL Server.

![Minh họa 24](../assets/images/fig-24.png)

*Hình 24. Kết nối Tailscale trên Windows. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

## 22. Cài đặt Tailscale trên macOS

Truy cập https://tailscale.com/download, chọn macOS. Cài ứng dụng, cấp quyền cấu hình VPN khi được yêu cầu, đăng nhập. Sau khi được cấp quyền, kiểm tra kết nối mạng và kết nối SQL như Phần VII.

![Minh họa 25](../assets/images/fig-25.png)

*Hình 25. Kết nối Tailscale trên macOS. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Lưu ý. Chỉ cài Tailscale và đăng nhập chưa đủ; cần quyền truy cập phù hợp. Xem [8].

[← Trang bắt đầu](../README.md)
