#———stage1 - jar builder ————-

#stage1 build the java app runtime
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY . .
 # create jar file
RUN mvn clean install -DskipTests=true

#stage 2 execute the jar file from the above stage

FROM eclipse-temurin:17-jre-alpine

WORKDIR /app

COPY --from=build /app/target/*.jar /app/expenseapp.jar


CMD ["java","-jar","expenseapp.jar"]
