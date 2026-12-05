FROM node:24-bookworm-slim
WORKDIR /app
COPY --chown=node:node . .
RUN mkdir -p /app/data && chown node:node /app/data
ENV DATA_DIR=/app/data
ENV HOST=0.0.0.0 PORT=3002 NODE_ENV=production
USER node
EXPOSE 3002
CMD ["node","server.mjs"]
