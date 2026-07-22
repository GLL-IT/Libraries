Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Pinchbeck%20Community%20Hub%20and%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Pinchbeck Community Hub and Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Pinchbeck Community Hub and Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Pinchbeck Community Hub and Library-PCP.exe"

