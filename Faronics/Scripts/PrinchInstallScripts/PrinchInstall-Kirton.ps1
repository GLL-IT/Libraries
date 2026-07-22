Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Kirton%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Kirton Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Kirton Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Kirton Library-PCP.exe"

