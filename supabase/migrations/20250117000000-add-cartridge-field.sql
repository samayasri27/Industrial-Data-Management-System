-- Add missing cartridge field to production_entries table
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS cartridge numeric DEFAULT 0;

-- Add missing lagoon and slop calculation result fields
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS slop_reading_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS return_reading_result numeric DEFAULT 0;

-- Add fermenter total calculation result
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS fermenter_total numeric DEFAULT 0;
