FROM ghost:6.0.0-alpine

LABEL org.opencontainers.image.source="https://github.com/JonathanFrancoS/GhostOpsCICD"

WORKDIR /var/lib/ghost

EXPOSE 2368

CMD ["node", "current/index.js"]
