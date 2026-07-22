Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Lincoln%20Central%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Lincoln Central Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Lincoln Central Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Lincoln Central Library-PCP.exe"

