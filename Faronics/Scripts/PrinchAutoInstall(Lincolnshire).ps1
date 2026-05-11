# Get the machine's IP address
$ipAddress = Get-NetIPAddress -AddressFamily IPv4 | Where-Object IPAddress -Like 10.82.*

#Previous command that would give the other adapter IP instead of 10.82.* adapter
#$ipAddress = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -like "Ethernet *" }).IPAddress

# Extract the first three octets of the IP address
$ipPrefix = $ipAddress -replace '(\d+\.\d+\.\d+)\.\d+', '$1'

# Define a hashtable to map IP address prefixes to their corresponding actions
$actions = @{
    "10.82.65" = { Write-Output "Executed Princh Installer - Lincoln Central Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-LincolnCentral.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.70" = { Write-Output "Executed Princh Installer - Boston Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Boston.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.71" = { Write-Output "Executed Princh Installer - Gainsborough Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Gainsborough.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.72" = { Write-Output "Executed Princh Installer - Louth Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Louth.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.73" = { Write-Output "Executed Princh Installer - Mablethorpe Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Mablethorpe.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.74" = { Write-Output "Executed Princh Installer - Skegness Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Skegness.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.75" = { Write-Output "Executed Princh Installer - Sleaford Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Sleaford.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.76" = { Write-Output "Executed Princh Installer - Spalding Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Spalding.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.77" = { Write-Output "Executed Princh Installer - Stamford Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Stamford.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.78" = { Write-Output "Executed Princh Installer - Grantham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Grantham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.79" = { Write-Output "Executed Princh Installer - Bourne Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Bourne.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.80" = { Write-Output "Executed Princh Installer - Horncastle Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Horncastle.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.81" = { Write-Output "Executed Princh Installer - Long Sutton Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-LongSutton.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.82" = { Write-Output "Executed Princh Installer - Market Rasen Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-MarketRasen.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.83" = { Write-Output "Executed Princh Installer - Woodhall Spa Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-WoodhallSpa.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.84" = { Write-Output "Executed Princh Installer - Alford Library";  Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Alford.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.85" = { Write-Output "Executed Princh Installer - Birchwood Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Birchwood.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.86" = { Write-Output "Executed Princh Installer - Boultham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Boultham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.87" = { Write-Output "Executed Princh Installer - Bracebridge Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-BraceBridge.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "192.168.100" = { Write-Output "Executed Princh Installer - Bracebridge Heath Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-BracebridgeHeath.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.89" = { Write-Output "Executed Princh Installer - Branston Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Branston.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.90" = { Write-Output "Executed Princh Installer - Burgh Le Marsh Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-BurghLeMarsh.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.91" = { Write-Output "Executed Princh Installer - Caistor Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Caistor.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.92" = { Write-Output "Executed Princh Installer - Cherry Willingham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-CherryWillingham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.93" = { Write-Output "Executed Princh Installer - Crowland Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Crowland.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.94" = { Write-Output "Executed Princh Installer - Deepings Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Deepings.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.95" = { Write-Output "Executed Princh Installer - Donington Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Donington.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.96" = { Write-Output "Executed Princh Installer - Ermine Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Ermine.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.97" = { Write-Output "Executed Princh Installer - Heckington Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Heckington.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.98" = { Write-Output "Executed Princh Installer - Holbeach Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Holbeach.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.99" = { Write-Output "Executed Princh Installer - Ingoldmells Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Ingoldmells.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.100" = { Write-Output "Executed Princh Installer - Keelby Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Keelby.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.101" = { Write-Output "Executed Princh Installer - Kirton Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Kirton.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.102" = { Write-Output "Executed Princh Installer - Metheringham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Metheringham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.103" = { Write-Output "Executed Princh Installer - Navenby Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Navenby.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.104" = { Write-Output "Executed Princh Installer - Nettleham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Nettleham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.105" = { Write-Output "Executed Princh Installer - North Hykeham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-NorthHykeham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.106" = { Write-Output "Executed Princh Installer - Pinchbeck Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Pinchbeck.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.107" = { Write-Output "Executed Princh Installer - Ruskington Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Ruskington.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.108" = { Write-Output "Executed Princh Installer - Saxilby Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Saxilby.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.109" = { Write-Output "Executed Princh Installer - Scotter Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Scotter.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.110" = { Write-Output "Executed Princh Installer - Spilsby Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Spilsby.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.111" = { Write-Output "Executed Princh Installer - Sutton On Sea Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-SuttononSea.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.112" = { Write-Output "Executed Princh Installer - Swineshead Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Swineshead.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.113" = { Write-Output "Executed Princh Installer - Waddington Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Waddington.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.114" = { Write-Output "Executed Princh Installer - Welton Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Welton.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.115" = { Write-Output "Executed Princh Installer - Wragby Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Wragby.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.116" = { Write-Output "Executed Princh Installer - Wainfleet Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Wainfleet.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.117" = { Write-Output "Executed Princh Installer - Sutton Bridge Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-SuttonBridge.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    # This is not in the Princh admin portal but may have been missed and is required.
    #"10.82.118" = { Write-Output "Executed Princh Installer - Lincolnshire Archives"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-LincolnshireArchives.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
}

# Function to check if the IP prefix matches any key in the hashtable
function Match-IpPrefix {
    param (
        [string]$ipPrefix,
        [hashtable]$actions
    )
    foreach ($key in $actions.Keys) {
        if ($ipPrefix -like "$key*") {
            return $actions[$key]
        }
    }
    return $null
}

# Check for a matching action
$action = Match-IpPrefix -ipPrefix $ipPrefix -actions $actions

if ($action) {
    # Execute the associated action
    $action.Invoke()
} else {
    Write-Output "No matching action for IP address prefix: $ipPrefix - Installation did not trigger"
}
