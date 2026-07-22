Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Waddington%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Waddington Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Waddington Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Waddington Library-PCP.exe"

