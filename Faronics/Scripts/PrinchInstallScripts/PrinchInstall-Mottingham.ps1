Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Mottingham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Mottingham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Mottingham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Mottingham Library-PCP.exe"

