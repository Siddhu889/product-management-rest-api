# Product Management REST API

![Product Management REST API by Siddhesh Bhujbal](docs/product-api-banner.jpg)



A Java backend for managing product names, prices and stock quantities. Five REST endpoints support creating a product, listing the catalog, retrieving one record, updating it and deleting it.

[API examples](docs/api.md) · [Postman collection](postman/products.postman_collection.json) · [Database schema](database/schema.sql)


## API Preview

| Create Product | Get All Products |
|---|---|
| ![Create Product](docs/screenshots/01-create-product.png) | ![Get All Products](docs/screenshots/02-get-all-products.png) |
| **Update Product** | **Exception Handling** |
| ![Update Product](docs/screenshots/04-update-product.png) | ![Exception Handling](docs/screenshots/06-product-not-found.png) |

[View all six Postman screenshots](docs/gallery.md)

## Follow a price change

Create a wireless mouse at 799 with 12 units in stock. Find its generated ID, update the price to 749 and the quantity to 10, then read the record again to verify both changes. The [walkthrough](docs/api.md) includes the request bodies.

## Architecture

```mermaid
flowchart TD
    A[Postman or HTTP client] --> B[ProductController]
    B --> C[ProductServiceImpl]
    C --> D[ProductRepository]
    D --> E[(MySQL)]
    B -. Exceptions .-> F[GlobalExceptionHandler]
```

The [controller](src/main/java/com/example/productmanagement/controller/ProductController.java) maps HTTP requests. The [service implementation](src/main/java/com/example/productmanagement/service/ProductServiceImpl.java) handles product operations and the [repository](src/main/java/com/example/productmanagement/repository/ProductRepository.java) provides data access through Spring Data JPA.

## Data model

The `products` table stores one row per product. The name is nullable in the database. Price uses the original double-precision type.

```mermaid
erDiagram
    products {
        BIGINT id PK
        VARCHAR product_name
        DOUBLE price
        INT quantity
    }
```

## Run locally

Use Java 21, MySQL 8 on port 3306 and Git Bash. Spring Boot 4.1.2 and the Maven wrapper are configured in this project.

### 1. Prepare the demo database

Launch the MySQL client from the repository root. Run the following once for a fresh demo. If the database already exists, stop and inspect it before importing.

```sql
CREATE DATABASE product_portfolio_demo CHARACTER SET utf8mb4;
USE product_portfolio_demo;
SOURCE database/schema.sql
SOURCE database/sample-data.sql
SELECT COUNT(*) FROM products;
```

The [sample catalog](database/sample-data.sql) contains three fictional products. Hibernate validates the schema on startup.

### 2. Start Spring Boot

From the repository root in Git Bash, run

```bash
bash run-demo.sh
```

Enter the MySQL JDBC URL for the local `product_portfolio_demo` database on port 3306, then your local username and password. The launcher sets `DB_URL`, `DB_USER` and `DB_PASSWORD` for this process. Keep credentials outside the repository.

### 3. Try the API

Open [the product list](http://localhost:8081/api/products) or run this in another terminal.

```bash
curl -i http://localhost:8081/api/products
```

Import the [collection](postman/products.postman_collection.json) into Postman. Run Create and List, then set the collection variable `productId` to the ID you just created. Use that ID for the remaining operations. The final request deletes that test product.

## Author

[Siddhesh Bhujbal](https://github.com/Siddhu889)
