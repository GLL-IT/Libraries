# URLs of the zip files
$GPOsZip = "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/LincsPublicPCGPO(EaseofAccess).zip"

# Download location for zip files
$downloadGPOLocation = "D:\Downloads\LincsPublicPCGPO(EaseofAccess).zip"

# Extraction location for zip files
$extractLocation = "D:\Downloads\"

# Destination for extracted GPO folder
$gpoDestination = "C:\Users\Administrator\Desktop"
$extractedGPOFolder = Join-Path $extractLocation "LincsPublicPCGPO(EaseofAccess)"

# Function to download and extract LincsPublicPCGPO .zip file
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

# Download, extract, and copy LincsPublicPCGPO folder to C:\Users\Administrator\Desktop
if (DownloadAndExtract -zipUrl $GPOsZip -downloadLocation $downloadGPOLocation -extractLocation $extractLocation) {
    try {
        Copy-Item -Path $extractedGPOFolder -Destination $gpoDestination -Recurse -Force -ErrorAction Stop
        Write-Output "Successfully copied GPO folder"
    } catch {
        Write-Host "Failed to copy GPO folder: $_"
    }
    CleanUpDownloads
}

# Run the Restore_Local_Group_Policy.vbs script to restore local group policy settings
try {
    cmd.exe /c "C:\Users\Administrator\Desktop\Restore_Local_Group_Policy.vbs" /NoLogo /B
    Write-Output "Successfully ran Restore_Local_Group_Policy.vbs script"
    } catch {
    Write-Host "Failed to run Restore_Local_Group_Policy.vbs script"
}

# Download Ease of Access shortcut from GitHub
try {
    Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/EaseofAccess.lnk" -OutFile "D:\Downloads\Ease of Access.lnk"
    Write-Output "Successfully downloaded Ease of Access shortcut"
    } catch {
    Write-Host "Failed to download Ease of Access shortcut"
}

# Copy Ease of Access shortcut to Taskbar
try {
    Copy-Item -Path "D:\Downloads\Ease of Access.lnk" -Destination "%AppData%\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar" -Force -ErrorAction Stop
    Write-Output "Successfully copied Ease of Access shortcut to Taskbar"
    } catch {
    Write-Host "Failed to copy Ease of Access shortcut to Taskbar"
}

# Download the .reg file that updates the taskbar settings
try {
    Set-Variable ProgressPreference SilentlyContinue ; Invoke-RestMethod -Uri "https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/TaskbarUpdate.reg" -OutFile D:\Downloads\TaskbarUpdate.reg
    Write-Output "Successfully downloaded TaskbarUpdate.reg"
    } catch {
    Write-Host "Failed to download TaskbarUpdate.reg"
}

# Apply the .reg file that updates the taskbar settings
try {
    Start-Process -filepath "C:\windows\regedit.exe" -argumentlist "/s D:\Downloads\TaskbarUpdate.reg"
    Write-Output "Successfully applied TaskbarUpdate.reg"
    } catch {
    Write-Host "Failed to apply TaskbarUpdate.reg"
}

# Apply the .reg file that updates the taskbar settings
try {
    Start-Process -filepath "C:\windows\regedit.exe" -argumentlist "/s D:\Downloads\TaskbarUpdate.reg"
    Write-Output "Successfully applied TaskbarUpdate.reg"
    } catch {
    Write-Host "Failed to apply TaskbarUpdate.reg"
}

# Restart the Explorer process to apply changes
try {
    Stop-Process -Name explorer -Force | Start-Process explorer.exe
    Write-Output "Restarted Explorer process"
    } catch {
    Write-Host "Failed to restart Explorer process"
}

# Remove the .reg file from D:\Downloads
try {
    Remove-Item -path D:\Downloads\TaskbarUpdate.reg
    Write-Output "Successfully removed TaskbarUpdate.reg from D:\Downloads"
    } catch {
    Write-Host "Failed to remove TaskbarUpdate.reg from D:\Downloads"
}