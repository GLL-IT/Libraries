# URLs of the zip files
$OpenDyslexicfontZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/OpenDyslexic(Windows).zip"
$RegistertovoteZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/Registertovote.zip"

# Download locations for zip files
$downloadOpenDyslexicfontLocation = "D:\Downloads\OpenDyslexic(Windows).zip"
$downloadRegistertovoteLocation = "D:\Downloads\Registertovote.zip"

# Extraction location for zip files
$extractLocation = "D:\Downloads\Files\"

# Cleanup Downloads Folder
$DownloadsFolder = "D:\Downloads\"

# Item locations
$OpenDyslexicfontLocation = "C:\Windows\Fonts\"
$RegistertovoteLocation = "C:\Users\User\Desktop"

# Function to download and extract Zip files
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
        Get-ChildItem -Path $DownloadsFolder -Recurse -Force | Remove-Item -Recurse -Force
        Write-Output "Successfully cleaned up downloads"
    } catch {
        Write-Host "Failed to clean up downloads: $_"
    }
}

# Download, extract OpenDyslexicfont
if (DownloadAndExtract -zipUrl $OpenDyslexicfontZip -downloadLocation $downloadOpenDyslexicfontLocation -extractLocation $extractLocation) {
    try {
        Copy-Item -Path "$extractLocation\*" -Destination $OpenDyslexicfontLocation -Recurse -Force -ErrorAction Stop
        Write-Output "Successfully copied OpenDyslexicfont"
    } catch {
        Write-Host "Failed to copy OpenDyslexicfont: $_"
        }
}

# Copy over Fonts, add Registry entries and clean up D:\Downloads
$FontFolder = "D:\Downloads\Files"
$FontItem = Get-Item -Path $FontFolder
$FontList = Get-ChildItem -Path "$FontItem\*" -Include ('*.fon','*.otf','*.ttc','*.ttf')

foreach ($Font in $FontList) {
        Write-Host 'Installing font -' $Font.BaseName
        Copy-Item $Font "C:\Windows\Fonts"
        New-ItemProperty -Name $Font.BaseName -Path "HKLM:\Software\Microsoft\Windows NT\CurrentVersion\Fonts" -PropertyType string -Value $Font.name 
        }
        CleanUpDownloads

# Download voting.ico files to C:\Installation Files
try {
    Invoke-WebRequest -Uri https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/voting.ico -OutFile "C:\Installation Files\voting.ico" -ErrorAction Stop
    Write-Output "Successfully downloaded voting.ico files to C:\Installation Files"
    } catch {
    Write-Host "Failed to download voting.ico files to C:\Installation Files"
}


# Download Register to vote URL to C:\Users\User\Desktop\
try {
    Invoke-WebRequest -Uri https://raw.githubusercontent.com/GLL-IT/Libraries/refs/heads/main/Faronics/Files/Register%20to%20vote.url -OutFile "C:\Users\User\Desktop\Register to vote.url" -ErrorAction Stop
    Write-Output "Successfully copied Registertovote URL to C:\Users\User\Desktop"
    } catch {
    Write-Host "Failed to download Background Image to C:\InstallationFiles"
}
