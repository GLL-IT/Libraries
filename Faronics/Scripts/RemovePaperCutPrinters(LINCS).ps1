# This has to run as a User in Faronics and with admin rights applied to the User account before this script can be run #
# LINCS version automatically sets the Princh printer to default as nearly all only have one printer, where the London locations have multiple #

# Remove B&W PaperCut Queue
try {
    Remove-Printer -Name "\\192.168.1.11\GLL_Libraries_B&W" -ErrorAction Stop
    Write-Output "Successfully removed B&W PaperCut Queue"
    } catch {
    Write-Error "Failed to remove PaperCut B&W Queue"
}

# Remove Colour PaperCut Queue
try {
    Remove-Printer -Name "\\192.168.1.11\GLL_Libraries_Colour" -ErrorAction Stop
    Write-Output "Successfully removed Colour PaperCut Queue"
    } catch {
    Write-Error "Failed to remove Colour PaperCut Queue"
}

# Turn off "Allow Windows to manage my default Printer" option
try {
    Set-ItemProperty -Path "HKCU:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows" -Name "LegacyDefaultPrinterMode" -Value 1 -ErrorAction Stop
    Write-Output "Successfully Turned off Allow Windows to manage my default Printer option"
    } catch {
    Write-Error "Failed to turn off Allow Windows to manage my default Printer option"
}

# Set Princh Printer default
try {
    Get-CimInstance Win32_Printer -Filter "Name LIKE '%Public Printer%'" | Invoke-CimMethod -MethodName SetDefaultPrinter -ErrorAction Stop
    Write-Output "Successfully Set Princh Printer as default"
    } catch {
    Write-Error "Failed to Set Princh Printer as default"
}
# Can be used to set 01 printer at Lincoln Central - Get-CimInstance Win32_Printer -Filter "Name LIKE '%Lincoln Central Library Public Printer 01%'"

# Remove PaperCut Client
try {
    cd "C:\Program Files (x86)\PaperCut MF Client"
    .\unins000.exe /verysilent
    Write-Output "Successfully PaperCut Client removed"
    } catch {
    Write-Error "Failed to remove PaperCut Client"
}
