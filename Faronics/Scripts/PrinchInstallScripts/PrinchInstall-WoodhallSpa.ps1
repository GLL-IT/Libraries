Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Woodhall%20Spa%20Library-PCP.exe" -UseBasicParsing -UseBasicParsing -OutFile "D:\Downloads\Woodhall Spa Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Woodhall Spa Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Woodhall Spa Library-PCP.exe"

