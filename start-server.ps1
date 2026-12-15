# Start a local static server for the day planner and print the phone URL.
$ErrorActionPreference = 'Stop'
$port = 8765
Set-Location -LiteralPath $PSScriptRoot

$ip = $null
try {
  # 优先取有默认网关的网卡（通常是正在用的 Wi-Fi / 有线网络）
  $ip = (Get-NetIPConfiguration -ErrorAction Stop |
    Where-Object { $_.IPv4DefaultGateway } |
    ForEach-Object { $_.IPv4Address.IPAddress } |
    Select-Object -First 1)
} catch { }
if (-not $ip) {
  try {
    $ip = (Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop |
      Where-Object {
        $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and
        $_.InterfaceAlias -notlike '*VMware*'
      } |
      Select-Object -First 1 -ExpandProperty IPAddress)
  } catch { }
}
if (-not $ip) { $ip = '电脑IP' }

Write-Host ''
Write-Host '=================================================='
Write-Host '  一天 · 时间规划  本地服务已启动'
Write-Host ''
Write-Host '  同一个 Wi-Fi 下，手机浏览器打开：'
Write-Host "    http://${ip}:${port}/"
Write-Host ''
Write-Host '  如果打不开：请确认电脑防火墙允许 Python，'
Write-Host '  或右键以管理员身份运行本脚本。'
Write-Host '  按 Ctrl+C 停止服务。'
Write-Host '=================================================='
Write-Host ''

$python = Get-Command python -ErrorAction SilentlyContinue
if ($python) {
  & $python.Source -m http.server $port --bind 0.0.0.0
} else {
  & py -m http.server $port --bind 0.0.0.0
}
