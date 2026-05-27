# URLs of the zip files
$TeamViewerZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/winkill_0.3.zip"

# Download location for TeamViewer zip file
$downloadTeamViewerZipLocation = "D:\Downloads\winkill_0.3.zip"

# Extraction location for zip files
$extractLocation = "D:\Downloads\"

# TeamViewer Installation Files location
$TeamViewerInstallLocation = "C:\InstallationFiles\#WinKill"

# Function to download and extract WinKill
function DownloadAndExtract {
    param (
        [string]$zipUrl,
        [string]$downloadLocation,
        [string]$extractLocation
    )
    try {
        Set-Variable ProgressPreference SilentlyContinue ; Invoke-WebRequest -Uri $zipUrl -OutFile $downloadLocation -ErrorAction Stop
        Expand-Archive -Path $downloadLocation -DestinationPath $extractLocation -ErrorAction Stop
        Write-Output "Successfully downloaded and extracted WinKill Zip File"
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

# Download, extract, and clean up for WinKill
if (DownloadAndExtract -zipUrl $TeamViewerZip -downloadLocation $downloadTeamViewerZipLocation -extractLocation $extractLocation) {
    try {
        New-Item -ItemType "Directory" -Path "C:\InstallationFiles\#WinKill\"
        Copy-Item -Path "$extractLocation\WinKill_0.3\*" -Exclude "WinKill.zip" -Destination $TeamViewerInstallLocation -Force -ErrorAction Stop
        Write-Output "Successfully copied WinKill Files to C:\InstallationFiles\#WinKill"
    } catch {
        Write-Host "Failed to copy WinKill Zip Files: $_"
    }
    CleanUpDownloads
}

# Create WinKill.lnk file to User profile startup folder
try {
    New-Item -ItemType SymbolicLink -Path "C:\Users\User\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup" -Name "WinKill.lnk" -Value "C:\InstallationFiles\#WinKill\WinKill.exe"
    Write-Output "Successfully created WinKill.lnk file in C:\Users\User\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
    } catch {
    Write-Error "Failed to create WinKill.lnk file in C:\Users\User\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
}

# Create WinKill.lnk file to Wandsworth profile startup folder
try {
    New-Item -ItemType SymbolicLink -Path "C:\Users\Wandsworth\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup" -Name "WinKill.lnk" -Value "C:\InstallationFiles\#WinKill\WinKill.exe"
    Write-Output "Successfully created WinKill.lnk file in C:\Users\Wandsworth\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
    } catch {
    Write-Error "Failed to create WinKill.lnk file in C:\Users\Wandsworth\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
}
