Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/St.%20Paul's%20Cray%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\St. Paul's Cray Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\St. Paul's Cray Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\St. Paul's Cray Library-PCP.exe"

