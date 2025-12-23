# STAGE 1: Build the React application.
FROM node:24-alpine@sha256:c921b97d4b74f51744057454b306b418cf693865e73b8100559189605f6955b8 AS builder

# Set up the environment variables required for running the application.
# backend REST API env variables
ARG VITE_API_HOST=http://localhost
ARG VITE_API_PORT=3000
# agent REST API env variables
ARG VITE_AI_AGENT_HOST=http://localhost
ARG VITE_AI_AGENT_PORT=8080

# Make sure the environment variables can be overriden.
ENV VITE_API_HOST=$VITE_API_HOST
ENV VITE_API_PORT=$VITE_API_PORT
ENV VITE_AI_AGENT_HOST=$VITE_AI_AGENT_HOST
ENV VITE_AI_AGENT_PORT=$VITE_AI_AGENT_PORT

# Set working directory.
WORKDIR /app

# Install pnpm.
RUN npm install -g pnpm

# Copy package files.
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml ./

# Install dependencies.
RUN pnpm install --frozen-lockfile

# Copy source code.
COPY . .

# Build the application.
RUN pnpm run build

# STAGE 2: Serve with Nginx.
FROM nginx:alpine@sha256:8491795299c8e739b7fcc6285d531d9812ce2666e07bd3dd8db00020ad132295

# Add OCI labels so GHCR links back to the repo.
LABEL org.opencontainers.image.source="https://github.com/cassiama/LicenseGuard-UI" \
      org.opencontainers.image.description="LicenseGuard web interface"
# TODO: add licensing info, once you have decided on a license!

# Copy built assets from builder stage.
COPY --from=builder /app/dist /usr/share/nginx/html

# Copy custom nginx configuration.
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Create non-root user & group (system account, no shell)
RUN set -eux; addgroup -S web && adduser -S -D -H -G web -s /usr/sbin/nologin web; chown -R web:web /usr/share/nginx/html

# Fix permissions of the logs/cache folders to be accessible by our non-root user.
RUN chown -R web:web /usr/share/nginx/html && \
    chown -R web:web /var/cache/nginx && \
    chown -R web:web /var/log/nginx && \
    chown -R web:web /etc/nginx/conf.d && \
    touch /var/run/nginx.pid && \
    chown -R web:web /var/run/nginx.pid

# Expose port 3000.
EXPOSE 3000

# Set the user to be the non-root user we created (following best practices from here: https://cheatsheetseries.owasp.org/cheatsheets/Docker_Security_Cheat_Sheet.html).
USER web

# Start nginx.
CMD ["nginx", "-g", "daemon off;"]
