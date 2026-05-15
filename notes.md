## Links
- https://gozargah.github.io/marzban/ru/
- https://github.com/Gozargah/Marzban
- https://github.com/Gozargah/Marzban-node
- https://github.com/Gozargah/Marzban-examples
- https://github.com/Gozargah/Marzban-scripts

## Install soft
- https://docs.docker.com/engine/install/debian/#install-using-the-repository
- https://docs.docker.com/engine/cli/completion/#bash
- https://nginx.org/en/linux_packages.html#Debian
- https://snapcraft.io/docs/tutorials/install-the-daemon/debian/
- https://certbot.eff.org/instructions?ws=nginx&os=snap

## Setup
### Docker + nftables
#### Install, setup **nftables**
```bash
apt install nftables
systemctl enable nftables.service
```
`/etc/nftables.conf`
```properties
#!/usr/sbin/nft -f

flush ruleset

table inet filter {
    chain input {
        type filter hook input priority 0; policy drop;

        # Allow loopback and established traffic
        iif "lo" accept
        ct state established,related accept

        # Allow specific services (e.g., SSH)
        tcp dport 22 accept
        tcp dport 80 accept
        tcp dport 443 accept
        
        # Allow ICMP (Ping)
        ip protocol icmp accept
    }

    chain forward {
        type filter hook forward priority 0; policy drop;
    }

    chain output {
        type filter hook output priority 0; policy accept;
    }
}
```

#### Setiings for **docker** and **nftables** compatibility
```bash
nft -f /etc/nftables.conf
```
`/etc/docker/daemon.json`
```json
{
  "firewall-backend": "nftables"
}
```

`/etc/sysctl.conf`
```properties
net.ipv4.ip_forward=1
net.ipv6.conf.all.forwarding=1
```

```bash
sysctl -w net.ipv4.ip_forward=1
sysctl -w net.ipv6.conf.all.forwarding=1
systemctl restart docker
```

## CLI
```
docker compose logs -f marzban
docker compose exec -it marzban marzban-cli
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