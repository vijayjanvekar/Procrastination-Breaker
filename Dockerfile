FROM node:22-alpine AS ui
WORKDIR /app/frontend
COPY frontend/package*.json ./
RUN npm install
COPY frontend/ ./
RUN npm run build
FROM python:3.12-slim
WORKDIR /app
COPY backend/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/ ./backend/
COPY --from=ui /app/frontend/dist ./frontend/dist
EXPOSE 8000
CMD ["sh","-c","uvicorn main:app --app-dir backend --host 0.0.0.0 --port ${PORT:-8000}"]
