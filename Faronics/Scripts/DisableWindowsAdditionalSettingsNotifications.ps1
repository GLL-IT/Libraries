# Disable Let’s finish setting up your device Option
try {
    New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement"
    New-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\UserProfileEngagement" -Name "ScoobeSystemSettingEnabled" -Value 0 -Force
    Write-Output "Successfully disabled "Let’s finish setting up your device option""
    } catch {
    Write-Error "Failed to disable "Let’s finish setting up your device option""
}

# Disable get tips and suggestions when using windows Option
try {
    Set-ItemProperty -LiteralPath 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' -Name 'SubscribedContent-338389Enabled' -Type "DWord" -Value 0
    Write-Output "Successfully disabled "Get tips and suggestions when using windows""
    } catch {
    Write-Error "Failed to disable "Get tips and suggestions when using windows""
}
