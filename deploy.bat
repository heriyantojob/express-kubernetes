@echo off
set KUBECONFIG=%~dp0kubeconfig.yaml

echo === Deploying to DigitalOcean Kubernetes ===

kubectl apply -f deployment.yaml
kubectl apply -f service.yaml

echo.
echo === Checking pods ===
kubectl get pods

echo.
echo === Checking service / External IP ===
kubectl get svc

pause