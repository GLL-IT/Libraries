Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Wandsworth%20Town%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Wandsworth Town Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Wandsworth Town Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Wandsworth Town Library-PCP.exe"

