# Docker Fundamentals Lab

This lab introduces the basics of Docker, including containers, images, environment variables, Dockerfiles, and Docker Compose.

## Prerequisites

* Docker installed
* Docker Compose plugin (`docker compose`)
* Internet connection (to pull images)

---

# Step 1: Run an Interactive Ubuntu Container

Launch an Ubuntu container in interactive mode.

> Exit the container by typing `exit`.

Run:

```bash
docker run -it ubuntu /bin/bash
```

---

# Step 2: Run an Nginx Container

Start an Nginx web server in detached mode.

Run:

```bash
docker run -d --name workshop-nginx -p 8080:80 nginx
```

Verify the container:

```bash
docker ps
```

Open your browser:

```
http://localhost:8080
```

You should see the **Welcome to nginx!** page.

---

# Step 3: Environment Variables

Run a container with an environment variable.

```bash
docker run -e WORKSHOP_TOPIC="Docker Fundamentals" ubuntu printenv WORKSHOP_TOPIC
```

Expected Output:

```text
Docker Fundamentals
```

---

# Step 4: Create Your First Docker Image

## Create a Dockerfile

Create the file:

```bash
nano Dockerfile
```

Paste the following content:

```dockerfile
FROM node:18-alpine

CMD ["node", "-e", "console.log('Custom Node.js Image is running successfully!')"]
```

Save the file:

* Press `Ctrl + O`
* Press `Enter`
* Press `Ctrl + X`

### Verify the file

```bash
cat Dockerfile
```

### Build the image

```bash
docker build -t workshop-node-app .
```

### Run the image

```bash
docker run --rm workshop-node-app
```

Expected Output:

```text
Custom Node.js Image is running successfully!
```

---

# Step 5: Docker Compose

## Create the Compose file

Create the file:

```bash
sudo docker rm -f $(sudo docker ps -aq) && sudo docker rmi -f $(sudo docker images -aq)
```
-
```bash
nano docker-compose.yml
```

Paste the following:

```yaml
services:
  apache:
    image: httpd:2.4
    container_name: workshop-apache
    ports:
      - "8081:80"

  nginx:
    image: nginx:alpine
    container_name: workshop-nginx
    ports:
      - "9090:80"
```

Save the file:

* Press `Ctrl + O`
* Press `Enter`
* Press `Ctrl + X`

### Verify the file

```bash
cat docker-compose.yml
```

### Start the services

```bash
docker compose up -d
```

### Check the running services

```bash
docker compose ps
```

Or:

```bash
docker ps
```

### View logs

```bash
docker compose logs
```

### Open the applications

Apache (httpd)

```
http://localhost:8081
```

Nginx

```
http://localhost:9090
```

### Stop the services

```bash
docker compose down
```

---

# Step 6: Cleanup

Stop the container created in Step 2.

```bash
docker stop workshop-nginx
```

Remove the container.

```bash
docker rm workshop-nginx
```

Remove the custom image.

```bash
docker rmi workshop-node-app
```

Remove unused Docker resources.

```bash
docker system prune -f
```

---

# Useful Docker Commands

List running containers:

```bash
docker ps
```

List all containers:

```bash
docker ps -a
```

List images:

```bash
docker images
```

View container logs:

```bash
docker logs workshop-nginx
```

Remove a container:

```bash
docker rm <container_name>
```

Remove an image:

```bash
docker rmi <image_name>
```

---

# What You Learned

By completing this lab, you learned how to:

* Run Docker containers
* Run containers in interactive mode
* Run containers in detached mode
* Publish container ports
* Pass environment variables
* Create a Dockerfile
* Build custom Docker images
* Run custom Docker images
* Deploy multiple containers with Docker Compose
* View container logs
* Clean up Docker resources

---

## Congratulations!

You have completed the **Docker Fundamentals Lab**.
