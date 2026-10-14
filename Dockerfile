FROM python:3.12-alpine

WORKDIR /app

COPY requirements.txt .
#install dependencies
RUN pip install --no-cache-dir -r requirements.txt 

COPY app.py .

#port
EXPOSE 8080

#user
RUN adduser -D -u 10001 appuser
USER appuser

#run
CMD ["python", "app.py"]