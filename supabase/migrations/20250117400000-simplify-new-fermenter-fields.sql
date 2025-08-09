-- Remove calculation result columns for new fermenter fields since they're just simple input fields
-- Keep only the input value columns

-- Drop the calculation result columns that are no longer needed
ALTER TABLE production_entries 
DROP COLUMN IF EXISTS new_pf1_result,
DROP COLUMN IF EXISTS new_pf2_result,
DROP COLUMN IF EXISTS new_pf3_result,
DROP COLUMN IF EXISTS new_f1_result,
DROP COLUMN IF EXISTS new_f2_result,
DROP COLUMN IF EXISTS new_f3_result,
DROP COLUMN IF EXISTS new_f4_result,
DROP COLUMN IF EXISTS new_f5_result,
DROP COLUMN IF EXISTS new_f6_result,
DROP COLUMN IF EXISTS total_fermenter_readings_box;

-- Update comments to clarify these are simple input fields
COMMENT ON COLUMN production_entries.new_pf1 IS 'PF1 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_pf2 IS 'PF2 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_pf3 IS 'PF3 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f1 IS 'F-1 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f2 IS 'F-2 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f3 IS 'F-3 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f4 IS 'F-4 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f5 IS 'F-5 fermenter field (simple input value)';
COMMENT ON COLUMN production_entries.new_f6 IS 'F-6 fermenter field (simple input value)';
