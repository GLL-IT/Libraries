Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Sutton%20Bridge%20Community%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Sutton Bridge Community Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Sutton Bridge Community Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Sutton Bridge Community Library-PCP.exe"

