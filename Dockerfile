# 1 Base Image (OS)
FROM python:3.10.20-slim-bookworm

# 2 Working-Directory
WORKDIR /app

# 3 Copy te code from src to container
COPY . .

# 4 Run teh commands to install libs
RUN pip install -r requirements.txt

# 5 Expose 80
EXPOSE 80

# 6 Serve the app / Run the application
CMD ["python","run.py"]
