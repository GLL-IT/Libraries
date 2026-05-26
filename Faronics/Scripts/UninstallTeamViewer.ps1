#net stop TeamViewer

#"%programfiles%\TeamViewer\uninstall.exe" /S

#shutdown -r -t 01

#@Echo Off
#setlocal
#SET INST=%~dp0
#Set "GUID="
#Set "RKEY=HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall"
#Set "HOST=TeamViewer"
 
#For /F "Tokens=2Delims==}" %%A In ('WMIC Product Where "Name='%PROD%'" Get IdentifyingNumber /Value 2^>Nul') Do Set "GUID=%%A}"
#msiexec.exe /x %GUID%

#$apps = Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*,
#                          HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* |
#         Where-Object { $_.DisplayName -like "*TeamViewer*" }
#
#foreach ($app in $apps) {
#    Write-Host "Uninstalling $($app.DisplayName)..."
#    if ($app.UninstallString) {
#        Start-Process -FilePath "cmd.exe" -ArgumentList "/c $($app.UninstallString) /S" -Wait
#    }
#}

try {
    Get-Package -Name "*TeamViewer*" | Uninstall-Package -Force
    Write-Output "Successfully uninstalled TeamViewer"
    } catch {
    Write-Error "Failed to uninstall TeamViewer"
}
