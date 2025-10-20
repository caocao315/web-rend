FROM alpine:3.19
RUN apk add --no-cache socat
WORKDIR /app
COPY app start.sh app.json ./
RUN chmod +x app start.sh
EXPOSE 8080
CMD ["./start.sh"]