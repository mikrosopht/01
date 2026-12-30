FROM node:12.16.3-alpine
WORKDIR /usr/src/app
COPY ./package.json .
COPY ./yarn.lock .
COPY ./packages/client/package.json ./packages/client/
COPY ./packages/server/package.json ./packages/server/
RUN apk --no-cache --virtual build-dependencies add \
    git \
    python \
    make \
    g++ \
    && yarn install \
    && apk del build-dependencies
COPY . .
ENV REACT_APP_NETWORK_ID=4
RUN yarn heroku:build
EXPOSE 3001
CMD [ "yarn", "serve" ]
