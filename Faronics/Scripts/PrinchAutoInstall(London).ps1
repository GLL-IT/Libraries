# Set TLS security to 1.2
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

# Get the machine's IP address
$ipAddress = Get-NetIPAddress -AddressFamily IPv4 | Where-Object IPAddress -Like 10.82.*

# Extract the first three octets of the IP address like x.x.x
#$ipPrefix = $ipAddress -replace '(\d+\.\d+\.\d+)\.\d+', '$1'

# Extract the first three octets of the IP address like x.x.x. - Including the last . on the third octet
$ipPrefix = $ipAddress -replace '(\d+\.\d+\.\d+\.)\d+', '$1'

# Define a hashtable to map IP address prefixes to their corresponding actions
$actions = @{
    "10.82.1." = { Write-Output "Executed Princh Installer - Balham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Balham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.2." = { Write-Output "Executed Princh Installer - Battersea Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Battersea.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.3." = { Write-Output "Executed Princh Installer - Earlsfield Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Earlsfield.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.4." = { Write-Output "Executed Princh Installer - Battersea Park Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-BatterseaPark.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.5." = { Write-Output "Executed Princh Installer - York Gardens Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-YorkGardens.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.6." = { Write-Output "Executed Princh Installer - Southfields Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Southfields.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.7." = { Write-Output "Executed Princh Installer - Putney Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Putney.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.8." = { Write-Output "Executed Princh Installer - Northcote Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Northcote.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.9." = { Write-Output "Executed Princh Installer - Roehampton Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Roehampton.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.10." = { Write-Output "Executed Princh Installer - Tooting Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Tooting.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.11." = { Write-Output "Executed Princh Installer - Wandsworth Town Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-WandsworthTown.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.12." = { Write-Output "Executed Princh Installer - Abbey Wood Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-AbbeyWood.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.13." = { Write-Output "Executed Princh Installer - Charlton House Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-CharltonHouse.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.14." = { Write-Output "Executed Princh Installer - Thamesmere Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Thamesmere.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.15." = { Write-Output "Executed Princh Installer - Coldharbour Library";  Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Coldharbour.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.17." = { Write-Output "Executed Princh Installer - Slade Centre Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-SladeCentre.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.19." = { Write-Output "Executed Princh Installer - West Greenwich Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-WestGreenwich.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.20." = { Write-Output "Executed Princh Installer - Plumstead Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Plumstead.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.21." = { Write-Output "Executed Princh Installer - Blackheath Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Blackheath.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.22." = { Write-Output "Executed Princh Installer - New Eltham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-NewEltham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.23." = { Write-Output "Executed Princh Installer - Eltham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-Eltham.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.25." = { Write-Output "Executed Princh Installer - Woolwich Centre Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-WoolwichCentre.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.26." = { Write-Output "Executed Princh Installer - Greenwich Centre Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/firebird5589/PrinchInstallScripts/raw/main/PrinchInstall-GreenwichCentre.ps1 ; Invoke-Expression $($ScriptFromGitHub.Content) }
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
