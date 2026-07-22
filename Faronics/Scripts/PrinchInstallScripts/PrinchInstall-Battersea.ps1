Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Battersea%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Battersea Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Battersea Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Battersea Library-PCP.exe"

