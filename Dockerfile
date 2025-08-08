# Use official Node.js image with latest LTS version (includes npm)
ARG IMAGE=node:22.16.0-alpine3.21


FROM $IMAGE AS base

# Install Git and Python
# RUN apt-get update && apt-get install -y \
#     git \
#     python3 \
#     python3-pip \
#     && apt-get clean

RUN npm install -g pnpm@10.12.1
RUN npm i -g @nestjs/cli

# Set working directory
WORKDIR /app

# Default command
# CMD ["bash"]
