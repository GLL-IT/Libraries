Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/West%20Wickham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\West Wickham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\West Wickham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\West Wickham Library-PCP.exe"

