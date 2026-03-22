--liquibase formatted sql

--changeset sharecart:007-create-indexes
--comment: Create performance indexes for foreign key lookups and common access paths
CREATE INDEX idx_shopping_lists_owner_id ON shopping_lists(owner_id);
CREATE INDEX idx_list_members_list_id ON list_members(list_id);
CREATE INDEX idx_list_members_user_id ON list_members(user_id);
CREATE INDEX idx_items_list_id ON items(list_id);
CREATE INDEX idx_items_created_by ON items(created_by);
CREATE INDEX idx_item_history_user_id ON item_history(user_id);
CREATE INDEX idx_item_history_last_used_at ON item_history(last_used_at);
