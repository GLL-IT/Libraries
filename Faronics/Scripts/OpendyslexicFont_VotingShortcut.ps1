# URLs of the zip files
$OpenDyslexicfontZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/OpenDyslexic(Windows).zip"
$RegistertovoteZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/Registertovote.zip"

# Download locations for zip files
$downloadOpenDyslexicfontLocation = "D:\Downloads\OpenDyslexic(Windows).zip"
$downloadRegistertovoteLocation = "D:\Downloads\Registertovote.zip"

# Extraction location for zip files
$extractLocation = "D:\Downloads\Files\"

# Cleanup Downloads Folder
$DownloadsFolder = "D:\Downloads"

# Item locations
$OpenDyslexicfontLocation = "C:\Windows\Fonts\"
$RegistertovoteLocation = "C:\Users\User\Desktop"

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
        Get-ChildItem -Path $DownloadsFolder -File -Recurse | ForEach-Object { $_.Delete() }
        Write-Output "Successfully cleaned up downloads"
    } catch {
        Write-Host "Failed to clean up downloads: $_"
    }
}

# Download, extract, and clean up for OpenDyslexicfont
if (DownloadAndExtract -zipUrl $OpenDyslexicfontZip -downloadLocation $downloadOpenDyslexicfontLocation -extractLocation $extractLocation) {
    try {
        Copy-Item -Path "$extractLocation\*" -Destination $OpenDyslexicfontLocation -Recurse -Force -ErrorAction Stop -Verbose
        Write-Output "Successfully copied OpenDyslexicfont"
    } catch {
        Write-Host "Failed to copy OpenDyslexicfont: $_"
    
    }
    CleanUpDownloads
}

#Might be needed to register the Font
function WriteLog
{
Param ([string]$LogString)
$Stamp = (Get-Date).toString("yyyy/MM/dd HH:mm:ss")
$LogMessage = "$Stamp $LogString"
Add-content $LogFile -value $LogMessage
}
$Logfile = "D:\Downloads\posh_font_install.log"
$SourceFolder = "D:\Downloads\Files"
Add-Type -AssemblyName System.Drawing
$WindowsFonts = [System.Drawing.Text.PrivateFontCollection]::new()
Get-ChildItem -Path $SourceFolder -Include *.ttf, *.otf -Recurse -File |
Copy-Item -Destination "$env:SystemRoot\Fonts" -Force -Confirm:$false -PassThru |
ForEach-Object {
WriteLog "Installing font file $_.name"
$WindowsFonts.AddFontFile($_.fullname)
$RegistryValue = @{
Path = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts'
Name = $WindowsFonts.Families[-1].Name
Value = $_.Fullname
}
$RemoveRegistry = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Fonts"
Remove-ItemProperty -name $($WindowsFonts.Families[-1].Name) -path $RemoveRegistry
New-ItemProperty @RegistryValue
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
