# Postman walkthrough

[Project overview](../README.md) · [Request examples](api.md)

The following six responses came from one local demonstration. The generated ID will vary between runs. Only POST and PUT need JSON request bodies for these examples.

## 1. Create a product

`POST /api/products` → **201 Created**

The API assigned ID 4 to the Wireless Mouse, priced at 799 with 12 units in stock.

![Create a product in Postman](screenshots/01-create-product.png)

## 2. List the catalog

`GET /api/products` → **200 OK**

The response is a JSON array of products.

![List the catalog in Postman](screenshots/02-get-all-products.png)

## 3. Read one product

`GET /api/products/4` → **200 OK**

Looking up ID 4 returned the Wireless Mouse.

![Read one product in Postman](screenshots/03-get-product-by-id.png)

## 4. Submit a product update

`PUT /api/products/4` → **200 OK**

This request resubmitted the original values. To test a change, use the update example in the API guide and read the product again.

![Submit a product update in Postman](screenshots/04-update-product.png)

## 5. Delete the product

`DELETE /api/products/4` → **204 No Content**

The successful delete response has an empty body.

![Delete the product in Postman](screenshots/05-delete-product.png)

## 6. Look up the deleted ID

`GET /api/products/4` → **404 Not Found**

The response contains the message `Product not found with ID: 4`.

![Look up the deleted ID in Postman](screenshots/06-product-not-found.png)
