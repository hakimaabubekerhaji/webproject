DROP TABLE IF EXISTS products CASCADE;

CREATE TABLE products (
                          id BIGSERIAL PRIMARY KEY,
                          name VARCHAR(255) NOT NULL,
                          description VARCHAR(500),
                          category VARCHAR(100) NOT NULL,
                          price NUMERIC(10,2) NOT NULL,
                          image_url VARCHAR(512),
                          on_sale BOOLEAN DEFAULT FALSE,
                          discount_price NUMERIC(10,2),
                          featured BOOLEAN DEFAULT FALSE,
                          details TEXT
);
