# Use Java 17
FROM eclipse-temurin:17-jdk

# Set working directory
WORKDIR /app

# Copy all project files
COPY . .

# Build the project
RUN chmod +x mvnw
RUN ./mvnw clean package -DskipTests

# Expose Spring Boot port
EXPOSE 8080

# Start the application
CMD ["sh", "-c", "java -jar target/*.jar"]