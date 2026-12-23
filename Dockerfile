FROM python:3.12-slim
WORKDIR /app
COPY pyproject.toml .
COPY soundatlas ./soundatlas
RUN pip install --no-cache-dir .
USER 65534
CMD ["uvicorn","soundatlas.main:app","--host","0.0.0.0","--port","8000"]
