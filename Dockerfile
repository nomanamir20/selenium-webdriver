# Use official Python base image
FROM python:3.8-slim

# Set working directory
WORKDIR /app

# Install system dependencies and Chrome dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    unzip \
    ca-certificates \
    && wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    && apt-get install -y --no-install-recommends ./google-chrome-stable_current_amd64.deb \
    && wget -q https://storage.googleapis.com/chrome-for-testing-public/147.0.7727.137/linux64/chromedriver-linux64.zip \
    && unzip -q chromedriver-linux64.zip \
    && mv chromedriver-linux64/chromedriver /usr/bin/chromedriver \
    && rm -rf chromedriver-linux64 \
    && chown root:root /usr/bin/chromedriver \
    && chmod +x /usr/bin/chromedriver \
    && apt-get install -y --no-install-recommends python3-pip \
    && pip install --no-cache-dir selenium webdriver-manager \
    && rm -rf chromedriver-linux64.zip google-chrome-stable_current_amd64.deb /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Copy application code
COPY firsttest.py .

# Run the application
CMD ["python", "firsttest.py"]
