# Kiem tra tuy chon; khong thay doi cau hinh.
param([string]$Server = "", [int]$Port = 1433)
if (Get-Command git -ErrorAction SilentlyContinue) { git --version } else { Write-Output "Git: not found" }
Get-Service -Name 'MSSQL*' -ErrorAction SilentlyContinue | Select-Object Name,Status
if ($Server) { Test-NetConnection -ComputerName $Server -Port $Port }
