<#  Create bootable USB from ISO.  Requires Rufus or PowerShell DiskPart  #>
$Config = Get-Content "$PSScriptRoot\config.json" | ConvertFrom-Json
$iso = $Config.OutputIso
$usb = $Config.UsbDrive

Write-Host "Formatting $usb and writing ISO..."
# Warning: wipes drive
diskpart /s ([ScriptBlock]::Create(@"
select volume $usb
clean
create partition primary
format fs=ntfs quick
assign
active
exit
"@))

Write-Host "Copying files..."
Mount-DiskImage -ImagePath $iso
$isoDrive = (Get-Volume | Where-Object { $_.DriveType -eq 'CD-ROM' }).DriveLetter + ":"
robocopy "$isoDrive\" "$usb\" /E
Dismount-DiskImage -ImagePath $iso

Write-Host "USB ready at $usb"
