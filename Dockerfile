# Step 1: Use Node image as the base image
FROM node:22-alpine

# Step 2: Set the working directory in the container
WORKDIR /app

# Step 3: Copy package.json and package-lock.json to the working directory
COPY package*.json ./

# Step 4: Install dependencies
RUN npm install

# Step 5: Copy the rest of the application code to the working directory
COPY . .

# Step 6: Expose the port that the application will run on
EXPOSE 4200

# Step 7: Define the command to run the application
CMD ["npm", "start"]    