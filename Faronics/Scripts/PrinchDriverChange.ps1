try {
      Set-Printer -Name "*Library Public*" -DriverName "Princh Cloud Printer (ISO)" -Verbose -ErrorAction Stop
      Write-Output "Sucessfully changed Princh Driver to ISO"
    } catch {
      Write-Host "Failed to change Princh Driver to ISO"
  }
