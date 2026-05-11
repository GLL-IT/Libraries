Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Woodhall%20Spa%20Library-PCP.exe" -OutFile "D:\Downloads\Woodhall Spa Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Woodhall Spa Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Woodhall Spa Library-PCP.exe"
