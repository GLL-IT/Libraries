$CreateSopranoScriptsFolder = "C:\Program Files (x86)\ESS\Soprano\Scripts\"
$SopranoScriptsFolder = "C:\Program Files (x86)\ESS\Soprano\Scripts\"
$CreateSopranoUserConfigFolder = "C:\Program Files (x86)\ESS\Soprano\Scripts\"
$SopranoUserConfigFolder = "C:\Program Files (x86)\ESS\Soprano\UserConfigs\"
$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path

# Install Soprano Wrapper V1.5.2
C:\Softwares\SopranoReleaseBuild_1.5.2.exe /S /v/qn

# Create Soprano Scripts folder and copy scripts from the source folder to the destination folder
New-Item -Path $CreateSopranoScriptsFolder -ItemType Directory -Force
Copy-Item "$ScriptPath\Scripts\" -Destination $SopranoScriptsFolder -Force

# Create Soprano UserConfigs folder and copy user.config files from the source folder to the destination folder
New-Item -Path $CreateSopranoUserConfigFolder -ItemType Directory -Force
Copy-Item "$ScriptPath\UserConfigs\" -Destination $SopranoUserConfigFolder -Force

$TaskName = "Check Security Group File & Copy Soprano User Config"
$ScriptPath = "C:\Program Files (x86)\ESS\Soprano\Scripts\CheckSecurityGroupFile_SopranoUserConfigFileCopy.ps1"

$Action = New-ScheduledTaskAction `
    -Execute "powershell.exe" `
    -Argument "-ExecutionPolicy Bypass -NoProfile -File `"$ScriptPath`""

$Trigger = New-ScheduledTaskTrigger -AtLogOn

$Principal = New-ScheduledTaskPrincipal `
    -GroupID S-1-5-32-545 `
    -RunLevel Highest

Register-ScheduledTask `
    -TaskName $TaskName `
    -Action $Action `
    -Trigger $Trigger `
    -Principal $Principal `
    -Force