# START FROM a pre-made Node.js environment
# "alpine" means a tiny Linux with Node.js already installed
FROM node:20-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package.json FIRST — Docker caches this layer
# so npm install only re-runs when you change dependencies
COPY app/package*.json ./
RUN npm install --production

# Copy the rest of your app code
COPY app/ .

# Tell Docker this app listens on port 3000
EXPOSE 3000

# Tell Docker how to start your app
CMD ["node", "index.js"]