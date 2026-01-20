# Demo App

## Prepare container image

```bash
docker buildx build --load --platform linux/amd64,linux/arm64 -t docker.io/pras/demo-app:0.0.1 -f ./Dockerfile .
docker save -o demo-app-0.0.1.tar --platform linux/amd64 pras/demo-app:0.0.1
file demo-app-0.0.1.tar
kind load image-archive demo-app-0.0.1.tar
rm demo-app-0.0.1.tar
```
