
CREATE TABLE users (
 id UUID PRIMARY KEY,
 username TEXT UNIQUE,
 email TEXT,
 password_hash TEXT,
 created_at TIMESTAMP
);

CREATE TABLE sets (
 id TEXT PRIMARY KEY,
 name TEXT,
 series TEXT,
 printed_total INT,
 total INT,
 release_date DATE
);

CREATE TABLE cards (
 id TEXT PRIMARY KEY,
 set_id TEXT,
 name TEXT,
 number TEXT,
 rarity TEXT,
 hp INT,
 image_small TEXT,
 image_large TEXT
);

CREATE TABLE user_cards (
 id SERIAL PRIMARY KEY,
 user_id UUID,
 card_id TEXT,
 quantity INT DEFAULT 1,
 grading_company TEXT,
 grade INT,
 condition TEXT
);

CREATE TABLE card_prices (
 card_id TEXT PRIMARY KEY,
 raw_price FLOAT,
 psa8 FLOAT,
 psa9 FLOAT,
 psa10 FLOAT,
 ace10 FLOAT,
 updated_at TIMESTAMP
);
