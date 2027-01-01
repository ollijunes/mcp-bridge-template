FROM python:3.15-slim@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
RUN mkdir /data && chown 10001:10001 /data
COPY collect /app/collect
USER 10001:10001
EXPOSE 8080
CMD ["python", "-m", "collect.collect_service"]
