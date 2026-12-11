FROM node:20-alpine

WORKDIR /app

# Copy package files first to cache dependencies
COPY package*.json ./
RUN npm ci --omit=dev

# Copy the rest of your app files
COPY . .

# Default port (Back4App and SnapDeploy inject their own PORT env variable)
ENV PORT=3000
EXPOSE 3000

CMD ["node", "index.js"]
