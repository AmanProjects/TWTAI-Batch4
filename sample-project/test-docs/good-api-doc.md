# Get Orders

## Overview

Returns a list of orders for the authenticated user.

## Endpoint

`GET /orders`

## Authentication

Include a bearer token in the Authorization header.

## Example

```bash
curl -H "Authorization: Bearer <token>" https://api.example.com/orders
```

## Response

```json
{
  "orders": [
    {
      "id": "ord_123",
      "status": "paid"
    }
  ]
}
```
