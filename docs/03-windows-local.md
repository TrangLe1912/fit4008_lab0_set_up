[← Trang bắt đầu](../README.md)

# Phần III. Hướng dẫn cài đặt trên Windows

## 6. Kiểm tra thông tin máy tính

Bước 1. Nhấn Windows + I để mở Settings.

Bước 2. Chọn System → About.

Bước 3. Kiểm tra Processor, Installed RAM, System type và Windows specifications.

![Minh họa 3](../assets/images/fig-03.png)

*Hình 3. Kiểm tra cấu hình máy tính trên Windows 11. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Nếu máy dùng Intel hoặc AMD x64 và đủ tài nguyên, tiếp tục cài SQL Server 2022. Nếu đã có SQL Server, kiểm tra phiên bản và kết nối trước; không gỡ bản cũ tùy tiện. Nếu không phải phiên bản 2022, báo giảng viên để xác nhận.

## 7. Cài đặt SQL Server 2022 Developer Edition

### 7.1. Phân biệt các phiên bản SQL Server

| Phiên bản | Đặc điểm | Sử dụng |
| --- | --- | --- |
| Developer | Miễn phí cho phát triển và kiểm thử, đầy đủ tính năng Enterprise | Khuyến nghị |
| Express | Miễn phí, giới hạn tài nguyên và một số tính năng | Không ưu tiên |
| Evaluation | Đánh giá có giới hạn thời gian | Không ưu tiên |
| Standard | Thương mại | Không yêu cầu |
| Enterprise | Thương mại, dành cho hệ thống quy mô lớn | Không yêu cầu |

Developer phù hợp học tập, phát triển và kiểm thử; không được dùng như giấy phép cho môi trường sản xuất.

### 7.2. Tải bộ cài đặt

