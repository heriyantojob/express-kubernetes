#!/bin/bash
export KUBECONFIG=./kubeconfig.yaml

kubectl rollout restart deployment/express-app
kubectl rollout status deployment/express-app

echo "🚀 Deploying..."
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

echo "⏳ Waiting rollout..."
kubectl rollout status deployment/express-app  # ⬅️ tunggu sampai selesai

echo "📋 Status:"
kubectl get pods
kubectl get svc