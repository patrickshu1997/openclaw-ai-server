# API Specification

## Base URL
```
https://api.example.com/v1
```

## Authentication

### Method
[Bearer token / API key / OAuth 2.0 / etc.]

### Headers
```
Authorization: Bearer {token}
Content-Type: application/json
```

## Endpoints

### [Endpoint Name]

**Endpoint**: `METHOD /path`  
**Description**: [What it does]

#### Request
```json
{
  "field1": "type (description)",
  "field2": "type (description)"
}
```

#### Response
**Success (200 OK)**
```json
{
  "field1": "type (description)",
  "field2": "type (description)"
}
```

**Error (4xx/5xx)**
```json
{
  "error": "error_code",
  "message": "Human readable message"
}
```

#### Errors
| Code | Description | Resolution |
|------|-------------|------------|
| 400 | Bad Request | Check request format |
| 401 | Unauthorized | Check authentication |
| 404 | Not Found | Verify resource ID |

### [Next Endpoint]
...

## Webhooks (if applicable)

### [Webhook Event]
**Event**: `event.name`  
**Payload**: [Description of webhook payload]

## Rate Limits

- [Limit description]
- [Limit description]

## Versioning

API versioning strategy: [URL path / Header / etc.]
