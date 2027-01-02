# ==========================================
# WINDOWS SYSTEM INVENTORY PROJECT
# ==========================================

Write-Host "`n===== SYSTEM INFORMATION ====="

$Computer = Get-ComputerInfo

$Computer | Select-Object CsName, WindowsProductName, WindowsVersion |
Format-List


# ==========================================
# NETWORK INFORMATION
# ==========================================

Write-Host "`n===== NETWORK INFORMATION ====="

Get-NetIPConfiguration | Format-List


# ==========================================
# DISK INFORMATION
# ==========================================

Write-Host "`n===== DISK INFORMATION ====="

$Disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

$Disks | Select-Object DeviceID, VolumeName,
@{Name="TotalSizeGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
@{Name="FreeSpaceGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
@{Name="UsedSpaceGB";Expression={[math]::Round(($_.Size - $_.FreeSpace) / 1GB, 2)}} |
Format-Table -AutoSize


# ==========================================
# RUNNING SERVICES
# ==========================================

Write-Host "`n===== RUNNING SERVICES ====="

Get-Service |
Where-Object {$_.Status -eq "Running"} |
Select-Object Name, DisplayName, Status |
Format-Table -AutoSize


# ==========================================
# RUNNING PROCESSES
# ==========================================

Write-Host "`n===== TOP 10 RUNNING PROCESSES ====="

$Processes = Get-Process |
Sort-Object CPU -Descending |
Select-Object -First 10 ProcessName, CPU, Id

$Processes | Format-Table -AutoSize


# ==========================================
# EXPORT PROCESS INFORMATION
# ==========================================

Write-Host "`n===== EXPORTING INFORMATION ====="

$Processes |
Export-Csv ".\Processes.csv" -NoTypeInformation

Write-Host "Process information saved to Processes.csv"


# ==========================================
# PROJECT COMPLETE
# ==========================================

Write-Host "`n===== INVENTORY COMPLETE ====="