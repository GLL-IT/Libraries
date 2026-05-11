Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Shortlands%20Library-PCP.exe" -OutFile "D:\Downloads\Shortlands Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Shortlands Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Shortlands Library-PCP.exe"
