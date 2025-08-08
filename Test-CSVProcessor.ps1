Write-Host "Testing CSV-DataProcessor.ps1 with sample inputs..." -ForegroundColor Green
Write-Host ""

Write-Host "Test 1: sample1.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: 1,1.5,2,3,4,6,7"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample1.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 2: sample1.txt numeric descending" -ForegroundColor Yellow
Write-Host "Expected: 7,6,4,3,2,1.5,1"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample1.txt" "numeric" "descending"
Write-Host ""

Write-Host "Test 3: sample2.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: 11,12,15,21,10000000000"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample2.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 4: sample2.txt alpha ascending" -ForegroundColor Yellow
Write-Host "Expected: '50','a',b,'c'"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample2.txt" "alpha" "ascending"
Write-Host ""

Write-Host "Test 5: sample2.txt both ascending" -ForegroundColor Yellow
Write-Host "Expected: 11,12,15,21,10000000000,'50','a',b,'c'"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample2.txt" "both" "ascending"
Write-Host ""

Write-Host "Test 6: sample3.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: -10,-5.5,-2.7,-0.001,0,3.14,100"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample3.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 7: sample3.txt numeric descending" -ForegroundColor Yellow
Write-Host "Expected: 100,3.14,0,-0.001,-2.7,-5.5,-10"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample3.txt" "numeric" "descending"
Write-Host ""

Write-Host "Test 8: sample4.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: 0,3.14,42,999,1000000"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample4.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 9: sample4.txt alpha ascending" -ForegroundColor Yellow
Write-Host "Expected: 'final','hello','test','world','zero'"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample4.txt" "alpha" "ascending"
Write-Host ""

Write-Host "Test 10: sample4.txt both ascending" -ForegroundColor Yellow
Write-Host "Expected: 0,3.14,42,999,1000000,'final','hello','test','world','zero'"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample4.txt" "both" "ascending"
Write-Host ""

Write-Host "Test 11: sample5.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: 123,456"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample5.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 12: sample6.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: -1000,-100,-1,-0.5,0,0.5,1,100,1000"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample6.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 13: sample7.txt alpha ascending" -ForegroundColor Yellow
Write-Host "Expected: '','a','b','c','end','middle','start','x','y','z'"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample7.txt" "alpha" "ascending"
Write-Host ""

Write-Host "Test 14: sample8.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: 42"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample8.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 15: sample8.txt alpha ascending" -ForegroundColor Yellow
Write-Host "Expected: "
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample8.txt" "alpha" "ascending"
Write-Host ""

Write-Host "Test 16: sample9.txt numeric ascending" -ForegroundColor Yellow
Write-Host "Expected: 0.00001,0.05,3.14159,2500,12300000000,1000000000000000"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample9.txt" "numeric" "ascending"
Write-Host ""

Write-Host "Test 17: sample9.txt numeric descending" -ForegroundColor Yellow
Write-Host "Expected: 1000000000000000,12300000000,2500,3.14159,0.05,0.00001"
Write-Host "Actual:   " -NoNewline
pwsh -ExecutionPolicy Bypass -File CSV-DataProcessor.ps1 "sample9.txt" "numeric" "descending"
Write-Host ""