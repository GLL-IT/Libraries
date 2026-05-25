# URLs of the zip files
$TeamViewerZip = "https://www.dropbox.com/scl/fi/9x90pev7lpa4xbqc5n6e3/TeamViewer.zip?rlkey=as90l4p8lefcwtq6vlgt27vcr&st=up821mkz&dl=1"

# Download location for TeamViewer zip file
$downloadTeamViewerZipLocation = "D:\Downloads\TeamViewer.zip"

# Extraction location for zip files
$extractLocation = "D:\Downloads\"

# TeamViewer Installation Files location
$TeamViewerInstallLocation = "C:\InstallationFiles\#Teamviewer\"

# Function to download and extract bookmarks
function DownloadAndExtract {
    param (
        [string]$zipUrl,
        [string]$downloadLocation,
        [string]$extractLocation
    )
    try {
        Set-Variable ProgressPreference SilentlyContinue ; Invoke-WebRequest -Uri $zipUrl -OutFile $downloadLocation -ErrorAction Stop
        Expand-Archive -Path $downloadLocation -DestinationPath $extractLocation -ErrorAction Stop
        Write-Output "Successfully downloaded and extracted TeamViewer Zip Files"
    } catch {
        Write-Error "Failed to download or extract ${zipUrl}: $_"
        return $false
    }
    return $true
}

# Function to clean up download folder
function CleanUpDownloads {
    try {
        Get-ChildItem -Path $extractLocation -Include * -Recurse | remove-Item -recurse
        Write-Output "Successfully cleaned up downloads"
    } catch {
        Write-Host "Failed to clean up downloads: $_"
    }
}

# Download, extract, and clean up for TeamViewer
if (DownloadAndExtract -zipUrl $TeamViewerZip -downloadLocation $downloadTeamViewerZipLocation -extractLocation $extractLocation) {
    try {
        New-Item -ItemType "Directory" -Path "C:\InstallationFiles\#Teamviewer\"
        Copy-Item -Path "$extractLocation\#Teamviewer\*" -Destination $TeamViewerInstallLocation -Force -ErrorAction Stop
        Write-Output "Successfully copied TeamViewer Files to C:\InstallationFiles\#Teamviewer"
    } catch {
        Write-Host "Failed to copy TeamViewer Zip Files: $_"
    }
    CleanUpDownloads
}

# Install TeamViewer
try {
    msiexec.exe /i '"C:\InstallationFiles\#Teamviewer\TeamViewer_Host.msi" /qn CUSTOMCONFIGID=696qmdt ASSIGNMENTID=0001CoABChAalQgwWBgR8ZY-fTpz5EYXEigIACAAAgAJAJe55pzd1YznNoU3epPhqVJ_3b93nKP09Hya0r7wDYXcGkDNTfMkAGSEd4mOOa_LacEnQUqU8B6gOfwC-LngBEv3OD2o7afPw427tkWUiEODmSu00EKqWSrKHR0fdM89AmRGIAEQufrL5wg= SETTINGSFILE="C:\InstallationFiles\#Teamviewer\GLL_Libraries(nopw).tvopt" ADDLOCAL=ALL REMOVE=f.DesktopShortcut"'
    Write-Output "Successfully installed TeamViewer"
    } catch {
    Write-Error "Failed to install TeamViewer"
}
