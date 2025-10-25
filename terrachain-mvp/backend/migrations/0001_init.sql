CREATE TABLE users ( id SERIAL PRIMARY KEY, email TEXT, role TEXT NOT NULL, wallet_address TEXT UNIQUE, kyc_status TEXT DEFAULT 'pending', country_code TEXT, created_at TIMESTAMP DEFAULT now() );
