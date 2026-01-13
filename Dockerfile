FROM maven:3-jdk-17-alpine as builder

WORKDIR /usr/src/app

COPY . /usr/src/app
# 无需额外安装maven，直接打包（如需跳过测试添加 -DskipTests）
RUN mvn package

FROM openjdk:17-jre-alpine

COPY --from=builder /usr/src/app/target/*.jar /app.jar

EXPOSE 8080

ENTRYPOINT ["java"]
CMD ["-jar", "/app.jar"]
