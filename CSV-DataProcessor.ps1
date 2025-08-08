param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$FilePath,
    
    [Parameter(Mandatory=$true, Position=1)]
    [ValidateSet("alpha", "numeric", "both")]
    [string]$ValueType,
    
    [Parameter(Mandatory=$true, Position=2)]
    [ValidateSet("ascending", "descending")]
    [string]$SortOrder
)

#trims the value of any whitespace, quotes, or newlines
function CleanValue {
    param([string]$value)
    return $value.Trim("'`"`t`n`r ").Trim()
}

function IsNumeric {
    param([string]$value)
    
    $clean = CleanValue $value
    
    # Quoted strings aren't numeric ex: 'dax patel' should not be numeric
    if ($value -match "^'.*'$" -or $value -match '^".*"$') {
        return $false
    }
    
    # Empty strings aren't numeric ex: '' should not be numeric
    if ([string]::IsNullOrWhiteSpace($clean)) {
        return $false
    }
    
    # Try to parse as number
    $result = $null
    return [double]::TryParse($clean, [ref]$result)
}

function GetNumber {
    param([string]$value)
    $clean = CleanValue $value
    return [double]::Parse($clean)
}

function FormatNumber {
    param([string]$value)
    
    $num = GetNumber $value
    $clean = CleanValue $value
    
    # If the original input was scientific notation, always show full decimal
    if ($clean -match '^(?i)-?[0-9]+(\.[0-9]+)?e[+-]?[0-9]+$') {
        # Use a more reasonable precision to match expected output
        $formatted = $num.ToString("F10").TrimEnd('0').TrimEnd('.')
        return $formatted
    }
    
    return $clean
}

# Check if file exists
if (-not (Test-Path $FilePath)) {
    Write-Error "File not found: $FilePath"
    exit 1
}

try {
    # Read and parse the file
    $content = Get-Content $FilePath -Raw
    $content = $content.Trim('" ')
    
    $values = $content.Split(',') | ForEach-Object { $_.Trim() }
    $values = $values | ForEach-Object { $_.Trim('"') }

    
    # Separate numbers and text
    $numbers = @()
    $text = @()
    
    foreach ($val in $values) {
        if (IsNumeric $val) {
            $numbers += $val
        } else {
            $text += $val
        }
    }
    
    # Sort numbers
    if ($numbers.Count -gt 0) {
        if ($SortOrder -eq "ascending") {
            $numbers = $numbers | Sort-Object { GetNumber $_ }
        } else {
            $numbers = $numbers | Sort-Object { GetNumber $_ } -Descending
        }
        
        $numbers = $numbers | ForEach-Object { FormatNumber $_ }
    }
    
    # Sort text
    if ($text.Count -gt 0) {
        if ($SortOrder -eq "ascending") {
            $text = $text | Sort-Object { $_.Trim("'`"`t`n`r ").Trim() }
        } else {
            $text = $text | Sort-Object { $_.Trim("'`"`t`n`r ").Trim() } -Descending
        }
    }
    
    # Build output
    $output = if ($ValueType -eq 'numeric') {
        $numbers
    } elseif ($ValueType -eq 'alpha') {
        $text
    } else {
        $numbers + $text
    }
    
    Write-Output ($output -join ",")
    
}
catch {
    Write-Error "Error processing file: $($_.Exception.Message)"
    exit 1
} 