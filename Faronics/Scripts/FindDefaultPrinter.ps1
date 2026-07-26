Get-CimInstance Win32_Printer | Where-Object {$_.Default -eq $true} | Format-Table Name -AutoSize
