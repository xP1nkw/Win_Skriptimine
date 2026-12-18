$count = 0

do {
    $notepad = Get-Process -Name "notepad" -ErrorAction SilentlyContinue
    if ($notepad) {
        Write-Host "Notepad is running"
        $count++
        Start-Sleep -Seconds 1
    }
} until (-not $notepad)

$count