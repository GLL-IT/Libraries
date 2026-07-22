Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Bourne%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Bourne Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Bourne Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Bourne Library-PCP.exe"

