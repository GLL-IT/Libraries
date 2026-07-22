Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Donington%20Community%20Hub-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Donington Community Hub-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Donington Community Hub-PCP.exe" /s

Remove-Item -path "D:\Downloads\Donington Community Hub-PCP.exe"

