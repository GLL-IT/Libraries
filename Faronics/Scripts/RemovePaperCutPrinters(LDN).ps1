# This has to run as a User in Faronics and with admin rights applied to the User account before this script can be run #
# LDN version does not include set the Princh printer as default, this is done manually by an engineer #

# Remove PaperCut Queue
try {
    Remove-Printer -Name "\\192.168.1.11\GLL_Libraries" -ErrorAction Stop
    Write-Output "Successfully removed PaperCut Queue"
    } catch {
    Write-Host "Failed to remove PaperCut Queue"
}

# Remove B&W PaperCut Queue
try {
    Remove-Printer -Name "\\192.168.1.11\GLL_Libraries_B&W" -ErrorAction Stop
    Write-Output "Successfully removed B&W PaperCut Queue"
    } catch {
    Write-Host "Failed to remove PaperCut B&W Queue or was not installed"
}

# Remove Colour PaperCut Queue
try {
    Remove-Printer -Name "\\192.168.1.11\GLL_Libraries_Colour" -ErrorAction Stop
    Write-Output "Successfully removed Colour PaperCut Queue"
    } catch {
    Write-Error "Failed to remove PaperCut B&W Queue or was not installed"
}

# Turn off "Allow Windows to manage my default Printer" option
try {
    Set-ItemProperty -Path "HKCU:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows" -Name "LegacyDefaultPrinterMode" -Value 1 -ErrorAction Stop
    Write-Output "Successfully Turned off Allow Windows to manage my default Printer option"
    } catch {
    Write-Error "Failed to turn off Allow Windows to manage my default Printer option"
}

# Remove PaperCut Client
try {
    cd "C:\Program Files (x86)\PaperCut MF Client"
    .\unins000.exe /verysilent
    Write-Output "Successfully PaperCut Client removed"
    } catch {
    Write-Error "Failed to remove PaperCut Client"
}
