Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/West%20Greenwich%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\West Greenwich Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\West Greenwich Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\West Greenwich Library-PCP.exe"

