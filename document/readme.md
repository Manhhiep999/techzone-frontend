# Tài liệu Dự Án (TechZone - Web Bán Đồ Điện Tử)

Đây là thư mục chứa các tài liệu liên quan đến dự án TechZone.

## Thông tin dự án

Dự án TechZone là một ứng dụng web thương mại điện tử chuyên cung cấp các sản phẩm đồ điện tử, được xây dựng bằng framework **Spring Boot**.

- **Backend:** Java 11, Spring Boot (Web MVC, JDBC)
- **Frontend:** JSP, JSTL, HTML, CSS, JavaScript
- **Database:** MySQL
- **Web Server:** Tomcat (Embedded)
- **Build Tool:** Maven

## Hướng Dẫn Cài Đặt và Chạy Dự Án

### 1. Cài đặt và Cấu hình Cơ Sở Dữ Liệu (MySQL Độc Lập)
1. Cài đặt **MySQL Community Server** (không sử dụng XAMPP).
2. Mở phần mềm quản lý (MySQL Workbench, DBeaver, v.v.).
3. Tạo một cơ sở dữ liệu mới (ví dụ: `techzone`).
4. Import file `database.sql` (ở thư mục gốc của dự án) vào cơ sở dữ liệu vừa tạo.
*(Lưu ý: MySQL cài đặt độc lập thường sử dụng cổng mặc định là `3306`).*

### 2. Cập nhật cấu hình ứng dụng
Mở file `src/main/resources/application.properties` ở thư mục gốc và kiểm tra cấu hình kết nối database:
```properties
# Cấu hình database kết nối với MySQL độc lập (port 3306)
spring.datasource.url=jdbc:mysql://localhost:3306/techzone?useUnicode=true&characterEncoding=UTF-8
spring.datasource.username=root
spring.datasource.password=
```
*(Hãy thay đổi URL, port, username, và password cho phù hợp với môi trường MySQL trên máy bạn).*

### 3. Khởi Chạy Dự Án (Trực tiếp trên localhost:8080)
Dự án sử dụng Spring Boot đã tích hợp sẵn web server (Tomcat), do đó bạn không cần cài thêm phần mềm web server nào khác.
- Mở thư mục dự án bằng IDE của bạn (IntelliJ IDEA, Eclipse, VS Code...).
- Cập nhật các thư viện qua Maven (Reload/Update Maven project).
- Chạy class chính `TechZoneApplication.java` nằm trong `src/main/java/com/techzone/`.
- Mở trình duyệt và truy cập ứng dụng trực tiếp tại địa chỉ: `http://localhost:8088`.
