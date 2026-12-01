FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/* && useradd --uid 10001 --create-home folya && mkdir -p /data && chown folya:folya /data
WORKDIR /app
COPY folya-server /app/folya-server
COPY web/dist /app/web/dist
USER folya
ENV FOLYA_HOST=0.0.0.0 PORT=8787 FOLYA_DATA_DIR=/data FOLYA_WEB_DIR=/app/web/dist
EXPOSE 8787
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s CMD curl --fail --silent http://127.0.0.1:${PORT}/api/health || exit 1
ENTRYPOINT ["/app/folya-server"]
