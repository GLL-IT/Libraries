Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Balham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Balham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Balham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Balham Library-PCP.exe"

