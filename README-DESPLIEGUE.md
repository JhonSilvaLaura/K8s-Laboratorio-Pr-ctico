
## Imagen Docker

La imagen de Docker Hub:
```
jhonbrayansilvalaura/jhonsilva-api:latest
```

### Correr la imagen localmente
```bash
docker run -d -p 8085:8085 jhonbrayansilvalaura/jhonsilva-api:latest
```

Testear en postman: 
```
http://localhost:8085/api/personas
```

## Despliegue en Kubernetes

### 1. Aplicar los manifiestos en orden

```bash
# Aplicar todos los manifiestos a la vez
kubectl apply -f k8s/

# O aplicarlos uno por uno en orden:
kubectl apply -f k8s/00-JhonSilva-namespace.yml
kubectl apply -f k8s/01-JhonSilva-secret.yml
kubectl apply -f k8s/02-JhonSilva-configmap.yml
kubectl apply -f k8s/03-JhonSilva-deployment.yml
kubectl apply -f k8s/04-JhonSilva-service.yml
```

### 2. Verificar el despliegue

```bash
# Ver todos los recursos en el namespace
kubectl get all -n jhonsilva-api-ns

# Ver los pods
kubectl get pods -n jhonsilva-api-ns

# Ver el servicio
kubectl get svc -n jhonsilva-api-ns

# Ver logs de un pod
kubectl logs -n jhonsilva-api-ns <nombre-del-pod>

# Ver detalles del deployment
kubectl describe deployment jhonsilva-api-deployment -n jhonsilva-api-ns
```

