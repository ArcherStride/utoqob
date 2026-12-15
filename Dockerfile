# free signals: https://194-242-56-10.sslip.io/m/gh
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8810

CMD ["python", "-m", "web.app"]
