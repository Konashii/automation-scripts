<#
    Script that will clear out unnecessary files in the help of clearing up storage space on your device.
    I personally use this but I will try to include items that may be helpful for other users of this script.
#>

# This line is so that errors are ignored so you can just sit back and relax while your system is clearing up :3
$ErrorActionPreference='silentlycontinue'
$USER = $env:USERPROFILE

Remove-Item -Force -Recurse -Path "$USER\OneDrive\Pictures\Screenshots\*"
Remove-Item -Force -Recurse -Path "$USER\AppData\Local\Temp\*"
Remove-Item -Force -Recurse -Path "$USER\AppData\Local\Mozilla\Firefox\Profiles\b5nl7bmj.default-release\cache2\entries\*"
Remove-Item -Force -Recurse -Path "C:\Windows\Logs\*"

Clear-RecycleBin -Force