$csvPath = "C:\Temp\students.csv"
$outPath = "C:\Temp\students_school.csv"

New-Item -ItemType Directory -Path (Split-Path $csvPath) -Force | Out-Null

@"
Name,Age
John,8
Joe,12
Mary,7
Tom,15
Lily,16
Emily,9
"@ | Set-Content -Path $csvPath

$students = Import-Csv -Path $csvPath

$result = foreach ($student in $students) {
    $age = [int]$student.Age
    $school = if ($age -ge 4 -and $age -le 10) {
        "Junior"
    }
    elseif ($age -ge 11 -and $age -le 17) {
        "Senior"
    }
    else {
        "Other"
    }

    [PSCustomObject]@{
        Name   = $student.Name
        School = $school
    }
}

$result
$result | Export-Csv -Path $outPath -NoTypeInformation