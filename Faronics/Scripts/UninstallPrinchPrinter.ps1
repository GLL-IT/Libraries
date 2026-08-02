try {
    Get-Package -Name "*Princh*" | Uninstall-Package -Force
    Write-Output "Successfully uninstalled Princh Printer"
    } catch {
    Write-Error "Failed to uninstall Princh Printer"
}
