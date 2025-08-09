-- Add 10 new fermenter fields before position levels section
-- These fields will be used in the fermenter readings calculation

-- Add the new fermenter fields for readings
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

-- Add corresponding result fields for calculations (prev day - today difference)
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS new_pf1_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_pf2_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_pf3_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f1_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f2_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f3_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f4_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f5_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS new_f6_result numeric DEFAULT 0;

-- Add total fermenter readings box calculation (sum of all fermenter differences)
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS total_fermenter_readings_box numeric DEFAULT 0;

-- Initialize all new fields with 0
UPDATE production_entries SET 
  new_pf1 = COALESCE(new_pf1, 0),
  new_pf2 = COALESCE(new_pf2, 0),
  new_pf3 = COALESCE(new_pf3, 0),
  new_f1 = COALESCE(new_f1, 0),
  new_f2 = COALESCE(new_f2, 0),
  new_f3 = COALESCE(new_f3, 0),
  new_f4 = COALESCE(new_f4, 0),
  new_f5 = COALESCE(new_f5, 0),
  new_f6 = COALESCE(new_f6, 0),
  new_pf1_result = COALESCE(new_pf1_result, 0),
  new_pf2_result = COALESCE(new_pf2_result, 0),
  new_pf3_result = COALESCE(new_pf3_result, 0),
  new_f1_result = COALESCE(new_f1_result, 0),
  new_f2_result = COALESCE(new_f2_result, 0),
  new_f3_result = COALESCE(new_f3_result, 0),
  new_f4_result = COALESCE(new_f4_result, 0),
  new_f5_result = COALESCE(new_f5_result, 0),
  new_f6_result = COALESCE(new_f6_result, 0),
  total_fermenter_readings_box = COALESCE(total_fermenter_readings_box, 0)
WHERE new_pf1 IS NULL OR new_pf2 IS NULL OR new_pf3 IS NULL 
   OR new_f1 IS NULL OR new_f2 IS NULL OR new_f3 IS NULL 
   OR new_f4 IS NULL OR new_f5 IS NULL OR new_f6 IS NULL
   OR total_fermenter_readings_box IS NULL;

-- Add comment explaining the new fields
COMMENT ON COLUMN production_entries.new_pf1 IS 'New PF1 fermenter reading field';
COMMENT ON COLUMN production_entries.new_pf2 IS 'New PF2 fermenter reading field';
COMMENT ON COLUMN production_entries.new_pf3 IS 'New PF3 fermenter reading field';
COMMENT ON COLUMN production_entries.new_f1 IS 'New F-1 fermenter reading field';
COMMENT ON COLUMN production_entries.new_f2 IS 'New F-2 fermenter reading field';
COMMENT ON COLUMN production_entries.new_f3 IS 'New F-3 fermenter reading field';
COMMENT ON COLUMN production_entries.new_f4 IS 'New F-4 fermenter reading field';
COMMENT ON COLUMN production_entries.new_f5 IS 'New F-5 fermenter reading field';
COMMENT ON COLUMN production_entries.new_f6 IS 'New F-6 fermenter reading field';
COMMENT ON COLUMN production_entries.total_fermenter_readings_box IS 'Total sum of all fermenter readings differences';
