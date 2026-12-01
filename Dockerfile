FROM teddysun/xray:latest
RUN printf '%s\n' '#!/bin/sh' 'cat > /tmp/c.json <<EOT' '{"log":{"loglevel":"warning"},"inbounds":[{"listen":"0.0.0.0","port":${PORT:-8080},"protocol":"vless","settings":{"clients":[{"id":"${UUID}"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"/ws"}}}],"outbounds":[{"protocol":"freedom"}]}' 'EOT' 'exec xray run -c /tmp/c.json' > /start.sh
ENTRYPOINT ["/bin/sh","/start.sh"]
