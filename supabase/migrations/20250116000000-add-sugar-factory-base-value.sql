-- Add column to store sugar factory base value (configurable value for balance calculation)
ALTER TABLE production_entries 
ADD COLUMN sugar_factory_base_value numeric DEFAULT 9000;
