@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8765
set IP=电脑IP
for /f "delims=" %%i in ('powershell -NoProfile -Command "try { (Get-NetIPConfiguration -ErrorAction Stop ^| Where-Object { $_.IPv4DefaultGateway } ^| ForEach-Object { $_.IPv4Address.IPAddress } ^| Select-Object -First 1) } catch { (Get-NetIPAddress -AddressFamily IPv4 -ErrorAction Stop ^| Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and $_.InterfaceAlias -notlike '*VMware*' } ^| Select-Object -First 1 -ExpandProperty IPAddress) }"') do set IP=%%i
if "%IP%"=="" set IP=电脑IP

echo.
echo ==================================================
echo   一天 · 时间规划  本地服务已启动
echo.
echo   同一个 Wi-Fi 下，手机浏览器打开：
echo     http://%IP%:%PORT%/
echo.
echo   如果打不开：请确认电脑防火墙允许 Python，
echo   或右键本文件选择"以管理员身份运行"。
echo   按 Ctrl+C 停止服务。
echo ==================================================
echo.

where python >nul 2>nul
if %errorlevel%==0 (
  python -m http.server %PORT% --bind 0.0.0.0
) else (
  py -m http.server %PORT% --bind 0.0.0.0
)
pause
