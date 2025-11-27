param(
  [string]$Share = "\\DESKTOP-PEPE\registro",
  [string]$Room  = "LABO-101"
)

# Coleta de informações
$pc   = $env:COMPUTERNAME
$user = $env:USERNAME
$ip   = (Get-NetIPAddress -AddressFamily IPv4 |
        Where-Object { $_.IPAddress -notlike "169.254.*" -and $_.IPAddress -ne "127.0.0.1" } |
        Select-Object -First 1).IPAddress
$os   = (Get-CimInstance Win32_OperatingSystem).Caption
$ram  = "{0:N1} GB" -f ((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
$disk = "{0:N1} GB" -f ((Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'").Size / 1GB)
$ts   = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")

# Monta objeto com dados
$data = @{
  pc   = $pc
  user = $user
  ip   = $ip
  os   = $os
  ram  = $ram
  disk = $disk
  room = $Room
  ts   = $ts
}

# Salva JSON no compartilhamento SMB
$path = Join-Path $Share "$pc.json"
$data | ConvertTo-Json | Set-Content -Path $path -Encoding UTF8
