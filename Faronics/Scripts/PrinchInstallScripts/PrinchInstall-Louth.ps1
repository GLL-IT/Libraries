Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Louth%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Louth Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Louth Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Louth Library-PCP.exe"

