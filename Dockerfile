FROM eclipse-temurin:17-jre
WORKDIR /app
COPY . .
RUN mkdir -p plugins && mv EaglerXServer*.jar plugins/
RUN curl -L -o BungeeCord.jar https://md-5.net
EXPOSE 8080
CMD ["java", "-Xmx512M", "-jar", "BungeeCord.jar"]
