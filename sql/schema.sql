PRAGMA foreign_keys = ON;
CREATE TABLE dim_product (
    product_id INTEGER PRIMARY KEY,
    category TEXT NOT NULL
);
CREATE TABLE dim_store (
    store_id INTEGER PRIMARY KEY,
    region TEXT NOT NULL
);
CREATE TABLE fact_sales (
    sale_id INTEGER PRIMARY KEY,
    sale_date TEXT NOT NULL,
    product_id INTEGER NOT NULL REFERENCES dim_product(product_id),
    store_id INTEGER NOT NULL REFERENCES dim_store(store_id),
    quantity INTEGER NOT NULL CHECK(quantity > 0),
    revenue_cents INTEGER NOT NULL CHECK(revenue_cents >= 0)
);
