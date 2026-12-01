# Changelog

## Cập nhật 01/12/2026 – Kiểm tra môi trường Windows

- Thêm cách chạy script PowerShell cho một lần kiểm tra khi bị ExecutionPolicy chặn, cùng phương án chạy trực tiếp các lệnh kiểm tra.
- Script thông báo khi bỏ qua kiểm tra TCP; làm rõ chỉ kiểm tra cổng khi truyền `-Port` và không dùng cổng 1433 làm tiêu chí hoàn thành Lab00.
- Bổ sung xử lý lỗi ExecutionPolicy và kiểm tra cổng của named instance.

## 1.3 – Thực hành trên Windows x64

- Hướng dẫn cài đặt và kiểm tra trên cùng một máy Windows x64, kết nối qua localhost.
- Cập nhật yêu cầu thiết bị, xử lý lỗi và checklist theo lộ trình này.

## 1.2 – Lab00 trên GitHub

- Thêm đường dẫn bộ cài Developer 2022 do Microsoft lưu trữ và hướng dẫn tải file SQL từ repo.
- Thêm liên kết thẳng đến từng bước kết nối, làm rõ cách thay địa chỉ và cổng trong các lệnh mẫu.

- Thu hẹp Lab00 thành cài đặt, kết nối và kiểm tra đọc.
- Đưa SSMS và cấu hình TCP/IP vào phần tùy chọn.
- Giữ hình minh họa liên quan; làm rõ named instance, chứng chỉ, chẩn đoán lỗi sector.
- Chuẩn hóa script kiểm tra; bỏ thực nghiệm ghi dữ liệu, câu hỏi lý thuyết và yêu cầu EventPass.
- Giảm checklist còn 6 mục, minh chứng tùy yêu cầu.
- Ghi nhận các bước cài đặt và chạy script cần kiểm thử trên máy thực hành.
