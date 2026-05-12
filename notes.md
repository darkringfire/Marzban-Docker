## Links
- https://gozargah.github.io/marzban/ru/
- https://github.com/Gozargah/Marzban
- https://github.com/Gozargah/Marzban-node
- https://github.com/Gozargah/Marzban-examples
- https://github.com/Gozargah/Marzban-scripts


## CLI
```
docker compose logs -f marzban
docker compose exec marzban marzban-cli
```

## Generate VLESS encription
```
docker compose exec marzban xray vlessenc
```

## Generate keys
```bash
docker compose exec marzban xray x25519
```

## Generate shortId
```bash
docker compose exec marzban openssl rand -hex 8
```

## Generate passwords
```bash
openssl rand -base64 16
```