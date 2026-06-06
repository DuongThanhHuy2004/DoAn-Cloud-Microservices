# Dùng bản Java 17 trên nền Alpine Linux siêu nhẹ để tối ưu dung lượng image
FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app

# Copy file jar từ thư mục target vào trong container
COPY target/*.jar app.jar

# Khai báo port dịch vụ sẽ chạy
EXPOSE 8080

# Lệnh khởi động ứng dụng
ENTRYPOINT ["java", "-jar", "app.jar"]