Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Nettleham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Nettleham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Nettleham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Nettleham Library-PCP.exe"

