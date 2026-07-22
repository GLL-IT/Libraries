Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Mablethorpe%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Mablethorpe Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Mablethorpe Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Mablethorpe Library-PCP.exe"

