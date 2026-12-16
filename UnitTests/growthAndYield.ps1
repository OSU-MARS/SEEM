# This script illustrates cmdlet use. Paths need to be changed to files available for the area of interest.
$buildDirectory = ([System.IO.Path]::Combine($env:USERPROFILE, "PhD\\SEEM\\UnitTests\\bin\\x64\\Debug\\net10.0-windows10.0.19041.0"))
#$buildDirectory = ([System.IO.Path]::Combine($env:USERPROFILE, "PhD\\SEEM\\UnitTests\\bin\\x64\\Release\\net10.0-windows10.0.19041.0"))
Import-Module -Name ([System.IO.Path]::Combine($buildDirectory, "Seem.dll"))

$dataPath = "D:\Elliott\trees\Organon"
Set-Location -Path $dataPath
$financial = Get-FinancialScenarios -Xlsx "$dataPath\financial scenarios.xlsx" -XlsxSheet "parameterization"

# no management baseline stand trajectories from fixed-wing LiDAR inventory
# Reads the wall to wall .feather tree list and stands from the sheets in the .xlsx.
$stands = Get-Stands -Model "OrganonSwo" -File "$dataPath\ESRF LiDAR trees 2026-08-10.feather" -StandsFile "$dataPath\Elliott Organon cruise records 2015-16 v2.xlsx"

# no management baseline stand trajectories from traditional ground inventory
# Reads the cruise trees and stands sheets in the .xlsx. These are the default sheet names.
$stands = Get-Stands -Model "OrganonSwo" -File "$dataPath\Elliott Organon cruise records 2015-16 v2.xlsx"
$simulationTime = Measure-Command { $standTrajectories = Get-StandTrajectories -Stands $stands -Years 100 }
