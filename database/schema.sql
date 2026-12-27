-- Fresh demo only. Stop if the table already exists.
USE product_portfolio_demo;
CREATE TABLE products (
    id BIGINT NOT NULL AUTO_INCREMENT,
    price DOUBLE NOT NULL,
    product_name VARCHAR(255) NULL,
    quantity INT NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
