FROM python:3.12-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1

COPY app.py .

USER 10001:10001

EXPOSE 8080

CMD ["python", "app.py"]