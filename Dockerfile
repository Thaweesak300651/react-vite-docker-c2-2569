#pulling base image
FROM node:24.13.0-alpine

#setting working directory
WORKDIR /user/app

#COPYING app dependencies
COPY ./package*.json ./

#installing app dependencies
RUN npm install

#copying app source code to container
COPY . .

#Expose the post th at the app runs on
EXPOSE 5173

#starting the app
CMD ["npm","run","dev","--","--host"]