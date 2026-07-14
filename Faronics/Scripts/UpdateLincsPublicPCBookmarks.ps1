########################################################################################################################################
# Originally set to add new bookmarks but recently adjusted to remove the PaperCut bookmark to go with the iCAM/PaperCut removal tasks #
########################################################################################################################################

# URLs of the zip files
$ChromeZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/ChromeBookmarks.zip"
$EdgeZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/EdgeBookmarks.zip"

# Download locations for zip files
$downloadChromeLocation = "D:\Downloads\ChromeBookmarks.zip"
$downloadEdgeLocation = "D:\Downloads\EdgeBookmarks.zip"

# Extraction location for zip files
$extractLocation = "D:\Downloads\"

# Bookmarks locations
$ChromeLocation = "C:\Users\User\AppData\Local\Google\Chrome\User Data\Default\Bookmarks"
$EdgeLocation = "C:\Users\User\AppData\Local\Microsoft\Edge\User Data\Default"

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
        Write-Output "Successfully downloaded and extracted Zip Files"
    } catch {
        Write-Error "Failed to download or extract ${zipUrl}: $_"
        return $false
    }
    return $true
}

# Function to clean up download folder
function CleanUpDownloads {
    try {
        Get-ChildItem -Path $extractLocation -File -Recurse | ForEach-Object { $_.Delete() }
        Write-Output "Successfully cleaned up downloads"
    } catch {
        Write-Host "Failed to clean up downloads: $_"
    }
}

# Download, extract, and clean up for Edge
if (DownloadAndExtract -zipUrl $EdgeZip -downloadLocation $downloadEdgeLocation -extractLocation $extractLocation) {
    try {
        Copy-Item -Path "$extractLocation\Bookmarks" -Destination $EdgeLocation -Force -ErrorAction Stop
        Write-Output "Successfully copied Edge bookmarks"
    } catch {
        Write-Host "Failed to copy Edge bookmarks: $_"
    }
    CleanUpDownloads
}

# Download, extract, and clean up for Chrome
if (DownloadAndExtract -zipUrl $ChromeZip -downloadLocation $downloadChromeLocation -extractLocation $extractLocation) {
    try {
        Copy-Item -Path "$extractLocation\Bookmarks" -Destination $ChromeLocation -Force -ErrorAction Stop
        Write-Output "Successfully copied Chrome bookmarks"
    } catch {
    Write-Host "Failed to copy Chrome bookmarks: $_"
    }
    CleanUpDownloads
}
