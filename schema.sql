-- Create standard user profiles table
CREATE TABLE IF NOT EXISTS user_profiles (
    id SERIAL PRIMARY KEY,                     -- Unique identifier for each user
    full_name VARCHAR(100) NOT NULL,           -- Stores full name (e.g., 'Jane Doe')
    age INT NOT NULL,                          -- Stores age
    gender VARCHAR(20) NOT NULL,               -- Stores gender (e.g., 'Male', 'Female', 'Non-binary')
    email VARCHAR(255) NOT NULL UNIQUE,        -- Stores email (must be unique)
    phone VARCHAR(20) NOT NULL,                -- Stores phone number
    address TEXT,                              -- Stores address (optional, can be long text)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Automatically tracks when the row was created
);

-- Example insert statement:
-- INSERT INTO user_profiles (full_name, age, gender, email, phone, address) 
-- VALUES ('Jane Doe', 24, 'Female', 'jane@example.com', '+1 (555) 000-0000', '123 Main St, New York, NY');
