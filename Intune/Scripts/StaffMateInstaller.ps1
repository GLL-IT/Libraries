# Variables for StaffMate settings locations
$CreateStaffMateUserConfigFolders = "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings"
$StaffMateUserConfigFolders = "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings"

# Variables for checking security group files and copying settings
$folderPath = "$env:windir\System32\"
$BromleyFile = Join-Path $folderPath "Intune_Lib_Bromley_FoH_KC.txt"
$WandsworthFile = Join-Path $folderPath "Intune_Lib_Wandsworth_FoH_KC.txt"
$GreenwichFile = Join-Path $folderPath "Intune_Lib_Greenwich_FoH_KC.txt"
$StaffMateSettings = "C:\ProgramData\Lyngsoe Systems\StaffMate"
$StaffMateServiceSettings = "C:\ProgramData\Lyngsoe Systems\StaffMateService"

# Variables for MasterControllerConnectionSettings.xml location
$MasterControllerConnectionSettingsLocation = "C:\ProgramData\Lyngsoe Systems\StaffMate"

# Get the path of the current script
$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path

Start-Process -FilePath "StaffMateSetup.msi" -ArgumentList "/qn" -Wait

New-Item -Path $CreateStaffMateUserConfigFolders -ItemType Directory -Force
Copy-Item "$ScriptPath\Settings\*" -Recurse -Destination $StaffMateUserConfigFolders -Force

Copy-Item "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings\MasterControllerConnectionSettings.xml" -Destination (Join-Path $MasterControllerConnectionSettingsLocation "MasterControllerConnectionSettings.xml") -Force

if (Test-Path $BromleyFile) {
    Write-Host "Intune_Lib_Bromley_FoH_KC.txt found. Copy Bromley StaffMate settings files..."
    Copy-Item "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings\Bromley\StaffMateStandAloneSettings.xml" -Destination (Join-Path $StaffMateSettings "StaffMateStandAloneSettings.xml") -Force
    Copy-Item "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings\Bromley\StaffMateServiceStandAloneSettings.xml" -Destination (Join-Path $StaffMateServiceSettings "StaffMateServiceStandAloneSettings.xml") -Force
}
elseif (Test-Path $WandsworthFile) {
    Write-Host "Intune_Lib_Wandsworth_FoH_KC.txt found. Copy Wandsworth StaffMate settings files..."
    Copy-Item "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings\Wandsworth\StaffMateStandAloneSettings.xml" -Destination (Join-Path $StaffMateSettings "StaffMateStandAloneSettings.xml") -Force
    Copy-Item "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings\Wandsworth\StaffMateServiceStandAloneSettings.xml" -Destination (Join-Path $StaffMateServiceSettings "StaffMateServiceStandAloneSettings.xml") -Force
}
elseif (Test-Path $GreenwichFile) {
    Write-Host "Intune_Lib_Greenwich_FoH_KC.txt found. Copy Greenwich StaffMate settings files..."
    Copy-Item "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings\Greenwich\StaffMateStandAloneSettings.xml" -Destination (Join-Path $StaffMateSettings "StaffMateStandAloneSettings.xml") -Force
    Copy-Item "C:\Program Files (x86)\Lyngsoe Systems\StaffMate\Settings\Greenwich\StaffMateServiceStandAloneSettings.xml" -Destination (Join-Path $StaffMateServiceSettings "StaffMateServiceStandAloneSettings.xml") -Force
}
else {
    Write-Host "No file found. Settings did not copy"
}

Start-Service -Name "Lyngsoe Staff Mate Service"