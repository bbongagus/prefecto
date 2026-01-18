FROM python:3.10-slim

# Установка зависимостей
RUN pip install prefect -U

# Открываем порт для UI
EXPOSE 4200

# Запускаем сервер, привязывая его к 0.0.0.0
CMD ["prefect", "server", "start", "--host", "0.0.0.0"]
