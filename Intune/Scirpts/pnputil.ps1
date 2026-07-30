$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path

pnputil.exe /add-driver "$ScriptPath\W10_x86\feigidusb.inf" /subdirs /install
pnputil.exe /add-driver "$ScriptPath\W10_x64\feigidusb.inf" /subdirs /install

Copy-Item "$ScriptPath\feusb_dll_x64\feusb.dll" `
    -Destination "$env:SystemRoot\System32" `
    -Force

exit $LASTEXITCODE