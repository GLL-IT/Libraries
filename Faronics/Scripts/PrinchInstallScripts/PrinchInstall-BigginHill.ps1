Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Biggin%20Hill%20Memorial%20Library-PCP" -OutFile "D:\Downloads\Biggin Hill Memorial Library-PCP"

cmd.exe START /WAIT /c "D:\Downloads\Biggin Hill Memorial Library-PCP" /s

Remove-Item -path "D:\Downloads\Biggin Hill Memorial Library-PCP"
