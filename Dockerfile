ARG JAVA_MAJOR=21

FROM alpine
ARG JAVA_MAJOR
RUN apk add --no-cache bash git "openjdk${JAVA_MAJOR}" \
    && mkdir -p /opt/spigot-builder /build \
    && wget -O /opt/spigot-builder/BuildTools.jar https://hub.spigotmc.org/jenkins/job/BuildTools/lastSuccessfulBuild/artifact/target/BuildTools.jar
WORKDIR /build
ENTRYPOINT ["java", "-jar", "/opt/spigot-builder/BuildTools.jar"]
