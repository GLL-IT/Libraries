#net stop TeamViewer

#"%programfiles%\TeamViewer\uninstall.exe" /S

#shutdown -r -t 01

@Echo Off
setlocal
SET INST=%~dp0
Set "GUID="
Set "RKEY=HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall"
Set "HOST=TeamViewer"
 
For /F "Tokens=2Delims==}" %%A In ('WMIC Product Where "Name='%PROD%'" Get IdentifyingNumber /Value 2^>Nul') Do Set "GUID=%%A}"
msiexec.exe /x %GUID%
