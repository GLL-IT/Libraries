try {
    Get-Package -Name "*TeamViewer*" | Uninstall-Package -Force
    Write-Output "Successfully uninstalled TeamViewer"
    } catch {
    Write-Error "Failed to uninstall TeamViewer"
}
