# Minitab Pre-Interview Assignment - PowerShell Script

## Overview
This PowerShell script reads comma-separated values from a file and sorts them based on user-specified criteria.

## Script: CSV-DataProcessor.ps1

### Parameters
1. **FilePath** (string, mandatory): Path to the CSV file on disk
2. **ValueType** (string, mandatory): Type of values to sort
   - Valid values: "alpha", "numeric", "both"
3. **SortOrder** (string, mandatory): Sort order
   - Valid values: "ascending", "descending"

### Usage
```powershell
.\CSV-DataProcessor.ps1 "sample1.txt" "numeric" "ascending"
.\CSV-DataProcessor.ps1 "sample2.txt" "alpha" "descending"
.\CSV-DataProcessor.ps1 "sample2.txt" "both" "ascending"
```


### Implementation Details
- Uses PowerShell parameter validation for input validation
- Implements custom functions for numeric detection and formatting
- Handles scientific notation by converting to full decimal representation
- Preserves original formatting for non-scientific notation numbers
- Sorts alphabetic values by their trimmed content (ignoring quotes)
- Combines numeric and alphabetic results when "both" is specified

### Testing
Run the test script to verify all expected outputs:
```powershell
.\Test-CSVProcessor.ps1
```

## Files
- `CSV-DataProcessor.ps1` - Main PowerShell script
- `sample[1-8].txt` - Text file with numeric values (CSV)
- `Test-CSVProcessor.ps1` - Test script to verify all expected outputs
- `README.md` - This documentation file
