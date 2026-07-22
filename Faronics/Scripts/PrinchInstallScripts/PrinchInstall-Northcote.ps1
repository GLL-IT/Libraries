Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Northcote%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Northcote Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Northcote Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Northcote Library-PCP.exe"

