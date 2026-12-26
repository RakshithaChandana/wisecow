FROM debian:bookworm-slim
RUN apt-get update -y && apt-get install fortune-mod cowsay netcat-openbsd -y
ENV PATH="/usr/games:${PATH}"
WORKDIR /app
COPY wisecow.sh .
EXPOSE 4499
RUN chmod +x wisecow.sh
CMD ["./wisecow.sh"]
