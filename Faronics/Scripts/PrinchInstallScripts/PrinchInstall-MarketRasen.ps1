Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Market%20Rasen%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Market Rasen Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Market Rasen Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Market Rasen Library-PCP.exe"