Dùng bộ cài chính thức do giảng viên cung cấp hoặc tải trực tiếp [SQL Server 2022 Developer cho Windows x64](https://download.microsoft.com/download/c/c/9/cc9c6797-383c-4b24-8920-dc057c1de9d3/SQL2022-SSEI-Dev.exe) từ Microsoft. Tên file tải về là `SQL2022-SSEI-Dev.exe`. Nếu đường dẫn lỗi hoặc trình cài chỉ hiện Evaluation, báo giảng viên để nhận đúng bộ cài cho học phần. [Nguồn tải trên Microsoft Q&A](https://learn.microsoft.com/en-us/answers/questions/5635763/i-am-taking-a-course-for-sql-through-coursera-and).

### 7.3. Khởi động trình cài đặt

![Minh họa 4](../assets/images/fig-04.png)

*Hình 4. Lựa chọn hình thức cài đặt. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Chọn Custom để quan sát và cấu hình các thành phần DBMS.

### 7.4. Cài đặt Database Engine

![Minh họa 5](../assets/images/fig-05.png)

*Hình 5. SQL Server Installation Center. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Bước 1. Chọn Installation.

Bước 2. Chọn New SQL Server stand-alone installation.

Bước 3. Tại trang Edition, chọn free edition Developer.

Bước 4. Tại trang License Terms, đồng ý điều khoản sử dụng.

Bước 5. Nếu có trang Azure Extension for SQL Server, bỏ chọn Azure Extension for SQL Server rồi chọn Next. Học phần không sử dụng Azure.

![Minh họa 6](../assets/images/fig-06.png)

*Hình 6. Bỏ chọn Azure Extension for SQL Server. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Bước 6. Tiếp tục đến Feature Selection.

### 7.5. Lựa chọn thành phần cài đặt

![Minh họa 7](../assets/images/fig-07.png)

*Hình 7. Lựa chọn Database Engine Services. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Chỉ chọn Database Engine Services. Không chọn các thành phần con nằm dưới Database Engine Services (SQL Server Replication, Machine Learning Services and Language Extensions, Full-Text and Semantic Extractions for Search, PolyBase Query Service for External Data), cũng không chọn Analysis Services hay các Shared Features như Integration Services. Cài thừa làm tăng dung lượng và tài nguyên sử dụng. Database Engine là thành phần cốt lõi xử lý truy vấn, lưu trữ, giao dịch và truy cập.

### 7.6. Cấu hình Instance

![Minh họa 8](../assets/images/fig-08.png)

*Hình 8. Cấu hình default instance MSSQLSERVER. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Chọn Default instance nếu máy chưa có default instance. Tên mặc định MSSQLSERVER; kết nối bằng localhost hoặc dấu chấm (.). Nếu máy đã có default instance, có thể chọn Named instance, ví dụ SQL2022:

```text
localhost\SQL2022
```

Instance là một triển khai dịch vụ SQL Server trên hệ thống. Một máy tính có thể chạy nhiều instance, mỗi instance có thể quản lý nhiều database.

### 7.7. Cấu hình dịch vụ

![Minh họa 9](../assets/images/fig-09.png)

*Hình 9. Cấu hình dịch vụ SQL Server. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Giữ Automatic nếu muốn dịch vụ tự khởi động cùng Windows. Máy ít tài nguyên có thể chọn Manual và khởi động khi thực hành.

### 7.8. Cấu hình phương thức xác thực

| Phương thức | Ý nghĩa |
| --- | --- |
| Windows Authentication Mode | Sử dụng tài khoản Windows |
| Mixed Mode | Windows Authentication và SQL Server Authentication |

![Minh họa 10](../assets/images/fig-10.png)

*Hình 10. Ví dụ cấu hình Mixed Mode (tùy chọn). Hình tái dựng, không phải ảnh chụp màn hình thật.*

Bước 1. Chọn Windows Authentication Mode cho thực hành local. Chỉ chọn Mixed Mode nếu cần SQL Login theo yêu cầu giảng viên.

Bước 2. Nếu chọn Mixed Mode, đặt mật khẩu mạnh cho tài khoản sa và xác nhận. Nếu chọn Windows Authentication, bỏ qua bước này.

Bước 3. Chọn Add Current User để bổ sung tài khoản Windows hiện tại vào danh sách quản trị viên.

Bước 4. Chọn Next.

Lưu ý. Không gửi mật khẩu vào nhóm lớp hay GitHub. Không dùng sa làm tài khoản kết nối thường xuyên. Có thể dùng Windows Authentication nếu chỉ thực hành local và không cần SQL Login. Tham khảo [2].

### 7.9. Hoàn thành cài đặt

![Minh họa 11](../assets/images/fig-11.png)

*Hình 11. Minh họa cài đặt thành công. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Chọn Install, đợi cài đặt hoàn tất và kiểm tra Database Engine Services có trạng thái Succeeded. Khởi động lại máy nếu trình cài đặt yêu cầu.

## 8. Kiểm tra dịch vụ SQL Server

Nhấn Windows + R, nhập services.msc. Tìm SQL Server (MSSQLSERVER). Nếu là named instance, tên trong ngoặc tương ứng tên instance.

![Minh họa 12](../assets/images/fig-12.png)

*Hình 12. Kiểm tra trạng thái dịch vụ. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Có thể kiểm tra bằng PowerShell:

```powershell
Get-Service -Name MSSQLSERVER
# Nếu dùng named instance SQL2022:
Get-Service -Name 'MSSQL$SQL2022'
```

Kết quả mong đợi (minh họa):

```text
Status   Name          DisplayName
------   ----          -----------
Running  MSSQLSERVER   SQL Server (MSSQLSERVER)
```

Nếu dịch vụ chưa chạy, chọn Start trong Services. Với named instance, kiểm tra dịch vụ tương ứng.

## 9. Cấu hình TCP/IP (tùy chọn cho local)

Bỏ qua mục này nếu đã kết nối local thành công và không cần TCP. Chỉ cấu hình instance riêng của mình, không chỉnh instance dùng cho công việc khác.

Bước 1. Nhấn Windows + R, nhập SQLServerManager16.msc.

Bước 2. Vào SQL Server Network Configuration → Protocols for MSSQLSERVER (default) hoặc Protocols for SQL2022 (named instance ví dụ).

Bước 3. Chọn TCP/IP → Enable.

![Minh họa 13](../assets/images/fig-13.png)

*Hình 13. Kích hoạt giao thức TCP/IP. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Bước 4. Mở Properties → Protocol. Nếu dùng Listen All = Yes, tại IP Addresses → IPAll, để TCP Dynamic Ports trống và đặt TCP Port = 1433 chỉ khi cổng chưa bị chiếm. Nếu đã có instance khác dùng 1433, giữ nguyên instance đó; chọn cổng khác với hướng dẫn giảng viên. Kiểm tra cổng trong PowerShell:

```powershell
Get-NetTCPConnection -LocalPort 1433 -State Listen -ErrorAction SilentlyContinue
```

![Minh họa 14](../assets/images/fig-14.png)

*Hình 14. Cấu hình cổng TCP SQL Server. (Hình minh họa tái dựng; không phải ảnh chụp màn hình thật.)*

Bước 5. Khởi động lại dịch vụ SQL Server.

Bước 6. Kiểm tra trong PowerShell (thay 1433 bằng cổng đã cấu hình):

```powershell
Test-NetConnection -ComputerName localhost -Port 1433
```

```text
TcpTestSucceeded : True
```

SQL Server cần kích hoạt giao thức phù hợp khi kết nối từ máy khác. Cổng TCP có thể khác theo instance. Không tắt Windows Firewall hoặc mở 1433 ra Internet chỉ để thực hành local. Nếu chỉ làm local, không bắt buộc bật TCP/IP; có thể kết nối bằng giao thức local khác.

[← Trang bắt đầu](../README.md)
