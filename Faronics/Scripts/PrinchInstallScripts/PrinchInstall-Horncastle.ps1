Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Horncastle%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Horncastle Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Horncastle Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Horncastle Library-PCP.exe"

