# Deployment using kind cluster

## Prepare containers image

### Redis

```bash
docker save -o redis.tar --platform linux/amd64 redis:8.4.0-alpine3.22
file redis.tar
kind load image-archive redis.tar
rm redis.tar
```
