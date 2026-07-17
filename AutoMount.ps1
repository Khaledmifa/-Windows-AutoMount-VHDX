# Auto-Mount VHD/VHDX Script for Windows
# Author: [https://github.com/Khaledmifa]

# Change the path below to the exact location of your VHDX file
$vhdPath = "C:\Virtuele Datenträger\Umschulung.vhdx"

# Mount the virtual drive
Mount-DiskImage -ImagePath $vhdPath

Write-Host "VHDX successfully mounted!"
