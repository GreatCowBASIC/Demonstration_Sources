@echo off
rem ESP_DIAG [COMnn] - finds out why the ESP8266 (D1 mini) does not answer. Nothing is written to the ESP.
rem Plug in the D1 mini by its own USB, close any terminal on its port. See esp_diag.ps1.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0esp_diag.ps1" %*
echo.
pause
