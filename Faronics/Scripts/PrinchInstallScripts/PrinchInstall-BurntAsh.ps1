Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Burnt%20Ash%20Library-PCP" -UseBasicParsing -OutFile "D:\Downloads\Burnt Ash Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Burnt Ash Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Burnt Ash Library-PCP.exe"

