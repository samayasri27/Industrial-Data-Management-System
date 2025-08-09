-- Add new fermenter fields only (PF1-PF3, F-1 to F-6)
-- These are simple input fields that store values without calculations

ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS new_pf1 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_pf2 numeric DEFAULT 0, 
ADD COLUMN IF NOT EXISTS new_pf3 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f1 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f2 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f3 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f4 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f5 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f6 numeric DEFAULT 0;

-- Initialize all new fields with 0 for existing records
UPDATE production_entries SET 
  new_pf1 = COALESCE(new_pf1, 0),
  new_pf2 = COALESCE(new_pf2, 0),
  new_pf3 = COALESCE(new_pf3, 0),
  new_f1 = COALESCE(new_f1, 0),
  new_f2 = COALESCE(new_f2, 0),
  new_f3 = COALESCE(new_f3, 0),
  new_f4 = COALESCE(new_f4, 0),
  new_f5 = COALESCE(new_f5, 0),
  new_f6 = COALESCE(new_f6, 0)
WHERE new_pf1 IS NULL OR new_pf2 IS NULL OR new_pf3 IS NULL 
   OR new_f1 IS NULL OR new_f2 IS NULL OR new_f3 IS NULL 
   OR new_f4 IS NULL OR new_f5 IS NULL OR new_f6 IS NULL;

-- Add helpful comments
COMMENT ON COLUMN production_entries.new_pf1 IS 'PF1 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_pf2 IS 'PF2 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_pf3 IS 'PF3 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f1 IS 'F-1 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f2 IS 'F-2 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f3 IS 'F-3 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f4 IS 'F-4 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f5 IS 'F-5 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f6 IS 'F-6 fermenter field (simple input value)';
