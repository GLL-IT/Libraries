Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Grantham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Grantham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Grantham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Grantham Library-PCP.exe"

