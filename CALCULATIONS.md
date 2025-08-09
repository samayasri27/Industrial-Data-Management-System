# Production Pulse - Calculations Reference

This document provides a comprehensive reference for all calculations, formulas, and business logic implemented in the Production Pulse system.

## 📊 Overview

The Production Pulse system implements complex industrial calculations for distillery operations, including molasses tank calculations, fermenter analytics, production yields, material balance, and various derived metrics essential for production monitoring.

## 🏭 Molasses Tank Calculations

### Storage Tank Calculations

The system calculates molasses volumes using specific multipliers for different tank types:

#### Storage Tank 1 & 2
```
Storage Tank Calculation = Tank Reading × 3.142 × 1.40
```

**Example:**
- Tank Reading: 2.5 meters
- Calculation: 2.5 × 3.142 × 1.40 = 10.997 cubic meters

#### Day Tank Calculation
```
Day Tank Calculation = Tank Reading × 0.42
```

**Example:**
- Tank Reading: 1.8 meters
- Calculation: 1.8 × 0.42 = 0.756 cubic meters

#### Total Calculations
```
Storage Tanks Total = Storage Tank 1 Calc + Storage Tank 2 Calc
Overall Total = Storage Tanks Total + Day Tank Calc
```

### Database Implementation
```sql
-- Molasses tank calculation fields
molasses_storage_tank1_calc = tank1_value × 3.142 × 1.40
molasses_storage_tank2_calc = tank2_value × 3.142 × 1.40
molasses_day_tank_calc = day_tank_value × 0.42
molasses_storage_tanks_total = tank1_calc + tank2_calc
molasses_overall_total = storage_tanks_total + day_tank_calc
```

## 🧪 Fermenter Calculations

### Individual Fermenter Results
Each fermenter (F1-F6, PF1&2, PF3) uses the following calculation:

```
Fermenter Result = |Today's Reading - Previous Day's Reading| × 1.4 × 2600
```

**Parameters:**
- **1.4**: Conversion factor for fermenter capacity
- **2600**: Volume multiplier for standard fermenter size
- **Absolute value**: Ensures positive results regardless of reading direction

### Fermenter Total Calculation
```
Fermenter Total = Sum of all 8 fermenter results (first 6 digits only)
```

**Implementation:**
```typescript
const calculateFermenterTotal = () => {
  const fields = ["f1", "f2", "f3", "f4", "f5", "f6", "pf1And2", "pf3"];
  const total = fields.reduce((sum, field) => {
    const todayValue = formData.fermenterReadings?.[field] || 0;
    const prevValue = previousDayData?.[`fermenter_${field}`] || 0;
    const result = Math.abs((todayValue - prevValue) * 1.4 * 2600);
    return sum + result;
  }, 0);
  
  // Return only first 6 digits
  const totalStr = Math.floor(total).toString();
  return parseInt(totalStr.slice(0, 6)) || 0;
};
```

## 📈 Production Calculations

### Yield Calculation
The yield represents the efficiency of molasses conversion to alcohol products:

```
Yield = (ENA + IS + ETH) ÷ (BH MOL + CH MOL + SY MOL)
```

**Where:**
- **ENA**: Extra Neutral Alcohol production
- **IS**: Industrial Spirit production  
- **ETH**: Ethanol production (C-ETH, S-ETH, or B-ETH)
- **BH MOL**: B-Heavy Molasses consumed
- **CH MOL**: C-Heavy Molasses consumed
- **SY MOL**: Syrup Molasses consumed

### Wash Distillation Percentage
```
Wash Dist = ((ENA + IS + ETH) ÷ ALCOHOL) × 100
```

**Precision**: Result is rounded to 3 significant digits

**Example:**
- Total Production: 1250 liters
- Alcohol Content: 850 liters
- Wash Dist = (1250 ÷ 850) × 100 = 147.1%

## 🌊 Lagoon & Slop Calculations

### Difference Calculations
The system calculates absolute differences to ensure positive values:

```
Slop Difference = |Today's Slop Reading - Previous Day's Slop Reading|
Return Difference = |Today's Return Reading - Previous Day's Return Reading|
```

### Final Lagoon Result
```
Lagoon Slop Result = |Slop Difference - Return Difference| × 1.23
```

**The 1.23 multiplier** accounts for lagoon capacity and environmental factors.

**Example:**
- Slop Difference: 15.2
- Return Difference: 12.8
- Result = |15.2 - 12.8| × 1.23 = 2.4 × 1.23 = 2.952

## 🏭 Sugar Factory Balance

### Automatic Balance Calculation
```
Sugar Factory To Date = Previous Day's To Date + Today's On Date
Sugar Factory Balance = Base Value - To Date Value
```

**Default Base Value**: 9000 (configurable)

**Example:**
- Previous To Date: 2500
- Today's On Date: 150
- New To Date: 2500 + 150 = 2650
- Balance: 9000 - 2650 = 6350

## ⚡ Power Calculations

### In-House Consumption
```
In House Consumption = Power Generation + From Dist to Sugar + From Sugar to Dist + From KEB
```

**Auto-calculation**: Updates automatically when any power value changes

