Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Caistor%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Caistor Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Caistor Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Caistor Library-PCP.exe"

