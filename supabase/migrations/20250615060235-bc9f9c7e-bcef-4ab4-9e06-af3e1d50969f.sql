
-- Add columns to store fermenter calculation results
ALTER TABLE production_entries 
ADD COLUMN fermenter_f1_result numeric DEFAULT 0,
ADD COLUMN fermenter_f2_result numeric DEFAULT 0,
ADD COLUMN fermenter_f3_result numeric DEFAULT 0,
ADD COLUMN fermenter_f4_result numeric DEFAULT 0,
ADD COLUMN fermenter_f5_result numeric DEFAULT 0,
ADD COLUMN fermenter_f6_result numeric DEFAULT 0,
ADD COLUMN fermenter_pf1_and_2_result numeric DEFAULT 0,
ADD COLUMN fermenter_pf3_result numeric DEFAULT 0;

-- Add columns to store wash feed tracking calculation results
ALTER TABLE production_entries 
ADD COLUMN ferm_wash_near_phe_result numeric DEFAULT 0,
ADD COLUMN sp_wash_out_to_lagoon_result numeric DEFAULT 0,
ADD COLUMN csw_to_boiler_result numeric DEFAULT 0;

-- Add columns to store molasses batch calculation results
ALTER TABLE production_entries 
ADD COLUMN molasses_batch_diff numeric DEFAULT 0,
ADD COLUMN molasses_totaliser_diff numeric DEFAULT 0,
ADD COLUMN molasses_final_result numeric DEFAULT 0;

-- Add column to store position levels final output
ALTER TABLE production_entries 
ADD COLUMN position_levels_final_output numeric DEFAULT 0;
