FROM python:3.9-alpine
WORKDIR /app

# 1. Install system-level dependencies (required for building the driver)
RUN apk add --no-cache postgresql-dev gcc musl-dev

# 2. Install the Python PostgreSQL driver
RUN pip install psycopg2-binary

# 3. Copy your application files
COPY entrypoint.sh .
COPY app.py .

RUN chmod +x entrypoint.sh

ENTRYPOINT ["./entrypoint.sh"]
CMD ["python", "app.py"]
