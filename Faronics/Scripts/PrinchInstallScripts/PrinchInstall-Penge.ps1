Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Penge%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Penge Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Penge Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Penge Library-PCP.exe"

