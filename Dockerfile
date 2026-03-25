
#Base image
FROM node:20

#Setting Up Work  Directory
WORKDIR /app

# Copying package files first (for caching)
COPY package*.json ./

#Install dependencies 
RUN npm install

#Copying rest of it 
COPY .  .

#Exposing Ports
EXPOSE 3000


RUN npm run build

#Building and Starting
CMD ["npm", "start"]
