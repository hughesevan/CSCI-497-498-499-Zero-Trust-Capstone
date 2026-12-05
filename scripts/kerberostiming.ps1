$iterations = 20
$threshold = 3000
$results = @()

for ($i = 1; $i -le $iterations; $i++) {

    klist purge | Out-Null

    $duration = Measure-Command {
        klist get krbtgt/hts.test | Out-Null
        $success = $LASTEXITCODE -eq 0
    }

    $milliseconds = [math]::Round($duration.TotalMilliseconds, 2)

    $results += [PSCustomObject]@{
        Test = $i
        TimeMS = $milliseconds
        Result = if ($success -and $milliseconds -lt $threshold) {
            "PASS"
        } else {
            "FAIL"
        }
    }
}

$results | Format-Table -AutoSize

$passed = @($results | Where-Object {
    $_.Result -eq "PASS"
}).Count

Write-Host "Passed: $passed/$iterations"
Write-Host "Success Rate: $(($passed / $iterations) * 100)%"
