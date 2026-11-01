# Create a New Order

## Create A New Order

This endpoint will be used to create a new order in the system. It will be used when a customer wants to purchase something from the store. The request will be fired with the right values and is returned by the API as a response.

### Request

`GET /orders`

### Parameters

| Name | Description |
|------|-------------|
| customer_id | Customer ID |
| items | The items being purchased |
| shipping_address | Shipping address |

### Example

```bash
curl -X GET https://api.example.com/orders?customer_id=abc123
```

### Response

```json
{
  "status": "ok"
}
```

### Notes

This is a sample doc with intentional quality issues for workshop exercises.
