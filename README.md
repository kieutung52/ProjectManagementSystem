# Project Management System

![Build Status](https://img.shields.io/badge/build-passing-brightgreen)
![License](https://img.shields.io/badge/license-MIT-blue)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.x-green?logo=spring)
![React](https://img.shields.io/badge/React-18.x-blue?logo=react)

Hệ thống quản lý dự án là một ứng dụng web full-stack giúp các đội nhóm tổ chức, theo dõi và cộng tác hiệu quả trong các dự án. Backend được xây dựng trên nền tảng **Spring Boot** mạnh mẽ và bảo mật, trong khi Frontend mang lại trải nghiệm người dùng hiện đại và linh hoạt với **React**.



## ✨ Tính năng nổi bật

* **Quản lý Dự án:** Tạo, cập nhật, lưu trữ và xem tất cả các dự án ở một nơi.
* **Quản lý Công việc:**
    * Tạo task và sub-task chi tiết.
    * Gán công việc cho thành viên (Assignee).
    * Đặt ngày bắt đầu, ngày kết thúc (due date).
    * Phân loại theo trạng thái (`Pending`, `In Progress`, `Done`) và độ ưu tiên (`Low`, `Medium`, `High`).
* **Cộng tác Nhóm:**
    * Mời thành viên vào dự án với các vai trò khác nhau (`Leader`, `Member`, `Supervisor`).
    * Tạo các kênh thảo luận (discussion threads) cho từng dự án hoặc công việc cụ thể.
    * Bình luận, đính kèm tệp tin để trao đổi thông tin.
* **Xác thực & Phân quyền:**
    * Hệ thống đăng ký, đăng nhập an toàn sử dụng **JWT (JSON Web Token)**.
    * Phân quyền chi tiết dựa trên vai trò của người dùng trong hệ thống và trong từng dự án.
* **Bảng điều khiển (Dashboard) cho Admin:** Giao diện quản lý người dùng và theo dõi hoạt động toàn hệ thống.

## 🛠️ Công nghệ sử dụng

| Lĩnh vực | Công nghệ |
| :--- | :--- |
| **Backend** | ☕ Java, 🌱 Spring Boot, 🛡️ Spring Security (JWT), 🗃️ Spring Data JPA, 🐘 PostgreSQL, 🔧 Maven |
| **Frontend** | ⚛️ React, 🎨 Tailwind CSS / Material-UI, 🔄 Axios,  স্টেট Redux / Context API |
| **DevOps** | 🐳 Docker, 🚀 GitHub Actions (CI/CD) |

## 🚀 Bắt đầu & Cài đặt

Để chạy dự án này trên máy local, hãy làm theo các bước dưới đây.

### **Yêu cầu hệ thống**

* Java JDK 21 hoặc mới hơn
* Node.js v18 hoặc mới hơn
* PostgreSQL Server hoặc PostgreSQL Cloud của Aiven.io
* Maven

### **1. Cài đặt Backend (Spring Boot)**

```bash
# 1. Clone repository
git clone [https://github.com/kieutung52/ProjectManagementSystem.git](https://github.com/kieutung52/ProjectManagementSystem.git)
cd your-repo-name/backend

# 2. Cấu hình CSDL
# Mở file `src/main/resources/application.properties`
# và cập nhật thông tin kết nối PostgreSQL của bạn
spring.datasource.url=jdbc:postgresql://localhost:5432/your_db_name
spring.datasource.username=your_username
spring.datasource.password=your_password

# Cấu hình JWT
jwt.secret=your-super-secret-key-for-jwt

# 3. Cài đặt dependencies và chạy
mvn clean install
mvn spring-boot:run
```
Backend server sẽ chạy tại `http://localhost:8080`.

### **2. Cài đặt Frontend (React)**

```bash
# 1. Di chuyển đến thư mục frontend
cd ../FrontEnd

# 2. Cài đặt dependencies
npm install
# hoặc
yarn install

# 3. Cấu hình biến môi trường
# Tạo file `.env` trong thư mục frontend và thêm vào dòng sau
REACT_APP_API_BASE_URL=http://localhost:8080

# 4. Chạy development server
npm start
# hoặc
yarn start
```
Frontend server sẽ chạy tại `http://localhost:3000`.

## 🗃️ Lược đồ Cơ sở dữ liệu

Lược đồ quan hệ thực thể (ERD) mô tả cấu trúc và mối quan hệ giữa các bảng trong cơ sở dữ liệu.



*Chi tiết về các bảng và trường dữ liệu có thể được tìm thấy trong file `DataBase/Schema.sql`.*

## 🤝 Đóng góp

Sự đóng góp của bạn làm cho cộng đồng mã nguồn mở trở thành một nơi tuyệt vời để học hỏi, truyền cảm hứng và sáng tạo. Mọi đóng góp của bạn đều được **đánh giá cao**.

Nếu bạn có một đề xuất để cải thiện dự án, vui lòng fork repo và tạo một pull request. Bạn cũng có thể mở một issue với tag "enhancement".

1.  **Fork** dự án.
2.  Tạo một branch mới (`git checkout -b feature/AmazingFeature`).
3.  **Commit** những thay đổi của bạn (`git commit -m 'Add some AmazingFeature'`).
4.  **Push** lên branch (`git push origin feature/AmazingFeature`).
5.  Mở một **Pull Request**.

## 📄 Giấy phép

Dự án này được cấp phép theo **MIT License**. Xem file `LICENSE` để biết thêm chi tiết.

## 📧 Liên hệ

kieutung.nos@gmail.com

Link dự án: [https://github.com/kieutung52/ProjectManagementSystem](https://github.com/kieutung52/ProjectManagementSystem)