FROM eclipse-temurin:21-jre

RUN apt-get update \
  && apt-get install -y --no-install-recommends curl ca-certificates jq \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . .

RUN useradd -m -u 1000 minecraft \
  && chown -R minecraft:minecraft /app \
  && chmod +x /app/start.sh

USER minecraft

ENV EULA=TRUE
ENV PAPER_VERSION=1.21.1
ENV PAPER_BUILD=latest

EXPOSE 25565
EXPOSE 19132/udp

CMD ["bash", "start.sh"]
