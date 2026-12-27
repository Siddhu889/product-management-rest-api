# Product API

[Overview](../README.md) · [Controller](../src/main/java/com/example/productmanagement/controller/ProductController.java) · [Postman collection](../postman/products.postman_collection.json)

| Method | Path | Action |
| --- | --- | --- |
| POST | `/api/products` | Create a product |
| GET | `/api/products` | List products |
| GET | `/api/products/{id}` | Find a product |
| PUT | `/api/products/{id}` | Update a product |
| DELETE | `/api/products/{id}` | Delete a product |

## Create a product

Send `POST /api/products` with `Content-Type: application/json`. MySQL assigns the ID.

```json
{
  "productName": "Wireless Mouse",
  "price": 799,
  "quantity": 12
}
```

## Update the new product

Use `GET /api/products` to locate the ID of the product you created. Replace `{id}` in `PUT /api/products/{id}` with that value.

```json
{
  "productName": "Wireless Mouse",
  "price": 749,
  "quantity": 10
}
```

## Verify the change

Read the same ID again and check that the price is 749 and quantity is 10. Delete only the record created for this walkthrough, then confirm it no longer appears in the list.

For error handling, see [GlobalExceptionHandler](../src/main/java/com/example/productmanagement/exception/GlobalExceptionHandler.java) and [ResourceNotFoundException](../src/main/java/com/example/productmanagement/exception/ResourceNotFoundException.java).
