# 构建阶段：使用Maven 3搭配JDK 17的Alpine轻量镜像
FROM maven:3-jdk-17-alpine as builder

WORKDIR /usr/src/app

COPY . /usr/src/app
# 保持原有的Maven打包命令（如需跳过测试可添加 -DskipTests）
RUN mvn package

# 运行阶段：使用OpenJDK 17的JRE轻量镜像（仅运行时，减小最终镜像体积）
FROM openjdk:17-jre-alpine

# 从构建阶段复制打包好的jar包到运行镜像中
COPY --from=builder /usr/src/app/target/*.jar /app.jar

# 暴露应用端口（保持8080不变，若你的应用端口修改需同步调整）
EXPOSE 8080

# 启动命令（保持原有格式不变，适配JDK 17运行jar包）
ENTRYPOINT ["java"]
CMD ["-jar", "/app.jar"]
