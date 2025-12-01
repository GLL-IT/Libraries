# Removed this temporarily as there is a difference between using the exe instead of a shortcut file like on Lincolnshire Public PCs
# Remove iCAM prntry shortcut from startup
# try {
#    Remove-Item "C:\Users\User\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup\PrnTray.exe" -Force -ErrorAction Stop
#    Write-Output "Successfully removed iCAM prntry shortcut from Startup"
#    } catch {
#    Write-Error "Failed to remove iCAM prntry shortcut from Startup" # Try changing to Write-Host instead. Write-Error does not output if a failure occurs
#}

# Uninstall Any iCAM Print Client Version
try {
      Get-Package "*iCAM Print*" | Uninstall-Package -Force -ErrorAction Stop
      Write-Output "Successfully uninstalled iCAM Printer Client Software"
    } catch {
     Write-Error "Failed to uninstall iCAM Printer Client Software"
}

# Remove iCAM Printer Driver
try {
    Get-PrinterDriver -Name "*iCAM Print*" | Remove-PrinterDriver -ErrorAction Stop
    Write-Output "Successfully removed iCAM Printer Driver"
    } catch {
    Write-Error "Failed to remove iCAM Printer Driver"
}

# Remove iCAM Document Convertor Queue
try {
    Get-Printer -Name "*iCAM Doc*" | Remove-Printer -ErrorAction Stop
    Write-Output "Successfully removed iCAM Printer Queue"
    } catch {
    Write-Error "Failed to remove iCAM Printer Queue"
}

# Remove iCAM Printer Queue
try {
    Get-Printer -Name "*iCAM Print*" | Remove-Printer -ErrorAction Stop
    Write-Output "Successfully removed iCAM Printer Queue"
    } catch {
    Write-Error "Failed to remove iCAM Printer Queue"
}
