# Variables for Soprano installation and configuration
$CreateSopranoScriptsFolder = "C:\Program Files (x86)\ESS\Soprano\Scripts\"
$SopranoScriptsFolder = "C:\Program Files (x86)\ESS\Soprano\Scripts\"
$CreateSopranoUserConfigFolder = "C:\Program Files (x86)\ESS\Soprano\UserConfigs\"
$SopranoUserConfigFolder = "C:\Program Files (x86)\ESS\Soprano\UserConfigs\"

# Variables for scheduled task
$TaskName = "Check Security Group File & Copy Soprano User Config"
$SLogonScriptPath = "C:\Program Files (x86)\ESS\Soprano\Scripts\CheckSecurityGroupFile_SopranoUserConfigFileCopy.ps1"
$Action = New-ScheduledTaskAction -Execute "conhost.exe" -Argument "--headless C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -noninteractive -NoProfile -executionPolicy bypass -File `"$SLogonScriptPath`""
$Trigger = New-ScheduledTaskTrigger -AtLogOn
$Principal = New-ScheduledTaskPrincipal -GroupID S-1-5-32-545 -RunLevel Highest

# Get the path of the current script
$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path

# Install Soprano Wrapper V1.5.2
Start-Process -Wait -FilePath "SopranoReleaseBuild_1.5.2.exe" -ArgumentList "/S /v/qn" -PassThru

# Create Soprano Scripts folder and copy scripts from the source folder to the destination folder
New-Item -Path $CreateSopranoScriptsFolder -ItemType Directory -Force
Copy-Item "$ScriptPath\Scripts\*"-Destination $SopranoScriptsFolder -Force

# Create Soprano UserConfigs folder and copy user.config files from the source folder to the destination folder
New-Item -Path $CreateSopranoUserConfigFolder -ItemType Directory -Force
Copy-Item "$ScriptPath\UserConfigs\*" -Recurse -Destination $SopranoUserConfigFolder -Force

# Create a scheduled task to run the CheckSecurityGroupFile_SopranoUserConfigFileCopy.ps1 script at logon
Register-ScheduledTask -TaskName $TaskName -Action $Action -Trigger $Trigger -Principal $Principal -Force