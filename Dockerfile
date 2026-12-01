FROM ghcr.io/astral-sh/uv:python3.12-trixie-slim

WORKDIR /app

# Instala las dependencias primero (así se aprovecha la caché)
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-install-project

# Copia el resto del código
COPY . .
RUN uv sync --frozen

EXPOSE 8501

CMD ["uv", "run", "streamlit", "run", "main.py"]
