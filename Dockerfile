#use base image from official node image
FROM node:18-alpine

# set working directory
WORKDIR /app

#copy package.json and package-lock.json
COPY package*.json ./

#install dependencies
RUN npm install

#copy all files to working directory
COPY . .

#expose port 3000
EXPOSE 3000

#start the application
CMD ["npm", "run","dev"]

