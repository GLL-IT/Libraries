Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Earlsfield%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Earlsfield Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Earlsfield Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Earlsfield Library-PCP.exe"

