-- Add recycle bin functionality fields to production_entries table
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS deleted_at timestamptz,
ADD COLUMN IF NOT EXISTS is_deleted boolean DEFAULT false,
ADD COLUMN IF NOT EXISTS original_date text;

-- Add index for faster queries on deleted entries
CREATE INDEX IF NOT EXISTS idx_production_entries_deleted 
ON production_entries(user_id, is_deleted, deleted_at) 
WHERE is_deleted = true;

-- Add index for faster queries on original_date for restore functionality
CREATE INDEX IF NOT EXISTS idx_production_entries_original_date 
ON production_entries(user_id, original_date) 
WHERE original_date IS NOT NULL;
