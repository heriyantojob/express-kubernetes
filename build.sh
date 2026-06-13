#!/bin/bash
IMAGE_NAME="heriyantojob/express-app"
IMAGE_TAG="${1:-latest}"  # bisa passing tag: ./build.sh v1.0.0

echo "🔨 Building image..."
docker build -t $IMAGE_NAME:$IMAGE_TAG .

echo "📤 Pushing ke Docker Hub..."
docker push $IMAGE_NAME:$IMAGE_TAG

echo "✅ Done: $IMAGE_NAME:$IMAGE_TAG"