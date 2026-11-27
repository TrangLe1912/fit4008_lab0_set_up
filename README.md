# Lab00 – Cài đặt và kết nối SQL Server 2022

Học phần **FIT4008 – Hệ quản trị cơ sở dữ liệu** · Lab chuẩn bị trước Buổi 1 · v1.3

Dành cho lớp **CNTT 19-03** và **KHMT-HTTT 19-01**. Dự kiến 30–90 phút, tùy máy và đường truyền.

Lab00 hoàn thành khi Git hoạt động và bạn kết nối được SQL Server 2022 từ VS Code để chạy ba truy vấn chỉ đọc. Dữ liệu EventPass sẽ dùng từ Lab01. Lab00 không tính điểm.

## Bắt đầu từ đây

Lab00 thực hiện trên **một máy Windows x64 (Intel hoặc AMD)**. Cài SQL Server 2022 Developer và chạy VS Code trên cùng máy, rồi kết nối qua `localhost`. Học phần không cung cấp máy chủ SQL Server từ xa.

1. [Kiểm tra cấu hình máy](docs/02-requirements.md).
2. [Cài SQL Server 2022 Developer](docs/03-windows-local.md).
3. [Cài VS Code, MSSQL Extension và Git](docs/05-common-tools.md).
4. [Kết nối SQL Server từ VS Code](docs/07-connection.md).

Nếu bạn dùng **macOS, Windows ARM**, hoặc máy thiếu tài nguyên hay quyền cài đặt, hãy dùng một máy Windows x64 tương thích mà bạn được phép sử dụng và cài phần mềm. Thực hiện toàn bộ Lab00 trên máy đó. Nếu chưa thu xếp được máy, báo giảng viên trạng thái **CẦN HỖ TRỢ**.

[SSMS](docs/06-ssms-optional.md) là công cụ tùy chọn. Chỉ cấu hình TCP/IP nếu cần để kết nối trên chính máy thực hành.

## Kiểm tra hoàn thành

1. Tải repo bằng **Code → Download ZIP**, giải nén, rồi mở [scripts/environment_check.sql](scripts/environment_check.sql) trong VS Code. Chọn kết nối đã tạo và chạy cả file.
2. Xác nhận `ConnectionTest = 1`, các truy vấn còn lại chạy không lỗi và phiên bản 16.x (SQL Server 2022).
3. Chạy `git --version`.
4. Tự kiểm tra [checklist](templates/student_checklist.md). Nếu gặp lỗi, xem [xử lý lỗi](docs/10-troubleshooting.md) và báo CẦN HỖ TRỢ.

[Script PowerShell](scripts/check_windows.ps1) hỗ trợ kiểm tra Git và dịch vụ SQL Server trên máy thực hành.

[Minh chứng khi được yêu cầu](docs/11-checklist.md) · [Tài liệu tham khảo](docs/12-references.md) · [Lịch sử thay đổi](CHANGELOG.md)

Hình giao diện được tái dựng để minh họa thao tác. Khi gửi ảnh hoặc log để được hỗ trợ, hãy che thông tin cá nhân, tên tài khoản và tên máy.
