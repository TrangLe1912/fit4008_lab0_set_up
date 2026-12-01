# Kiem tra tuy chon; khong thay doi cau hinh.
param([int]$Port = 1433)
if (Get-Command git -ErrorAction SilentlyContinue) { git --version } else { Write-Output "Git: not found" }
Get-Service -Name 'MSSQL*' -ErrorAction SilentlyContinue | Select-Object Name,Status
if ($PSBoundParameters.ContainsKey("Port")) {
    Test-NetConnection -ComputerName localhost -Port $Port
} else {
    Write-Output "Da bo qua kiem tra TCP. Chi truyen -Port voi cong da cau hinh khi can."
}
