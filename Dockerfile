# 1. Base image
FROM python:3.11-slim

# 2. Working directory inside the container
WORKDIR /app

# 3. Install dependencies first (cached unless requirements change)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copy source code
COPY train_model.py app.py ./

# 5. Train the model while building the image (reproducible model file)
RUN python train_model.py

# 6. Document the port and add a health check
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8000/health')" || exit 1

# 7. Start the API (0.0.0.0 makes it reachable from outside the container)
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
