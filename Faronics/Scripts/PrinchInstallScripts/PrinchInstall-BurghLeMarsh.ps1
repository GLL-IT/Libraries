Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Burgh%20le%20Marsh%20Library%20and%20Community%20Hub-PCP" -UseBasicParsing -OutFile "D:\Downloads\Burgh le Marsh Library and Community Hub-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Branston Community Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Branston Community Library-PCP.exe"

