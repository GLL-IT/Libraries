Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Tooting%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Tooting Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Tooting Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Tooting Library-PCP.exe"

