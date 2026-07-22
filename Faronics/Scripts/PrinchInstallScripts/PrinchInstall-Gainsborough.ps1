Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Gainsborough%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Gainsborough Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Gainsborough Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Gainsborough Library-PCP.exe"

