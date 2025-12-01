$username = 'User'
$password = 'U53r'
$securePassword = ConvertTo-SecureString $password -AsPlainText -Force
$credential = New-Object System.Management.Automation.PSCredential ($username, $securePassword)

Invoke-Command -ComputerName localhost -Credential $credential -ScriptBlock {
#Remove PaperCut Queues
#Remove-Printer -Name "\\192.168.1.11\GLL_Libraries_B&W"
#Remove-Printer -Name "\\192.168.1.11\GLL_Libraries_Colour"

#Turn off "Allow Windows to manage my default Printer" option:
Set-ItemProperty -Path "HKCU:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows" -Name "LegacyDefaultPrinterMode" -Value 1
}
