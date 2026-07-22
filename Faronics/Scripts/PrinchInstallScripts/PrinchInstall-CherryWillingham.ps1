Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Cherry%20Willingham%20Library-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Cherry Willingham Library-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Cherry Willingham Library-PCP.exe" /s

Remove-Item -path "D:\Downloads\Cherry Willingham Library-PCP.exe"

