FROM node:20-alpine

# Install dependencies required by the onchainos install script
RUN apk add --no-cache curl bash

# Install the onchainos CLI from the official OKX onchainos-skills install script
RUN curl -fsSL https://raw.githubusercontent.com/okx/onchainos-skills/main/install.sh | bash

WORKDIR /app

# Copy package files and install npm dependencies
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

# Copy application source
COPY . .

CMD ["npm", "start"]
