CREATE TABLE clients (
    client_id   SERIAL,
    first_name  VARCHAR(60),
    last_name   VARCHAR(60),
    email       VARCHAR(100),
    date_joined DATE
);

ALTER TABLE clients
ADD COLUMN status INTEGER;

ALTER TABLE clients
ALTER COLUMN status TYPE BOOLEAN
USING (status = 1);

ALTER TABLE clients
ALTER COLUMN status SET DEFAULT TRUE;

ALTER TABLE clients
ADD CONSTRAINT clients_pkey PRIMARY KEY (client_id);

CREATE TABLE orders (
    order_id   SERIAL PRIMARY KEY,
    order_name VARCHAR(100),
    client_id  INTEGER REFERENCES clients(client_id)
);
