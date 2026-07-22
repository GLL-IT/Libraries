Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Boston%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Boston Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Boston Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Boston Library-PCP.exe"

