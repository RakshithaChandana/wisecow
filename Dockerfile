FROM debian:bookworm-slim
LABEL org.opencontainers.image.source="https://github.com/RakshithaChandana/wisecow"
RUN apt-get update -y && apt-get install fortune-mod cowsay netcat-openbsd -y
ENV PATH="/usr/games:${PATH}"
WORKDIR /app
COPY wisecow.sh .
EXPOSE 4499
RUN chmod +x wisecow.sh
CMD ["./wisecow.sh"]
