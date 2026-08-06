$printer = Get-Printer -Name Epson* | Select-Object -First 1
$printername = $printer.Name

# Set default printer to Epson
RUNDLL32 PRINTUI.DLL,PrintUIEntry /y /n $printername

# Set ShareName for printer
Set-Printer -Name $printername -Shared $true -ShareName $printername