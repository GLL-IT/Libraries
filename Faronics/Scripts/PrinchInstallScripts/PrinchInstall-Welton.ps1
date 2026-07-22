Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Welton%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Welton Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Welton Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Welton Library-PCP.exe"

