FROM n8nio/n8n:latest

# Switch to root to install packages
USER root

# Install system dependencies for Playwright/Chromium
RUN apk add --no-cache \
    chromium \
    nss \
    freetype \
    harfbuzz \
    ca-certificates \
    udev \
    gcompat

# Switch back to node user
USER node

# Install Playwright in custom folder
RUN mkdir -p /home/node/.n8n/custom && \
    cd /home/node/.n8n/custom && \
    npm init -y && \
    npm install playwright

# Install Chromium for Playwright
RUN cd /home/node/.n8n/custom && npx playwright install chromium

# Configure environment variables for Chromium
ENV PLAYWRIGHT_CHROMIUM_EXECUTABLE_PATH=/usr/bin/chromium-browser
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium-browser
ENV CHROME_BIN=/usr/bin/chromium-browser
ENV CHROMIUM_FLAGS=--no-sandbox--disable-dev-shm-usage--disable-gpu
ENV PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=0
