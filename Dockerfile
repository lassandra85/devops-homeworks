# Беремо офіційний легкий образ Python 3.11 (підходить під вимогу 3.9+)
FROM python:3.11-slim

# Забороняємо Python створювати зайві .pyc файли та вмикаємо миттєвий вивід логів у термінал
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Створюємо та обираємо робочу папку всередині контейнера
WORKDIR /app

# Копіюємо список залежностей і встановлюємо їх
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копіюємо весь наш майбутній код проєкту в контейнер
COPY . .

# Запускаємо вбудований сервер Django на всіх мережевих інтерфейсах (0.0.0.0) та порту 8000
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
