Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Wainfleet%20-%20Magdalen%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Wainfleet - Magdalen Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Wainfleet - Magdalen Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Wainfleet - Magdalen Library-PCP.exe"

