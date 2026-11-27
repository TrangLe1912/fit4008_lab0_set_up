# Lab00 – Cài đặt và kết nối SQL Server 2022

Học phần **FIT4008 – Hệ quản trị cơ sở dữ liệu** · Lab chuẩn bị trước Buổi 1 · v1.2

Dành cho lớp **CNTT 19-03** và **KHMT-HTTT 19-01**. Dự kiến 30–90 phút, tùy máy và đường truyền.

Lab00 hoàn thành khi Git hoạt động và bạn kết nối được SQL Server 2022 từ VS Code để chạy ba truy vấn chỉ đọc. Dữ liệu EventPass sẽ dùng từ Lab01. Lab00 không tính điểm.

## Bắt đầu từ đây

| Máy của bạn | Lộ trình |
| --- | --- |
| Windows x64 đủ cấu hình | [Yêu cầu](docs/02-requirements.md) → [Cài SQL Server](docs/03-windows-local.md) → [Công cụ chung](docs/05-common-tools.md) → [Kết nối local, mục 18](docs/07-connection.md#18-kết-nối-sql-server-trên-máy-cá-nhân) → [Kiểm tra](docs/09-environment-check.md) |
| Windows ARM/máy yếu | [Windows remote](docs/02b-windows-remote.md) → [Công cụ chung](docs/05-common-tools.md) → [Tailscale nếu yêu cầu](docs/08-tailscale.md) → [Kết nối remote, mục 19](docs/07-connection.md#19-kết-nối-sql-server-trên-máy-chủ-từ-xa) → [Kiểm tra](docs/09-environment-check.md) |
| macOS Intel/Apple Silicon | [macOS remote](docs/04-macos-remote.md) → [Công cụ chung](docs/05-common-tools.md) → [Tailscale nếu yêu cầu](docs/08-tailscale.md) → [Kết nối remote, mục 19](docs/07-connection.md#19-kết-nối-sql-server-trên-máy-chủ-từ-xa) → [Kiểm tra](docs/09-environment-check.md) |

Không cần đọc toàn bộ repository. [Tổng quan](docs/01-overview.md) giải thích ngắn các mô hình. [SSMS](docs/06-ssms-optional.md) và TCP/IP local là tùy chọn. Không cần cài Ubuntu hoặc Docker.

## Kiểm tra hoàn thành

1. Tải repo bằng **Code → Download ZIP**, giải nén, rồi mở [scripts/environment_check.sql](scripts/environment_check.sql) trong VS Code. Chọn kết nối đã tạo và chạy cả file.
2. Xác nhận `ConnectionTest = 1`, các truy vấn còn lại chạy không lỗi và phiên bản 16.x (SQL Server 2022).
3. Chạy `git --version`.
4. Tự kiểm tra [checklist](templates/student_checklist.md). Nếu chưa được cấp quyền remote, báo CHỜ CẤP QUYỀN. Nếu gặp lỗi, xem [xử lý lỗi](docs/10-troubleshooting.md) và báo CẦN HỖ TRỢ.

Script PowerShell và shell trong `scripts/` là công cụ chẩn đoán tùy chọn; không cần chạy để hoàn thành Lab00.

[Minh chứng khi được yêu cầu](docs/11-checklist.md) · [Tài liệu tham khảo](docs/12-references.md) · [Lịch sử thay đổi](CHANGELOG.md)

Hình giao diện được tái dựng để minh họa thao tác. Giảng viên cấp thông tin kết nối qua kênh riêng. Khi gửi ảnh hoặc log để được hỗ trợ, hãy che mật khẩu, token, tên tài khoản, IP và hostname.
