########################################################################################################################################
# Originally set to add new bookmarks but recently adjusted to remove the PaperCut bookmark to go with the iCAM/PaperCut removal tasks #
########################################################################################################################################

# URLs of the zip files
$ChromeZip = "https://github.com/firebird5589/VariousFiles/raw/refs/heads/main/ChromeBookmarks(RemovePcut).zip"
$EdgeZip = "https://github.com/firebird5589/VariousFiles/raw/refs/heads/main/EdgeBookmarks(RemovePcut).zip"

# URLs of the Backgroung Image file
$BackgroundImage = "https://github.com/firebird5589/VariousFiles/raw/refs/heads/main/Lincolnshire_Background.jpg"

# Download locations for zip files
$downloadChromeLocation = "D:\Downloads\ChromeBookmarks(RemovePcut).zip"
$downloadEdgeLocation = "D:\Downloads\EdgeBookmarks(RemovePcut).zip"

# Download locations for Background Image
$downloadBackgroudImageLocation = "C:\InstallationFiles\Lincolnshire_Background.jpg"

# Extraction location for zip files
$extractLocation = "D:\Downloads\"

# Bookmarks locations
$ChromeLocation = "C:\Users\User\AppData\Local\Google\Chrome\User Data\Default\Bookmarks"
$EdgeLocation = "C:\Users\User\AppData\Local\Microsoft\Edge\User Data\Default"

# URL for UpdateWallpaper Powershell Script
$UpdateWallpaperURL = "https://raw.githubusercontent.com/firebird5589/VariousScripts/refs/heads/main/UpdateWallpaper.ps1"

# Download location for UpdateWallpaper Powershell Script
$DownloadScriptLocation = "C:\InstallationFiles\UpdateWallpaper.ps1"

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

# Download Background Image and overwrite current background image file in C:\InstallationFiles
#try {
#    Invoke-WebRequest -Uri $BackgroundImage -OutFile $downloadBackgroudImageLocation -ErrorAction Stop
#    Write-Output "Successfully downloaded Background Image to C:\InstallationFiles"
#    } catch {
#    Write-Host "Failed to download Background Image to C:\InstallationFiles"
#}

# Download UpdateWallpaper.ps1 script into C:\InstallationFiles
#try {
#    Invoke-WebRequest -Uri $UpdateWallpaperURL -OutFile $DownloadScriptLocation -ErrorAction Stop
#    Write-Output "Successfully downloaded UpdateWallpaper Script to C:\InstallationFiles"
#    } catch {
#    Write-Error "Failed to download UpdateWallpaper Script to C:\InstallationFiles"
#}
