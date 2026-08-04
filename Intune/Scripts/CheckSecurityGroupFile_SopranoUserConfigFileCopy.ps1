# File to check
$folderPath = "$env:windir\System32\"

$BromleyFile = Join-Path $folderPath "Intune_Lib_Bromley_FoH_KC.txt"
$LincsFile = Join-Path $folderPath "Intune_Lib_Lincs_FoH_KC.txt"
$WandsworthFile = Join-Path $folderPath "Intune_Lib_Wandsworth_FoH_KC.txt"
$GreenwichFile = Join-Path $folderPath "Intune_Lib_Greenwich_FoH_KC.txt"

$TargetFolder = "$env:LOCALAPPDATA\Capita\Capita.Libraries.Soprano._Url_f53blxsr0nxl55axts12gfdgtgtyg0eo\1.5.2.0"

New-Item -Path "$env:LOCALAPPDATA\Capita\Capita.Libraries.Soprano._Url_f53blxsr0nxl55axts12gfdgtgtyg0eo\1.5.2.0" -ItemType "Directory" -Force

if (Test-Path $BromleyFile) {
    Write-Host "Intune_Lib_Bromley_FoH_KC.txt found. Running command..."
    Copy-Item "C:\Program Files (x86)\ESS\Soprano\UserConfigs\Bromley\user.config" -Destination (Join-Path $TargetFolder "user.config") -Force
}
elseif (Test-Path $LincsFile) {
    Write-Host "Intune_Lib_Lincs_FoH_KC.txt found. Running command...."
        Copy-Item "C:\Program Files (x86)\ESS\Soprano\UserConfigs\Lincs\user.config" -Destination (Join-Path $TargetFolder "user.config") -Force
}
elseif (Test-Path $WandsworthFile) {
    Write-Host "Intune_Lib_Wandsworth_FoH_KC.txt found. Running command...."
    Copy-Item "C:\Program Files (x86)\ESS\Soprano\UserConfigs\Wandsworth\user.config" -Destination (Join-Path $TargetFolder "user.config") -Force
}
elseif (Test-Path $GreenwichFile) {
    Write-Host "Intune_Lib_Greenwich_FoH_KC.txt found. Running command...."
    Copy-Item "C:\Program Files (x86)\ESS\Soprano\UserConfigs\Greenwich\user.config" -Destination (Join-Path $TargetFolder "user.config") -Force
}
else {
    Write-Host "No files found. No commands executed."
}