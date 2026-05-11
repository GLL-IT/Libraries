Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Stamford%20Library-PCP.exe" -OutFile "D:\Downloads\Stamford Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Stamford Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Stamford Library-PCP.exe"
