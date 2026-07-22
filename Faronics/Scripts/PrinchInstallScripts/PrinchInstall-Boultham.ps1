Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Boultham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Boultham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Boultham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Boultham Library-PCP.exe"

