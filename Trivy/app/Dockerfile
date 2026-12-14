FROM python:3.9-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# Nota: falta USER no-root (Trivy config lo detectará como misconfiguration)
EXPOSE 8080
CMD ["python", "app.py"]
