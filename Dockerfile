FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --default-timeout=300 --no-cache-dir -r requirements.txt

COPY app.py .

COPY static ./static

EXPOSE 8080

CMD ["python", "app.py"]