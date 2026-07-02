FROM python:3.11-slim

WORKDIR /app

# 安装依赖
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 复制源码
COPY . .

# 确保数据目录存在
RUN mkdir -p /app/data
ENV TODO_DATABASE=/app/data/todo.db

EXPOSE 5000

# Railway 会注入 PORT 环境变量
CMD gunicorn --bind 0.0.0.0:${PORT:-5000} --workers 2 --timeout 60 app:app
