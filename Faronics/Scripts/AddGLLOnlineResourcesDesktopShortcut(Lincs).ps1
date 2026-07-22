# Download better.ico files to C:\Installation Files
try {
    Invoke-WebRequest -Uri https://raw.githubusercontent.com/GLL-IT/Libraries/refs/heads/main/Faronics/Files/Better.ico -OutFile "C:\InstallationFiles\Better.ico" -ErrorAction Stop
    Write-Output "Successfully downloaded better.ico files to C:\InstallationFiles"
    } catch {
    Write-Host "Failed to download better.ico files to C:\InstallationFiles"
}

# Download Learning and Research URL to C:\Users\User\Desktop\
try {
    Invoke-WebRequest -Uri https://raw.githubusercontent.com/GLL-IT/Libraries/refs/heads/main/Faronics/Files/OnlineResources.url -OutFile "C:\Users\Administrator\Desktop\Online Resources.url" -ErrorAction Stop
    Write-Output "Successfully copied Online Resources URL to C:\Users\User\Desktop"
    } catch {
    Write-Host "Failed to copy Online Resources URL to C:\Users\User\Desktop"
}