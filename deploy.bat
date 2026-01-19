@echo off
echo 1. Switching to Minikube Docker...
call minikube -p minikube docker-env

echo 2. Building images...
docker-compose build

echo 3. Deploying with Helm...
helm install microservices ./k8s-chart

echo Done!
pause