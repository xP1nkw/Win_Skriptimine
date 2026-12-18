$groups = @("Red", "Green", "Yellow", "Blue")
$result = for ($i = 1; $i -le 20; $i++) {
    [PSCustomObject]@{
        RollNumber = $i
        Group      = Get-Random -InputObject $groups
    }
}

$result
