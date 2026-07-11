# Docker Fundamentals Lab

This hands-on lab introduces the fundamentals of Docker, including containers, images, environment variables, Dockerfiles, and Docker Compose.

---

# Step 1: Run an Interactive Ubuntu Container

Launch an Ubuntu container in interactive mode.

> Type `exit` when you want to leave the container.

```bash
docker run -it ubuntu /bin/bash
```

---

# Step 2: Run an Nginx Container

Run an Nginx web server in detached mode and expose it on port **8080**.

```bash
docker run -d \
  --name workshop-nginx \
  -p 8080:80 \
  nginx
```

Open your browser and visit:

```
http://localhost:8080
```

Verify the container is running:

```bash
docker ps
```

---

# Step 3: Pass Environment Variables

Pass an environment variable into a container and print its value.

```bash
docker run \
  -e WORKSHOP_TOPIC="Docker Fundamentals" \
  ubuntu \
  printenv WORKSHOP_TOPIC
```

Expected Output:

```text
Docker Fundamentals
```

---

# Step 4: Build Your First Docker Image

## Create a Dockerfile

```bash
cat <<EOF > Dockerfile
FROM node:18-alpine

CMD ["node", "-e", "console.log(\"Custom Node.js Image is running successfully!\")"]
EOF
```

## Build the Image

```bash
docker build -t workshop-node-app .
```

## Run the Image

```bash
docker run --rm workshop-node-app
```

Expected Output:

```text
Custom Node.js Image is running successfully!
```

---

# Step 5: Docker Compose with Multiple Services

## Create a Compose File

```bash
cat <<EOF > docker-compose.yml
services:
  apache:
    image: httpd:2.4
    container_name: workshop-apache
    ports:
      - "8081:80"

  nginx:
    image: nginx:alpine
    container_name: workshop-nginx-compose
    ports:
      - "9090:80"
EOF
```

## Start Both Services

```bash
docker compose up -d
```

## Verify Running Services

```bash
docker compose ps
```

or

```bash
docker ps
```

## View Logs

```bash
docker compose logs
```

## Access the Applications

Apache (httpd):

```
http://localhost:8081
```

Nginx:

```
http://localhost:9090
```

## Stop and Remove the Services

```bash
docker compose down
```

> **Note:** If you're using an older Docker Compose installation, replace `docker compose` with `docker-compose`.

---

# Step 6: Cleanup

Stop and remove the Nginx container created in **Step 2**.

```bash
docker stop workshop-nginx
```

```bash
docker rm workshop-nginx
```

Optionally, remove the custom image created in this lab.

```bash
docker rmi workshop-node-app
```

Remove any unused Docker resources.

```bash
docker system prune -f
```

---

# Lab Summary
