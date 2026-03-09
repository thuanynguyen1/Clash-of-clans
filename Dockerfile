# Clash of Clans Private Server - Docker Image
# Based on 25Clash (https://github.com/Greedycell/25Clash)
# Node.js 20 LTS on Alpine for a minimal image footprint

FROM node:20-alpine

# Install git to clone the emulator source
RUN apk add --no-cache git

WORKDIR /app

# Clone the 25Clash emulator (CoC 18.0.5 private server)
RUN git clone https://github.com/Greedycell/25Clash.git .

# Install production dependencies only
RUN npm install --omit=dev

# Remove git (no longer needed at runtime)
RUN apk del git

# Copy our custom server configuration (overrides the default config.json)
COPY config.json ./config.json

# CoC default TCP port
EXPOSE 9339

# Start the server
CMD ["node", "."]
