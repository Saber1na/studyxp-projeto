# --- Estágio 1: BUILD (Compilação) ---
# Usamos uma imagem com Maven e Java 21 para compilar o projeto
FROM maven:3.9.6-eclipse-temurin-21 AS builder

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Copia o pom.xml para baixar as dependências e aproveitar o cache do Docker
COPY pom.xml .
RUN mvn dependency:go-offline

# Copia o resto do código-fonte
COPY src ./src

# Compila e empacota o projeto em um arquivo .jar, pulando os testes
RUN mvn package -DskipTests


# --- Estágio 2: RUN (Execução) ---
# Usamos uma imagem leve, apenas com Java 21, para rodar a aplicação
FROM openjdk:21-jdk-slim

# Define o diretório de trabalho na imagem final
WORKDIR /app

# Copia o arquivo .jar que foi gerado no Estágio 1 para a imagem final
COPY --from=builder /app/target/*.jar app.jar

# Expõe a porta que a aplicação Spring Boot usa
EXPOSE 8080

# Comando para iniciar a aplicação quando o container rodar
ENTRYPOINT ["java", "-jar", "app.jar"]