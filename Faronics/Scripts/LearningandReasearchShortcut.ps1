# Download better.ico files to C:\Installation Files
try {
    Invoke-WebRequest -Uri https://github.com/GLL-IT/Libraries/raw/refs/heads/main/Faronics/Files/better.ico -OutFile "C:\Installation Files\better.ico" -ErrorAction Stop
    Write-Output "Successfully downloaded voting.ico files to C:\Installation Files"
    } catch {
    Write-Host "Failed to download voting.ico files to C:\Installation Files"
}

# Download better.ico files to C:\Installation Files
try {
    Invoke-WebRequest -Uri https://raw.githubusercontent.com/GLL-IT/Libraries/refs/heads/main/Faronics/Files/Better.ico -OutFile "C:\InstallationFiles\Better.ico" -ErrorAction Stop
    Write-Output "Successfully downloaded better.ico files to C:\InstallationFiles"
    } catch {
    Write-Host "Failed to download better.ico files to C:\InstallationFiles"
}

# Download Learning and Research URL to C:\Users\User\Desktop\
try {
    Invoke-WebRequest -Uri https://raw.githubusercontent.com/GLL-IT/Libraries/refs/heads/main/Faronics/Files/LearningandResearch.url -OutFile "C:\Users\User\Desktop\Learning&Research.url" -ErrorAction Stop
    Write-Output "Successfully copied LearningandResearch URL to C:\Users\User\Desktop"
    } catch {
    Write-Host "Failed to copy LearningandReasearch URL to C:\Users\User\Desktop"
}