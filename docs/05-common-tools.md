[← Trang bắt đầu](../README.md)

# Phần V. Cài đặt công cụ chung cho Windows và macOS

## 12. Cài đặt Visual Studio Code

### 12.1. Tải phần mềm

Truy cập https://code.visualstudio.com/download. Xem thêm [6].

![Minh họa 17](../assets/images/fig-17.png)

*Hình 17. Trang tải Visual Studio Code. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

### 12.2. Cài đặt trên Windows

Mở file .exe, đồng ý điều khoản và làm theo trình cài đặt. Tại Select Additional Tasks, khuyến nghị chọn Add to PATH, Register Code as an editor for supported file types, Add Open with Code action to Windows Explorer. Sau đó mở VS Code.

### 12.3. Cài đặt trên macOS

Bước 1. Giải nén file nếu cần.

Bước 2. Di chuyển Visual Studio Code vào Applications.

Bước 3. Mở Visual Studio Code từ Applications.

VS Code có bản native cho Apple Silicon, không cần Rosetta khi dùng đúng phiên bản.

## 13. Cài đặt MSSQL Extension

SQL Server (mssql) – Microsoft. Extension ID: ms-mssql.mssql. Đây là công cụ kết nối, truy vấn và làm việc với SQL Server trong VS Code. Link: https://marketplace.visualstudio.com/items?itemName=ms-mssql.mssql

### 13.1. Mở Extensions

| Hệ điều hành | Phím tắt |
| --- | --- |
| Windows | Ctrl + Shift + X |
| macOS | Cmd + Shift + X |

### 13.2. Tìm và cài đặt Extension

![Minh họa 18](../assets/images/fig-18.png)

*Hình 18. Cài đặt MSSQL Extension. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Chọn Install và đợi extension tải thành phần phụ thuộc. Biểu tượng SQL Server xuất hiện trên Activity Bar (thanh biểu tượng dọc bên trái cửa sổ VS Code).

### 13.3. Kiểm tra cài đặt

Mở Command Palette bằng Ctrl + Shift + P (Windows) hoặc Cmd + Shift + P (macOS). Nhập:

```text
MS SQL: Connect
```

Nếu lệnh xuất hiện, extension đã được nhận diện. MSSQL hỗ trợ quản lý kết nối, thực thi T-SQL, khám phá đối tượng và xem kế hoạch thực thi truy vấn. Xem [3], [4].

## 14. Cài đặt Git

Git phục vụ các bài thực hành và quản lý mã nguồn SQL trong học phần. Lab00 chỉ kiểm tra Git đã hoạt động; không cần nhận assignment GitHub Classroom.

### 14.1. Trên Windows

Truy cập https://git-scm.com/downloads/win, tải đúng kiến trúc, dùng lựa chọn mặc định khi cài. Xem [7]. Mở PowerShell:

```bash
git --version
```

### 14.2. Trên macOS

Mở Terminal và kiểm tra. Nếu chưa có Git, cài Xcode Command Line Tools, không cần toàn bộ Xcode:

```bash
git --version
xcode-select --install
```

Đợi hộp thoại cài đặt hoàn tất, mở lại Terminal và chạy `git --version`.

### 14.3. Cấu hình thông tin người dùng cho các lab sau (tùy chọn trong Lab00)

```bash
git config --global user.name "Ho va ten sinh vien"
git config --global user.email "email@example.com"
git config --global --list
```

Thay họ tên và email sử dụng học tập; dùng đúng tài khoản GitHub đăng ký với lớp.

[← Trang bắt đầu](../README.md)
