Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Ingoldmells%20Community%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Ingoldmells Community Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Ingoldmells Community Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Ingoldmells Community Library-PCP.exe"

