FROM node:24-bookworm-slim

ENV SHARP_IGNORE_GLOBAL_LIBVIPS=1

RUN npm install -g openclaw@latest

RUN mkdir -p /root/.openclaw

COPY openclaw.json /root/.openclaw/openclaw.json

EXPOSE 18789

CMD ["npx", "openclaw", "gateway"]
