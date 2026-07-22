Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Navenby%20Community%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Navenby Community Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Navenby Community Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Navenby Community Library-PCP.exe"

