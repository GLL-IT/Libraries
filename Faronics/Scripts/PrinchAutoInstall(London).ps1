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
    "10.36.251." = { Write-Output "Executed Princh Installer - Bromley Central Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-BromleyCentral.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.190." = { Write-Output "Executed Princh Installer - Beckenham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Beckenham.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.125." = { Write-Output "Executed Princh Installer - Biggin Hill Memorial Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-BigginHill.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.189." = { Write-Output "Executed Princh Installer - Burnt Ash Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-BurntAsh.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.183." = { Write-Output "Executed Princh Installer - Hayes Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Hayes.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.84.72." = { Write-Output "Executed Princh Installer - Mottingham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Mottingham.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.84.2." = { Write-Output "Executed Princh Installer - Chislehurt Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Chislehurst.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.177.62." = { Write-Output "Executed Princh Installer - Orpington Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Orpington.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.185." = { Write-Output "Executed Princh Installer - Penge Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Penge.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.115." = { Write-Output "Executed Princh Installer - Petts Wood Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-PettsWood.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.177." = { Write-Output "Executed Princh Installer - St. Paul's Cray Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Shortlands.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "100.72.4." = { Write-Output "Executed Princh Installer - Shortlands Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-StPaulsCray.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.168.23." = { Write-Output "Executed Princh Installer - West Wickham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-WestWickham.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.1." = { Write-Output "Executed Princh Installer - Balham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Balham.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.2." = { Write-Output "Executed Princh Installer - Battersea Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Battersea.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.3." = { Write-Output "Executed Princh Installer - Earlsfield Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Earlsfield.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.4." = { Write-Output "Executed Princh Installer - Battersea Park Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-BatterseaPark.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.5." = { Write-Output "Executed Princh Installer - York Gardens Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-YorkGardens.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.6." = { Write-Output "Executed Princh Installer - Southfields Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Southfields.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.7." = { Write-Output "Executed Princh Installer - Putney Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Putney.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.8." = { Write-Output "Executed Princh Installer - Northcote Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Northcote.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.9." = { Write-Output "Executed Princh Installer - Roehampton Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Roehampton.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.10." = { Write-Output "Executed Princh Installer - Tooting Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Tooting.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.11." = { Write-Output "Executed Princh Installer - Wandsworth Town Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-WandsworthTown.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.12." = { Write-Output "Executed Princh Installer - Abbey Wood Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-AbbeyWood.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.13." = { Write-Output "Executed Princh Installer - Charlton House Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-CharltonHouse.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.14." = { Write-Output "Executed Princh Installer - Thamesmere Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Thamesmere.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.15." = { Write-Output "Executed Princh Installer - Coldharbour Library";  Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Coldharbour.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.17." = { Write-Output "Executed Princh Installer - Slade Centre Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-SladeCentre.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.19." = { Write-Output "Executed Princh Installer - West Greenwich Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-WestGreenwich.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.20." = { Write-Output "Executed Princh Installer - Plumstead Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Plumstead.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.21." = { Write-Output "Executed Princh Installer - Blackheath Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Blackheath.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.22." = { Write-Output "Executed Princh Installer - New Eltham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-NewEltham.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.23." = { Write-Output "Executed Princh Installer - Eltham Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-Eltham.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
    "10.82.25." = { Write-Output "Executed Princh Installer - Woolwich Centre Library"; Set_Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-WoolwichCentre.ps1 -UseBasicParsing ; Invoke_Expression $($ScriptFromGitHub.Content) }
    "10.82.26." = { Write-Output "Executed Princh Installer - Greenwich Centre Library"; Set-Variable ProgressPreference SilentlyContinue ; $ScriptFromGitHub = Invoke-WebRequest https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Scripts/PrinchInstallScripts/PrinchInstall-GreenwichCentre.ps1 -UseBasicParsing ; Invoke-Expression $($ScriptFromGitHub.Content) }
  }

# Function to check if the IP prefix matches any key in the hashtable
function Test-IpPrefix {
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
$action = Test-IpPrefix -ipPrefix $ipPrefix -actions $actions

if ($action) {
    # Execute the associated action
    $action.Invoke()
} else {
    Write-Output "No matching action for IP address prefix: $ipPrefix - Installation did not trigger"
}
