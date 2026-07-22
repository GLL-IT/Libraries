Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Charlton%20House%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Charlton House Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Charlton House Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Charlton House Library-PCP.exe"

