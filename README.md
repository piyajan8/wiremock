# WireMock Docker Setup

A production-ready WireMock setup with Docker following best practices.

## Project Structure

```
.
├── Dockerfile              # WireMock Docker image
├── docker-compose.yml      # Docker Compose configuration
├── mappings/               # API mock mappings
│   ├── health-check.json
│   ├── users-get.json
│   ├── users-post.json
│   └── users-list.json
└── files/                  # Static response files
    └── sample-response.json
```

## Design Patterns & Best Practices

### 1. **Separation of Concerns**
- Mappings in `/mappings` directory
- Static responses in `/files` directory
- Configuration separate from code

### 2. **Response Templating**
- Dynamic responses using Handlebars templates
- Request data injection into responses
- Timestamp and random value generation

### 3. **Health Checks**
- Docker health check endpoint
- Monitoring readiness

### 4. **Volume Mounting**
- Hot-reload mappings without rebuilding
- Easy configuration updates

### 5. **Security**
- Non-root user (wiremock)
- Minimal Alpine base image
- Proper file permissions

## Quick Start

### Build and Run
```bash
# Build the image
docker build -t wiremock-mock .

# Run with Docker
docker run -p 2000:2000 wiremock-mock

# Or use Docker Compose
docker-compose up -d
```

### Test the Endpoints
```bash
# Health check
curl http://localhost:2000/health

# Get users list
curl http://localhost:2000/api/users

# Get specific user
curl http://localhost:2000/api/users/123

# Create user
curl -X POST http://localhost:2000/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Jane Doe","email":"jane@example.com"}'
```

### Access Admin UI
```
http://localhost:2000/__admin
```

## Adding New Mocks

### Method 1: JSON Mapping Files
Create a new file in `mappings/` directory:

```json
{
  "request": {
    "method": "GET",
    "url": "/api/products"
  },
  "response": {
    "status": 200,
    "headers": {
      "Content-Type": "application/json"
    },
    "jsonBody": {
      "products": []
    }
  }
}
```

### Method 2: Admin API
```bash
curl -X POST http://localhost:2000/__admin/mappings \
  -H "Content-Type: application/json" \
  -d '{
    "request": {
      "method": "GET",
      "url": "/api/products"
    },
    "response": {
      "status": 200,
      "jsonBody": {"products": []}
    }
  }'
```

## Advanced Features

### Request Matching
- URL patterns with regex
- Header matching
- JSON body matching
- Query parameter matching

### Response Templating
- `{{now}}` - Current timestamp
- `{{randomValue}}` - Random values
- `{{jsonPath}}` - Extract from request
- `{{request.pathSegments.[n]}}` - URL segments

### Priorities
Add priority to control matching order (lower = higher priority):
```json
{
  "priority": 1,
  "request": {...}
}
```

## Troubleshooting

### View Logs
```bash
docker-compose logs -f wiremock
```

### Reset Mappings
```bash
curl -X POST http://localhost:2000/__admin/mappings/reset
```

### Verify Mappings
```bash
curl http://localhost:2000/__admin/mappings
```

## Production Considerations

1. **Environment Variables**: Use `.env` file for configuration
2. **Logging**: Configure log levels appropriately
3. **Resource Limits**: Set memory/CPU limits in docker-compose
4. **Networking**: Use custom networks for service isolation
5. **Backup**: Version control your mappings directory
