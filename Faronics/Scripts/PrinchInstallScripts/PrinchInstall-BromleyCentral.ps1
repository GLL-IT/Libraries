Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Bromley Central Library-PCP.exe" -OutFile "D:\Downloads\Bromley Central Library-PCP-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Bromley Central Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Bromley Central Library-PCP.exe"
