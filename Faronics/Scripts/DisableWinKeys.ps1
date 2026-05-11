#Download iCAM reg file from my github repo and saves to D:\Documents folder
try {
    Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/RegFiles/DisableWinKeys.reg" -OutFile D:\Documents\DisableWinKeys.reg
    Write-Output "Successfully downloaded DisableWinKey.reg file to D:\Documents"
    } catch {
    Write-Host "Failed to download DisableWinKey.reg file to D:\Documents"
}

#Applying .reg file that sets the enable virtual desktop monitor in iCAM
try {
    regedit /s D:\Documents\DisableWinKeys.reg
    Write-Output "Successfully updated DisableWinKey.reg to HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\]"
    } catch {
    Write-Host "Failed to update DisableWinKey.reg file to HKEY_CURRENT_USER\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\"
}

#Delete reg file from D:\Documents folder
Remove-Item -path D:\Documents\DisableWinKeys.reg

try {
    Remove-Item -path D:\Documents\DisableWinKeys.reg
    Write-Output "Successfully deleted DisableWinKey.reg from D:\Documents]"
    } catch {
    Write-Host "Failed to delete DisableWinKey.reg file in D:\Documents"
}
