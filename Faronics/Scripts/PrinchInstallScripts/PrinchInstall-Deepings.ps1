Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Deepings%20Community%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Deepings Community Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Deepings Community Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Deepings Community Library-PCP.exe"

