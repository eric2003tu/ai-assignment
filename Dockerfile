FROM node:20-alpine

WORKDIR /app

COPY package.json ./
RUN npm install --include=dev

COPY src ./src
COPY tests ./tests
COPY README.md ./README.md

CMD ["npm", "test"]
