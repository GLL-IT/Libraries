Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Long%20Sutton%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Long Sutton Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Long Sutton Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Long Sutton Library-PCP.exe"

