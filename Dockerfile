FROM ACCOUNT_NO.dkr.ecr.us-east-1.amazonaws.com/camplife-node-base-22:latest

# Create app directory
WORKDIR /app

COPY ./server/ .

COPY .env .env

RUN npm install

RUN npm run build

EXPOSE 8081

CMD [ "npm", "run", "start:prod" ]
