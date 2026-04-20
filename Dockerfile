FROM node:18-alpine

WORKDIR /app

RUN apk update && apk add --no-cache bash findutils &&\
    rm -rf /var/cache/apk/*

WORKDIR /app/sorting-visualizer

COPY package-lock.json .
COPY package.json .
RUN npm install
RUN rm -rf src/App.css src/App.jsx src/assets src/index.css

COPY src src/
COPY index.html .
COPY vite.config.js .

# port 5173
EXPOSE 5173
EXPOSE 9229

#Start
CMD ["npm", "run", "dev", "--", "--host", "$DEBUG_FLAG"]
