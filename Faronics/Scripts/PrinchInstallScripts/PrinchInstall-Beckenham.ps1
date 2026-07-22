Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Beckenham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Beckenham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Beckenham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Beckenham Library-PCP.exe"

