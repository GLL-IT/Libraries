Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Bromley%20Central%20Library-PCP.exe" -OutFile "D:\Downloads\Bromley%20Central%20Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Bromley%20Central%20Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Bromley%20Central%20Library-PCP.exe"
