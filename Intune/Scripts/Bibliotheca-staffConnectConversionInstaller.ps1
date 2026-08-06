# Variables for Soprano installation and configuration
$BibliothecaProgramDataLocation = "C:\ProgramData\bibliotheca\"
$DataTagFormatSettingsFileLocation = "C:\Program Files (x86)\bibliotheca\Common\TagManager(PM)\"

# Get the path of the current script
$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path

# Install staffConnect Conversion Setup
Start-Process -Wait -FilePath "staffConnect_conversion_setup.exe" -ArgumentList "/S /v/qn" -PassThru

#  Copy bibliotheca files to ProgramData folder
Copy-Item "$ScriptPath\bibliotheca\*" -Recurse -Destination $BibliothecaProgramDataLocation -Force

# Copy Data Tag Format Settings file to the TagManager(PM) folder
Copy-Item "$ScriptPath\TDFMConfiguration.xml" -Destination $DataTagFormatSettingsFileLocation -Force