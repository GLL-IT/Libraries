Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Holbeach%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Holbeach Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Holbeach Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Holbeach Library-PCP.exe"

