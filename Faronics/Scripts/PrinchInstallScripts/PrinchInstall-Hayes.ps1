Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Hayes%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Hayes Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Hayes Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Hayes Library-PCP.exe"

