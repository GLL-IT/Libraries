Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Coldharbour%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Coldharbour Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Coldharbour Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Coldharbour Library-PCP.exe"

