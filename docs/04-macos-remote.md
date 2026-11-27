[← Trang bắt đầu](../README.md)

# Phần IV. Hướng dẫn cài đặt trên macOS

## 10. Kiểm tra kiến trúc máy Mac

Chọn Apple Menu → About This Mac. Hoặc mở Terminal:

```bash
uname -m
```

| Kết quả | Kiến trúc |
| --- | --- |
| arm64 | Apple Silicon (native ARM64) |
| x86_64 | Intel hoặc môi trường Rosetta |

![Minh họa 15](../assets/images/fig-15.png)

*Hình 15. Minh họa hai loại kiến trúc máy Mac (tái dựng).*

## 11. Phương án thực hành trên macOS

SQL Server 2022 không có bộ cài Database Engine chạy trực tiếp trên macOS. Cài SQL Client và kết nối máy chủ được cấp quyền.

![Minh họa 16](../assets/images/fig-16.png)

*Hình 16. Sinh viên macOS thực hành qua mô hình Client–Server.*

Không bắt buộc cài Ubuntu, Docker, máy ảo Windows hoặc phần mềm ảo hóa. Cài [VS Code, MSSQL và Git](05-common-tools.md), rồi làm theo [hướng dẫn kết nối từ xa](07-connection.md#19-kết-nối-sql-server-trên-máy-chủ-từ-xa). Nếu chưa nhận thông tin hoặc quyền truy cập, báo giảng viên trạng thái **CHỜ CẤP QUYỀN**.

[← Trang bắt đầu](../README.md)
