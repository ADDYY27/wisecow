
FROM ubuntu:24.04

# Install application dependencies
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy application script
COPY wisecow.sh .

# Convert Windows line endings to Linux line endings
RUN sed -i 's/\r$//' wisecow.sh && \
    chmod +x wisecow.sh

# Add fortune and cowsay to PATH
ENV PATH="/usr/games:${PATH}"

# Application port
EXPOSE 4499

# Start application
CMD ["./wisecow.sh"]
