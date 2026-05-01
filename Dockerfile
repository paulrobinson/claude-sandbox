FROM ghcr.io/paulrobinson/claude-code
USER root
RUN usermod -u 501 node && \
    groupmod -g 20 node && \
    find /home/node -exec chown -h 501:20 {} + 2>/dev/null; \
    chown -R 501:20 /usr/local/share/npm-global 2>/dev/null; \
    true
USER node
