#!/bin/bash
#!/bin/sh

echo "listen-address 0.0.0.0:8118" > /etc/privoxy/config
echo "forward-socks5t / 127.0.0.1:1080 ." >> /etc/privoxy/config 

privoxy /etc/privoxy/config

exec openfortivpn -c /etc/openfortivpn/config

if [ ! -c /dev/ppp ]; then
    mknod /dev/ppp c 108 0
    chmod 600 /dev/ppp
fi