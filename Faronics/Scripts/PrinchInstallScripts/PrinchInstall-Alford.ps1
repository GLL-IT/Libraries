Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/firebird5589/PrinchInstallers/raw/main/Alford%20Library%20and%20Focal%20Point-PCP.exe" -UseBasicParsing -OutFile "D:\Downloads\Alford Library and Focal Point-PCP.exe"

cmd.exe START /WAIT /c "D:\Downloads\Alford Library and Focal Point-PCP.exe" /s

Remove-Item -path "D:\Downloads\Alford Library and Focal Point-PCP.exe"

