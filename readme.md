# 1. Run an interactive Ubuntu container (Type 'exit' when you want to leave)
docker run -it ubuntu /bin/bash

# 2. Run an Nginx server in the background (detached mode) with port mapping
docker run -d --name workshop-nginx -p 8080:80 nginx

# 3. Run a container to demonstrate passing Environment Variables
docker run -e WORKSHOP_TOPIC="Docker Fundamentals" ubuntu printenv WORKSHOP_TOPIC

# 4. Auto-generate a Dockerfile, build a custom Node.js image, and run it
cat <<EOF > Dockerfile
FROM node:18-alpine
CMD ["node", "-e", "console.log(\"Custom Node.js Image is running successfully!\")"]
EOF

docker build -t workshop-node-app .
docker run workshop-node-app

# 5. Auto-generate a Compose file, start the service, check status, and shut it down
cat <<EOF > docker-compose.yml
services:
  web:
    image: nginx:alpine
    ports:
      - "9090:80"
EOF

docker-compose up -d
docker-compose ps
docker-compose down

# 6. Final Cleanup: Stop and remove the background container from Step 2
docker stop workshop-nginx
docker rm workshop-nginx
