CREATE TABLE person_info (
    person_id INT PRIMARY KEY,         -- Unique ID for each person
    firstname VARCHAR(50) NOT NULL,    -- First name
    lastname VARCHAR(50) NOT NULL,     -- Last name
    city VARCHAR(100),                 -- City
    area VARCHAR(100),                 -- Area/Locality
    state VARCHAR(100),                -- State
    birthdate DATE,                    -- Date of birth
    spend_amount NUMERIC(12,2)         -- Actual spend amount (currency-safe)
); 

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,                        -- Unique order ID
    person_id INT REFERENCES person_info(person_id), -- FK to person_info
    category VARCHAR(50) NOT NULL,                   -- Product category
    product_name VARCHAR(100) NOT NULL,              -- Product name
    amount NUMERIC(12,2) NOT NULL,                   -- Item price
    status VARCHAR(20) CHECK (status IN 
        ('outofstock','delivered','orderplaced','instock')), -- Order status
    order_amount NUMERIC(12,2) NOT NULL,             -- Total order amount
    wallet_amount_remaining NUMERIC(12,2),           -- Balance left in wallet
    type_of_payment VARCHAR(20) CHECK (type_of_payment IN 
        ('gpay','creditcard','debitcard','amazonbalance')), -- Payment type
    description TEXT,                                -- Extra notes
    order_date DATE NOT NULL,                        -- Date of order
    delivery_date DATE,                              -- Date of delivery
    city VARCHAR(100),                               -- Delivery city
    state VARCHAR(100)                               -- Delivery state
); 
