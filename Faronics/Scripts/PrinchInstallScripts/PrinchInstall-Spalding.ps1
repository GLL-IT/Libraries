Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Spalding%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Spalding Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Spalding Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Spalding Library-PCP.exe"

