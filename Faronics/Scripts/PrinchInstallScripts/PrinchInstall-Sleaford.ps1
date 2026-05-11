Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Sleaford%20Library-PCP.exe" -OutFile "D:\Downloads\Sleaford Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Sleaford Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Sleaford Library-PCP.exe"
