-- Comprehensive database schema fix - Add all missing fields and ensure proper data storage

-- First, let's add any missing core data fields
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS cartridge numeric DEFAULT 0;

-- WTP & Totalisers (ensure all fields exist)
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS raw_water_tank2 numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS dm_water_tank2 numeric DEFAULT 0;

-- Wash and Brix fields (ensure they exist)
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS spent_wash_brix_from_plant numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS conc_sp_wash_brix numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS from_swst_to_evapn_feed numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS feed_rate numeric DEFAULT 0;

-- Lagoon and Slop fields
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS lagoon_level_at_5am numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS slop_reading numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS return_reading numeric DEFAULT 0;

-- Individual Sales fields (separate from production summary)
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS sales_ena numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS sales_c_eth numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS sales_is numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS sales_s_eth numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS sales_b_eth numeric DEFAULT 0;

-- All Calculation Result Fields
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS fermenter_f1_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_f2_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_f3_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_f4_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_f5_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_f6_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_pf1_and_2_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_pf3_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS fermenter_total numeric DEFAULT 0;

-- Wash Feed Tracking Results
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS ferm_wash_near_phe_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS sp_wash_out_to_lagoon_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS csw_to_boiler_result numeric DEFAULT 0;

-- Molasses Batch Calculation Results
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS molasses_batch_diff numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS molasses_totaliser_diff numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS molasses_final_result numeric DEFAULT 0;

-- Lagoon & Slop Calculation Results
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS slop_reading_result numeric DEFAULT 0,
ADD COLUMN IF NOT EXISTS return_reading_result numeric DEFAULT 0;

-- Position Levels Final Output
ALTER TABLE production_entries 
ADD COLUMN IF NOT EXISTS position_levels_final_output numeric DEFAULT 0;

-- Ensure all existing fields have proper defaults and types
UPDATE production_entries SET 
  cartridge = COALESCE(cartridge, 0),
  fermenter_total = COALESCE(fermenter_total, 0),
  position_levels_final_output = COALESCE(position_levels_final_output, 0)
WHERE cartridge IS NULL OR fermenter_total IS NULL OR position_levels_final_output IS NULL;

-- Create index for better performance on date queries
CREATE INDEX IF NOT EXISTS idx_production_entries_user_date ON production_entries(user_id, date);
CREATE INDEX IF NOT EXISTS idx_production_entries_created_at ON production_entries(created_at);

-- Add helpful comment
COMMENT ON TABLE production_entries IS 'Comprehensive production data with all calculation results and input fields';
