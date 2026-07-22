Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Plumstead%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Plumstead Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Plumstead Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Plumstead Library-PCP.exe"

