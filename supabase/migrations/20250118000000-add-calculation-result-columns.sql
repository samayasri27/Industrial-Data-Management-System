-- Add new calculation result columns for the modified logic

-- WTP totalisers calculation results (prev day - today value, positive only)
ALTER TABLE production_entries ADD COLUMN IF NOT EXISTS evap_feed_totaliser_result NUMERIC DEFAULT 0;
ALTER TABLE production_entries ADD COLUMN IF NOT EXISTS pctp_inlet_totaliser_result NUMERIC DEFAULT 0;
ALTER TABLE production_entries ADD COLUMN IF NOT EXISTS wtp_raw_water_totaliser_result NUMERIC DEFAULT 0;

-- RS Feed Tank Dip calculation result (value * 151)
ALTER TABLE production_entries ADD COLUMN IF NOT EXISTS rs_feed_tank_dip_result NUMERIC DEFAULT 0;

-- Lagoon and slop final result with 1.23 multiplier
ALTER TABLE production_entries ADD COLUMN IF NOT EXISTS lagoon_slop_final_result NUMERIC DEFAULT 0;

-- Total fermenter readings (first 6 digits only)
ALTER TABLE production_entries ADD COLUMN IF NOT EXISTS total_fermenter_readings NUMERIC DEFAULT 0;

-- Add comments for clarity
COMMENT ON COLUMN production_entries.evap_feed_totaliser_result IS 'Calculated as |previous_day - today| for evap feed totaliser';
COMMENT ON COLUMN production_entries.pctp_inlet_totaliser_result IS 'Calculated as |previous_day - today| for PCTP inlet totaliser';
COMMENT ON COLUMN production_entries.wtp_raw_water_totaliser_result IS 'Calculated as |previous_day - today| for WTP raw water totaliser';
COMMENT ON COLUMN production_entries.rs_feed_tank_dip_result IS 'Calculated as rs_feed_tank_dip * 151';
COMMENT ON COLUMN production_entries.lagoon_slop_final_result IS 'Calculated as |slop_diff - return_diff| * 1.23';
COMMENT ON COLUMN production_entries.total_fermenter_readings IS 'Total of all fermenter calculations, stored as first 6 digits only';
