@echo off
chcp 65001 >nul
title 放行 TCP 8765（需要管理员权限）

netsh advfirewall firewall delete rule name="EnvTelemetry 8765" >nul 2>&1
netsh advfirewall firewall add rule name="EnvTelemetry 8765" dir=in action=allow protocol=TCP localport=8765
echo.
if errorlevel 1 (
  echo [失败] 权限不足。请右键本文件 -^> 以管理员身份运行
) else (
  echo [完成] 已放行 TCP 8765 入站
  echo 手机访问: http://10.3.111.85:8765/  (手机与电脑需在同一 Wi-Fi/热点)
)
echo.
pause