**Example:**
- Power Generation: 1200 kW
- From Dist to Sugar: 150 kW
- From Sugar to Dist: 75 kW
- From KEB: 200 kW
- Total In-House: 1200 + 150 + 75 + 200 = 1625 kW

## 📊 Production Summary Calculations

### Year-to-Date (YTD) Production
```
New YTD = Previous Day's YTD + Today's Production
```

Applied separately for each product type:
- **ENA YTD** = Previous ENA YTD + Today's ENA Production
- **IS YTD** = Previous IS YTD + Today's IS Production
- **C-ETH YTD** = Previous C-ETH YTD + Today's C-ETH Production (if ETH Type = "C-ETH")
- **S-ETH YTD** = Previous S-ETH YTD + Today's S-ETH Production (if ETH Type = "S-ETH")
- **B-ETH YTD** = Previous B-ETH YTD + Today's B-ETH Production (if ETH Type = "B-ETH")

### Stock Calculations
Stock levels are manually entered but validated against production and sales data.

## 🔋 Material Balance Calculations

### Coal, Bagasse, and BHY Balance
For each material type, the system maintains:

```
Closing Balance (CB) = Opening Balance (OB) + Received (REC) - Consumed (CONS)
```

### Auto-fill Logic
- **Opening Balance**: Automatically filled from previous day's Closing Balance
- **Received**: Defaults to 0 (manual entry)
- **Consumed**: Defaults to 0 (manual entry)
- **Closing Balance**: Auto-calculated using the formula above

### Plant Off Day Handling
During plant shutdown:
- **Received** = 0 (no material received)
- **Consumed** = 0 (no material consumed)
- **Closing Balance** = Opening Balance (no change)

## 🔄 Data Continuity & Plant Off Days

### Copy Previous Day Logic
When the plant is not operational, the system maintains calculation continuity by:

1. **Copying all tank levels and position readings** from the previous day
2. **Setting production values to zero** (ENA, IS, ETH, etc.)
3. **Setting material consumption to zero** (Coal, Bagasse, BHY)
4. **Maintaining material opening balances** equal to closing balances
5. **Preserving calculation chain** for subsequent operational days

### Plant Off Day Markers
```sql
plant_off = TRUE  -- Indicates copied data for calculation continuity
```

## 🎯 Precision & Rounding Rules

### Decimal Precision
- **Yield**: 3 decimal places (e.g., 1.234)
- **Wash Dist**: 3 significant digits (e.g., 147)
- **Tank Calculations**: 2 decimal places (e.g., 10.99)
- **Power Values**: 3 decimal places (e.g., 1625.000)

### Rounding Methods
- **Standard rounding**: Used for most calculations
- **Truncation**: Used for fermenter totals (first 6 digits only)
- **Absolute values**: Used for difference calculations to ensure positive results

## 🔧 Implementation Notes

### Debounced Calculations
To optimize performance, calculations are debounced with a 300ms delay:

```typescript
useEffect(() => {
  const timeoutId = setTimeout(() => {
    // Perform calculations
  }, 300);
  return () => clearTimeout(timeoutId);
}, [dependencies]);
```

### Memoized Values
Production values are memoized to prevent unnecessary recalculations:

```typescript
const productionValues = useMemo(() => ({
  ena: formData.productionDetails?.ena || 0,
  is: formData.productionDetails?.is || 0,
  ethValue: formData.productionDetails?.ethValue || 0,
  // ... other values
}), [dependencies]);
```

### Error Handling
- **Division by zero**: Returns 0 when denominator is 0
- **Invalid inputs**: Defaults to 0 for null/undefined values
- **Negative results**: Uses absolute values where appropriate

## 📋 Validation Rules

### Input Validation
- **Date format**: YYYY-MM-DD required
- **Numeric fields**: Must be valid numbers (decimals allowed)
- **ETH Type**: Must be one of "C-ETH", "S-ETH", "B-ETH"
- **Required fields**: Date and timestamp are mandatory

### Business Logic Validation
- **Material balance**: Closing balance cannot be negative
- **Production values**: Cannot exceed realistic operational limits
- **Tank levels**: Must be within physical tank capacity limits

## 🔍 Troubleshooting Common Issues

### Calculation Not Updating
1. Check if all required previous day data is available
2. Verify input values are valid numbers
3. Ensure debounce timeout has completed (wait 300ms)

### Incorrect Fermenter Totals
1. Verify previous day data exists for all fermenter fields
2. Check that field names match database column names
3. Ensure absolute value calculation is working correctly

### YTD Values Not Accumulating
1. Confirm previous day's YTD data is accessible
2. Check that production values are being entered correctly
3. Verify ETH type selection matches the intended product

## 📚 References

### Database Schema
- See `molasses_tank_calculations.sql` for tank calculation fields
- See `plant_off_migration.sql` for plant off day functionality
- See `archive_migration.sql` for soft delete features

### Code Implementation
- `useProductionCalculations.tsx`: Main calculation logic
- `ProductionEntryForm.tsx`: Form handling and UI integration
- `production.ts`: TypeScript type definitions

---

This calculations reference should be updated whenever new formulas are added or existing calculations are modified. Always test calculations thoroughly in a staging environment before deploying to production.