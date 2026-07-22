Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Bracebridge%20Heath%20Library%20and%20Community%20Hub-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Bracebridge Heath Library and Community Hub-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Bracebridge Heath Library and Community Hub-PCP.exe" /s

Remove-Item -path "D:\Downloads\Bracebridge Heath Library and Community Hub-PCP.exe"

