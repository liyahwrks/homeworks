# Как запускать этот контейнер:
# 1. Собрать образ: docker build -t myapp . 
# 2. Запустить контейнер: docker run -d -p 8000:8000 --name myapp-container myapp
# 3. Проверить: curl http://localhost:8000/ping/  

FROM python:3.13.5-slim

WORKDIR /app

COPY pyproject.toml poetry.lock ./

RUN pip install --no-cache-dir poetry==2.1.3

RUN poetry config virtualenvs.create false && \
    poetry install --no-root --no-interaction

COPY ./hw_app ./app

EXPOSE 8000

CMD ["uvicorn", "app.app:app", "--host", "0.0.0.0", "--port", "8000"]