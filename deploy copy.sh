#!/bin/bash
export KUBECONFIG=./kubeconfig.yaml

kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl get pods
kubectl get svc