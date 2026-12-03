CREATE TABLE loyalty_acccount (
    loyalty_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL UNIQUE,
    date_created TEXT
    tier TEXT NOT NULL DEFAULT 'bronze'
    reward_id INTEGER NOT NULL FOREIGN KEY,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE REWARDS(
    reward_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    points_cost INTEGER NOT NULL
    tier_required TEXT NOT NULL
        CHECK(tier_required IN ('bronze', 'silcver', 'gold'))
);

CREATE TABLE(
    order_id INTEGER,
    reward_id INTEGER,
    points_cost INTEGER NOT NULL,
    PRIMARY KEY (   order_id reward_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
    FOREIGN KEY (reward_id) REFERENCES rewards(reward_id)
);