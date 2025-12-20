<#
    (This is a work in progress)
    A script that will report to the user their System's Health and Statuses including Hardware and Network
#>

# VARIABLES
$CPU = Get-WmiObject -Class Win32_Processor | Measure-Object -Property LoadPercentage -Average

# OUTPUT
Write-Host "CPU Utilization: {0}%" -f $CPU.Average