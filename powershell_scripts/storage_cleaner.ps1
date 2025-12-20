<#
    Script that will clear out unnecessary files in the help of clearing up storage space on your device.
    I personally use this but I will try to include items that may be helpful for other users of this script.
#>

# This line is so that errors are ignored so you can just sit back and relax while your system is clearing up :3
$ErrorActionPreference='silentlycontinue'

# Unnecessary Windows Files
Remove-Item -Force -Recuse -Path "C:\Windows\Temp\*"
Remove-Item -Force -Recurse -Path "C:\Windows\Logs\*"
Remove-Item -Force -Recurse -Path "C:\ProgramData\Microsoft\Windows\WER\ReportArchive\*"
Remove-Item -Force -Recurse -Path "C:\ProgramData\Microsoft\Windows\WER\ReportQueue\*"
Remove-Item -Force -Recurse -Path "$USER\OneDrive\Pictures\Screenshots\*"
Remove-Item -Force -Recurse -Path "$USER\AppData\Local\Temp\*"


# FireFox Cache
$firefoxProfile = Get-ChildItem "$env:APPDATA\Mozilla\Firefox\Profiles" -Directory | Where-Object {$_.Name -match '.+\.default-release$'}
Remove-Item -Force -Recurse -Path "$env:APPDATA\Mozilla\Firefox\Profiles\$firefoxProfile\cache2\entries\*"
Remove-Item -Force -Recurse -Path "$env:APPDATA\Mozilla\Firefox\Profiles\$firefoxProfile\startupCache\*"

# Google Chrome Cache
Remove-Item -Force -Recurse -Path "$env:APPDATA\Google\Chrome\User Data\DEFAULT\Cache\*"

# Microsoft Edge Cache
Remove-Item -Force -Recurse -Path "$env:APPDATA\Microsoft\Edge\User Data\Default\Cache\*"

Clear-RecycleBin -Force