Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Biggin%20Hill%20Memorial%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Biggin Hill Memorial Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Biggin Hill Memorial Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Biggin Hill Memorial Library-PCP.exe"

