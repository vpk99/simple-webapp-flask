FROM python:3.12-slim

# Setting the working directory inside the container
WORKDIR /app

# Installing Flask without caching to reduce image size
RUN pip install --no-cache-dir Flask

# Copying the application code into the container
COPY app.py .

# Creating a non-root user for security purposes
RUN useradd --create-home --shell /usr/sbin/nologin appuser

# Switching to the non-root user
USER appuser 

# Exposing the port that the Flask app will run on
EXPOSE 5000

# Running the Flask application
CMD [ "python", "app.py" ]