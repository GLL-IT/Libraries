Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/PrinchInstallers/Petts%20Wood%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Petts Wood Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Petts Wood Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Petts Wood Library-PCP.exe"

