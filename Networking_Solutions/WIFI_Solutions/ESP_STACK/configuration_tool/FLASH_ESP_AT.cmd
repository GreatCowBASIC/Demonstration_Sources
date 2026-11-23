@echo off
rem FLASH_ESP_AT [COMnn] [check] [yes] - puts the ESP-AT v2.3.0.0 firmware back into the ESP8266 (D1 mini).
rem Without COMnn every port is tried. "check" finds the tools, firmware and ESP only. See flash_esp_at.ps1 and README.md.
echo.
echo  ##########################################################################
echo  ##                                                                      ##
echo  ##   BEFORE FLASHING: REMOVE THE TX AND RX WIRES FROM THE ESP           ##
echo  ##                                                                      ##
echo  ##      D7 (GPIO13, ESP RX)  -  from the PIC's RC6 (TX)                 ##
echo  ##      D8 (GPIO15, ESP TX)  -  to the PIC's RC7 (RX)                   ##
echo  ##                                                                      ##
echo  ##   Leave the 2.2k from D8 to G in place.                              ##
echo  ##                                                                      ##
echo  ##   The ESP's RST must be free: take the RST wire off or hold the PIC  ##
echo  ##   in reset - not needed if the PIC runs ESP_AT_ConfigTool of         ##
echo  ##   23/11/2026 or later (it releases RST).                             ##
echo  ##                                                                      ##
echo  ##   Put the wires back when the flash is done.                         ##
echo  ##                                                                      ##
echo  ##########################################################################
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0flash_esp_at.ps1" %*
echo.
pause
