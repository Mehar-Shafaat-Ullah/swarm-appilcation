#!/bin/bash

echo "🚀 Starting deployment to Docker Swarm..."

# Initialize swarm if not already initialized
docker swarm init 2>/dev/null || echo "Swarm already initialized"

# Build images
echo "📦 Building backend image..."
docker build -t backend-image:latest ./backend

echo "📦 Building frontend image..."
docker build -t frontend-image:latest ./frontend

# Deploy stack
echo "🎯 Deploying stack..."
docker stack deploy -c docker-compose.yml swarmapp

echo "✅ Deployment complete!"
echo "📊 Check status with: docker stack ps swarmapp"
echo "🌐 Access app at: http://localhost"
echo "📝 Check logs with: docker service logs swarmapp_frontend"
