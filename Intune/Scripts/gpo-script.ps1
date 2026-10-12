# Run as Administrator

Write-Host "Applying Lincolnshire Staff PC policies..."

# ============================================================
# BLOCK MICROSOFT ACCOUNT SIGN-IN
# Security Policy:
# Accounts: Block Microsoft accounts
# Users can't add or log on with Microsoft accounts
# ============================================================

New-Item -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" -Force | Out-Null
Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" `
    -Name "NoConnectedUser" `
    -Type DWord `
    -Value 3

# ============================================================
# DISABLE COPILOT
# ============================================================

New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" -Force | Out-Null
Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" `
    -Name "TurnOffWindowsCopilot" `
    -Type DWord `
    -Value 1

# ============================================================
# TASKBAR SETTINGS
# Hide Search
# Disable Task View
# Disable Widgets
# ============================================================

New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" -Force | Out-Null
Set-ItemProperty `
    -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search" `
    -Name "SearchboxTaskbarMode" `
    -Type DWord `
    -Value 0

New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Force | Out-Null

Set-ItemProperty `
    -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" `
    -Name "ShowTaskViewButton" `
    -Type DWord `
    -Value 0

Set-ItemProperty `
    -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" `
    -Name "TaskbarDa" `
    -Type DWord `
    -Value 0

# ============================================================
# TASKBAR LEFT ALIGNMENT
# ============================================================

Set-ItemProperty `
    -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" `
    -Name "TaskbarAl" `
    -Type DWord `
    -Value 0

# ============================================================
# START MENU SETTINGS
# Disable recommendations and recent items
# ============================================================

Set-ItemProperty `
    -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" `
    -Name "Start_IrisRecommendations" `
    -Type DWord `
    -Value 0

Set-ItemProperty `
    -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" `
    -Name "Start_TrackDocs" `
    -Type DWord `
    -Value 0

# ============================================================
# EDGE SETTINGS
# Disable browser sign-in
# ============================================================

New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge" -Force | Out-Null

Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge" `
    -Name "BrowserSignin" `
    -Type DWord `
    -Value 0

# ============================================================
# EDGE SECURITY MODE
# Balanced
# ============================================================

Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge" `
    -Name "EnhanceSecurityMode" `
    -Type String `
    -Value "BalancedMode"

# ============================================================
# BLOCK EDGE EXTENSIONS
# Equivalent to *
# ============================================================

New-Item `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge\ExtensionInstallBlocklist" `
    -Force | Out-Null

Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge\ExtensionInstallBlocklist" `
    -Name "1" `
    -Value "*"

# ============================================================
# BLOCK FILE:// ACCESS TO C:
# ============================================================

New-Item `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge\URLBlocklist" `
    -Force | Out-Null

Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge\URLBlocklist" `
    -Name "1" `
    -Value "file:///C:/"

# ============================================================
# ADS SETTING - BLOCK INTRUSIVE ADS
# ============================================================

Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Policies\Microsoft\Edge" `
    -Name "AdsSettingForIntrusiveAdsSites" `
    -Type DWord `
    -Value 2

# ============================================================
# DISABLE OFFICE / OUTLOOK EXECUTION
# ============================================================

New-Item `
    -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" `
    -Force | Out-Null

Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" `
    -Name "1" `
    -Value "olk.exe"

Set-ItemProperty `
    -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer\DisallowRun" `
    -Name "2" `
    -Value "ms-teams.exe"

gpupdate /force

Write-Host "Completed. Reboot recommended."
``