Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/York%20Gardens%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\York Gardens Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\York Gardens Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\York Gardens Library-PCP.exe"

