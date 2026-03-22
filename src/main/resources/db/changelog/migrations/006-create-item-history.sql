--liquibase formatted sql

--changeset sharecart:006-create-item-history
--comment: Create item_history table with foreign key to users
CREATE TABLE item_history (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    item_name VARCHAR(255),
    category VARCHAR(100),
    last_used_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
