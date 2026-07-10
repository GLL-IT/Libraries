Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Greenwich%20Centre%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Greenwich Centre Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Greenwich Centre Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Greenwich Centre Library-PCP.exe"
