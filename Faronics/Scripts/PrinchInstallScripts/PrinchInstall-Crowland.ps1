Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Crowland%20Community Hub-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Crowland Community Hub-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Crowland Community Hub-PCP.exe" /s

Remove-Item -path "D:\Downloads\Crowland Community Hub-PCP.exe"

