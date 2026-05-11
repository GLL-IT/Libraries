#Download iCAM reg file from my github repo and saves to D:\Documents folder
Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/RegFiles/DisableWinKeys.reg" -OutFile D:\Documents\DisableWinKeys.reg

#Applying .reg file that sets the enable virtual desktop monitor in iCAM
regedit /s D:\Documents\DisableWinKeys.reg
~Start-Process -filepath "C:\windows\regedit.exe" -argumentlist "/s D:\Documents\DisableWinKeys.reg" - Does not apply when running through Faronics

#Delete reg file from D:\Documents folder
Remove-Item -path D:\Documents\DisableWinKeys.reg
