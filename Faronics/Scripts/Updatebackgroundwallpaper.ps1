# URLs of the Background Image file
$BackgroundImage = "https://raw.githubusercontent.com/firebird5589/VariousFiles/refs/heads/main/Bromley%20Libraries%20-%20PublicPCDesktopBackGround.jpeg"

# Download locations for Background Image
$downloadBackgroudImageLocation = "C:\Installation Files\Bromley Libraries - PublicPCDesktopBackGround.jpg"

# URL for UpdateWallpaper Powershell Script
$UpdateWallpaperURL = "https://raw.githubusercontent.com/firebird5589/VariousScripts/refs/heads/main/UpdateWallpaper.ps1"

# Download location for UpdateWallpaper Powershell Script
$DownloadScriptLocation = "C:\Installation Files\UpdateWallpaper.ps1"

# Download Background Image and overwrite current background image file in C:\InstallationFiles
try {
    Invoke-WebRequest -Uri $BackgroundImage -OutFile $downloadBackgroudImageLocation -ErrorAction Stop
    Write-Output "Successfully downloaded Background Image to C:\InstallationFiles"
    } catch {
    Write-Host "Failed to download Background Image to C:\InstallationFiles"
}

# Download UpdateWallpaper.ps1 script into C:\InstallationFiles
try {
    Invoke-WebRequest -Uri $UpdateWallpaperURL -OutFile $DownloadScriptLocation -ErrorAction Stop
    Write-Output "Successfully downloaded UpdateWallpaper Script to C:\InstallationFiles"
    } catch {
    Write-Host "Failed to download UpdateWallpaper Script to C:\InstallationFiles"
}
