FROM eclipse-temurin:17-jre
WORKDIR /app
COPY . .
RUN mkdir -p plugins && mv EaglerXServer*.jar plugins/
RUN URL=$(printf "https://ci.%s/job/BungeeCord/lastSuccessfulBuild/artifact/bootstrap/target/BungeeCord.jar" "md-5.net") && curl -L -o BungeeCord.jar "$URL"
RUN timeout 15 java -Xmx256M -jar BungeeCord.jar || true
RUN sed -i 's/25577/8080/g' plugins/EaglercraftXServer/listeners.cfg
EXPOSE 8080
CMD ["java", "-Xmx512M", "-jar", "BungeeCord.jar"]
