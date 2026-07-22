Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Southfields%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Southfields Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Southfields Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Southfields Library-PCP.exe"

