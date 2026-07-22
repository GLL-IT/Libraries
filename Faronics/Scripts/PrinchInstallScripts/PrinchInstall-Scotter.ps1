Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Scotter%20Library%20and%20Community%20Hub-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Scotter Library and Community Hub-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Scotter Library and Community Hub-PCP.exe" /s

Remove-Item -path "D:\Downloads\Scotter Library and Community Hub-PCP.exe"

