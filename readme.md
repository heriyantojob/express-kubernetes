https://www.digitalocean.com/community/tutorials/deploying-an-express-application-on-a-kubernetes-cluster
 =======================
 deploy dan build ke cloud  with .sh
 =====================
 ./build.sh

 chmod +x deploy.sh
 
 ./deploy.sh

 ========
 docker
 ==========




step deploy docker  

docker build -t heriyantojob/express-app .

docker images

docker rm express-container

docker run -it --name express-container -p 8080:8080 heriyantojob/express-app

docker push heriyantojob/express-app:latest

===============
kubernetas
===========
minikube start
kubectl apply -f deployment.yaml
 kubectl get deployment
 kubectl apply -f service.yaml

