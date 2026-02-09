FROM wiremock/wiremock:3.3.1

# Set working directory
WORKDIR /home/wiremock

# Copy mappings and files
COPY --chown=wiremock:wiremock mappings /home/wiremock/mappings
COPY --chown=wiremock:wiremock files /home/wiremock/__files

# Expose WireMock port
EXPOSE 2000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost:2000/__admin/health || exit 1

# Run WireMock with custom port and options
CMD ["--global-response-templating", "--verbose", "--port", "2000"]
