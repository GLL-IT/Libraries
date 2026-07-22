Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Putney%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Putney Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Putney Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Putney Library-PCP.exe"

