<#  
Windows 10 update integrator
Run as Administrator.  
#>

$Config = Get-Content "$PSScriptRoot\config.json" | ConvertFrom-Json

$isoPath    = $Config.IsoPath
$mountPath  = $Config.MountDir
$workDir    = $Config.WorkDir
$updateDir  = $Config.UpdateDir
$outputIso  = $Config.OutputIso
$oscdimg    = $Config.OscdimgPath

Write-Host "=== Extracting ISO ==="
New-Item -ItemType Directory -Force -Path $workDir | Out-Null
Mount-DiskImage -ImagePath $isoPath
$isoDrive = (Get-Volume | Where-Object { $_.DriveType -eq 'CD-ROM' -and $_.FileSystemLabel -like '*WIN*' }).DriveLetter + ":"
robocopy "$isoDrive\" "$workDir\" /E | Out-Null
Dismount-DiskImage -ImagePath $isoPath

Write-Host "=== Mounting install.wim ==="
New-Item -ItemType Directory -Force -Path $mountPath | Out-Null
$wimPath = "$workDir\sources\install.wim"
Dism /Mount-Wim /WimFile:$wimPath /Index:1 /MountDir:$mountPath

Write-Host "=== Adding updates ==="
Get-ChildItem -Path $updateDir -Include *.msu,*.cab -Recurse | ForEach-Object {
    Write-Host "Integrating $($_.Name)"
    Dism /Image:$mountPath /Add-Package /PackagePath:$_.FullName
}

Write-Host "=== Cleaning image ==="
Dism /Image:$mountPath /Cleanup-Image /StartComponentCleanup /ResetBase

Write-Host "=== Committing ==="
Dism /Unmount-Wim /MountDir:$mountPath /Commit
Remove-Item $mountPath -Recurse -Force

Write-Host "=== Building ISO ==="
$bootFile = "$workDir\boot\etfsboot.com"
& "$oscdimg" -m -u2 -b"$bootFile" $workDir $outputIso

Write-Host "=== Complete: $outputIso ==="
