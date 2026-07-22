Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Abbey%20Wood%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Abbey Wood Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Abbey Wood Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Abbey Wood Library-PCP.exe"

