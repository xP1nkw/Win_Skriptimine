$daysWorked   = @{ John = 12; Joe = 20; Mary = 18 }
$salaryPerDay = @{ John = 100; Joe = 120; Mary = 150 }

$result = foreach ($name in $daysWorked.Keys) {
    [PSCustomObject]@{
        Name   = $name
        Salary = $daysWorked[$name] * $salaryPerDay[$name]
    }
}

$result | Sort-Object Name
