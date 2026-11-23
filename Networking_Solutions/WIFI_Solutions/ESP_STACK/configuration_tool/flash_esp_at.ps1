<#
flash_esp_at.ps1 - puts the ESP-AT firmware back into the ESP8266 (D1 mini) of the ESP_STACK board. Run it with
FLASH_ESP_AT.cmd (double-click).

  FLASH_ESP_AT [COMnn] [check] [yes]

    COMnn   the ESP's USB port (the D1 mini's own USB, not the PIC's console). Without it every port is tried.
    check   steps 1 to 3 only: find the tools, the firmware and the ESP. Nothing is written.
    yes     no question before the erase.

Steps:
  1  esptool: tools\esptool\esptool.exe (only that one: the script stops without it)
  2  the firmware: every file download.config names, in ESP-WROOM-02-AT-V2.3.0.0\
  3  the ESP: esptool chip-id on the port (or on each port), the chip and its MAC
  4  erase the flash (this also clears the stored UART speed, AT+UART_DEF, and the stored Wi-Fi network)
  5  write the firmware at the addresses download.config gives; esptool checks each file (Hash of data verified)

Before you start: REMOVE THE TX AND RX WIRES FROM THE ESP - D7 (GPIO13, the ESP's RX, from the PIC's RC6) and D8
(GPIO15, the ESP's TX, to the PIC's RC7); leave the 2.2k from D8 to G. Put the wires back when the flash is done.
The ESP's RST must be free: the PIC's RB4 is wired to it, and if RB4 holds it high the USB port cannot reset the ESP into
its bootloader ("No serial data received"). ESP_AT_ConfigTool_18F27Q43.gcb (23/11/2026 or later) only drives RST low and
releases it otherwise, so with it running nothing more is needed. With any other program on the PIC, take the RST wire
off or hold the PIC in reset (MCLR low, or the PICkit holding it).

After it: run ESP_AT_ConfigTool_18F27Q43.gcb, the console at 115200: "ready", then AT -> OK, AT+GMR -> AT version
2.3.0.0. Join the network again: AT+CWMODE=1, AT+CWJAP="ssid","password".

22/11/2026  First version (the commands that flashed the D1 mini on 21/11/2026)
#>
$Args2 = @($args)
$ErrorActionPreference = 'Stop'
$Here = $PSScriptRoot
$Fw = Join-Path $Here 'ESP-WROOM-02-AT-V2.3.0.0'
$Port = ''; $CheckOnly = $false; $Yes = $false
foreach ($a in $Args2) {
    if ($a -match '^(?i)COM\d+$') { $Port = $a.ToUpper() }
    elseif ($a -match '^(?i)-?check$') { $CheckOnly = $true }
    elseif ($a -match '^(?i)-?yes$') { $Yes = $true }
    elseif ($a) { Write-Host "Unknown argument: $a   (FLASH_ESP_AT [COMnn] [check] [yes])"; exit 2 }
}

$Steps = if ($CheckOnly) { 3 } else { 5 }
$Pass = 0; $Fail = 0
function Step([int]$n, [string]$what) {
    Write-Progress -Activity 'ESP-AT firmware' -Status "Step $n of $($script:Steps): $what" -PercentComplete ((($n - 1) / $script:Steps) * 100)
    Write-Host ''
    Write-Host ("[{0}/{1}] {2}" -f $n, $script:Steps, $what)
}
function Ok([string]$t)   { $script:Pass++; Write-Host "      OK    $t" -ForegroundColor Green }
function Bad([string]$t)  { $script:Fail++; Write-Host "      FAIL  $t" -ForegroundColor Red }
function Info([string]$t) { Write-Host "            $t" }
function Banner {
    $l = '#' * 74
    $t = @('', 'REMOVE THE TX AND RX WIRES FROM THE ESP', '',
           '   D7 (GPIO13, ESP RX)  -  from the PIC''s RC6 (TX)',
           '   D8 (GPIO15, ESP TX)  -  to the PIC''s RC7 (RX)', '',
           'The ESP''s RST must be free: take the RST wire off or hold the PIC',
           'in reset - not needed if the PIC runs ESP_AT_ConfigTool of',
           '23/11/2026 or later (it releases RST).', '',
           'Leave the 2.2k from D8 to G. Put the wires back when the flash is done.', '')
    Write-Host ''
    Write-Host "  $l" -ForegroundColor Yellow
    foreach ($s in $t) { Write-Host ("  ##  {0,-66}  ##" -f $s) -ForegroundColor Yellow }
    Write-Host "  $l" -ForegroundColor Yellow
}
function Finish {
    Write-Progress -Activity 'ESP-AT firmware' -Completed
    Write-Host ''
    $c = if ($script:Fail) { 'Red' } else { 'Green' }
    Write-Host ("RESULT: {0}   ({1} OK, {2} FAIL)" -f $(if ($script:Fail) { 'FAIL' } else { 'PASS' }), $script:Pass, $script:Fail) -ForegroundColor $c
    exit $(if ($script:Fail) { 1 } else { 0 })
}

# ----- 1 esptool
Step 1 'esptool'
$Exe = Join-Path $Here 'tools\esptool\esptool.exe'
if (-not (Test-Path $Exe)) {          # only the esptool of this folder: no other copy on the PC is used
    Bad "not found: $Exe"
    Info 'Espressif''s standalone esptool.exe must be in tools\esptool\ (github.com/espressif/esptool/releases,'
    Info 'esptool-v5.6.0-windows-amd64.zip: esptool.exe)'
    Finish
}
$Tool = @($Exe); $ToolName = $Exe
function Esptool([string[]]$a) {
    $exe = $script:Tool[0]; $pre = @($script:Tool | Select-Object -Skip 1)
    $prev = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    $out = & $exe @pre @a 2>&1 | ForEach-Object { "$_" }
    $code = $LASTEXITCODE; $ErrorActionPreference = $prev
    [pscustomobject]@{ Code = $code; Lines = @($out) }
}
$v = Esptool @('version')
if ($v.Code -ne 0) { Bad "$ToolName does not run: $($v.Lines | Select-Object -Last 1)"; Info 'pip install esptool'; Finish }
Ok ("{0}  (version {1})" -f $ToolName, ($v.Lines | Where-Object { $_ -match '^\d+\.\d+' } | Select-Object -First 1))

# ----- 2 the firmware
Step 2 'the firmware (ESP-AT v2.3.0.0 for ESP-WROOM-02 / ESP8266, 2 MB)'
$cfg = Join-Path $Fw 'download.config'
if (-not (Test-Path $cfg)) { Bad "not found: $cfg"; Finish }
$tok = (Get-Content $cfg -Raw).Trim() -split '\s+'
$Opts = @(); $Images = @()
for ($i = 0; $i -lt $tok.Count; $i++) {
    if ($tok[$i] -like '--*') { $Opts += ($tok[$i] -replace '_', '-'); $Opts += $tok[$i + 1]; $i++ }
    else { $Images += [pscustomobject]@{ Addr = $tok[$i]; File = $tok[$i + 1] }; $i++ }
}
$Images = @($Images | Sort-Object { [Convert]::ToInt32(($_.Addr -replace '^0x', ''), 16) })
$missing = 0
foreach ($im in $Images) {
    $p = Join-Path $Fw ($im.File -replace '/', '\')
    if (Test-Path $p) { Info ("{0,-9} {1,8} bytes  {2}" -f $im.Addr, (Get-Item $p).Length, $im.File) }
    else { $missing++; Info ("{0,-9} MISSING        {1}" -f $im.Addr, $im.File) }
}
if ($missing) { Bad "$missing of $($Images.Count) files missing"; Finish }
Ok ("{0} files, {1}" -f $Images.Count, ($Opts -join ' '))

# ----- 3 the ESP
Step 3 'the ESP'
$ports = if ($Port) { @($Port) } else { @([IO.Ports.SerialPort]::GetPortNames() | Sort-Object { [int]($_ -replace '\D', '') } -Unique) }
$Found = $null
foreach ($p in $ports) {
    Write-Host ("            {0,-6} " -f $p) -NoNewline
    $r = Esptool @('--port', $p, 'chip-id')
    $chip = ($r.Lines | Where-Object { $_ -match 'Chip type:|Chip is' } | Select-Object -First 1)
    $mac  = ($r.Lines | Where-Object { $_ -match '^MAC:' } | Select-Object -First 1)
    if ($r.Code -eq 0 -and $chip) {
        Write-Host ("{0}  MAC {1}" -f ($chip -replace '.*:\s*', ''), ($mac -replace '^MAC:\s*', ''))
        if (-not $Found) { $Found = $p }
        if (-not $Port) { break }
    } else {
        $why = ($r.Lines | Where-Object { $_ -match 'error|denied|busy|No serial data|Invalid head' } | Select-Object -First 1)
        Write-Host ("no ESP ({0})" -f (($why -replace '^A fatal error occurred:\s*', '') -replace '\s+', ' '))
    }
}
if (-not $Found) {
    Bad 'no ESP found'
    Info 'Is the ESP''s RST free (RST wire off, the PIC in reset, or ESP_AT_ConfigTool of 23/11/2026 or later running)?'
    Info 'Is the D1 mini plugged in by its own USB, and no terminal holding its port?'
    Finish
}
Ok "the ESP is on $Found"
if ($CheckOnly) { Info 'check only: nothing written'; Finish }

if (-not $Yes) {
    Banner
    Write-Host ''
    Write-Host "      The flash of the ESP on $Found is erased: its stored Wi-Fi network and UART speed go too." -ForegroundColor Yellow
    $ans = Read-Host '      TX and RX wires off the ESP, its RST free? Type Y to go on'
    if ($ans -notmatch '^(?i)y') { Bad 'stopped: nothing written'; Finish }
}

# ----- 4 erase
Step 4 "erase the flash on $Found"
$ok = $null
foreach ($Baud in '460800', '115200') {          # 115200 if the fast link fails ("Unable to verify flash chip connection")
    $r = Esptool @('--port', $Found, '--baud', $Baud, 'erase-flash')
    $ok = $r.Lines | Where-Object { $_ -match 'erased successfully|Chip erase completed' } | Select-Object -First 1
    if ($r.Code -eq 0 -and $ok) { break }
    Info ("at {0}: {1}" -f $Baud, ((($r.Lines | Where-Object { $_ -match 'error' } | Select-Object -Last 1) -replace '^A fatal error occurred:\s*', '') -replace '\(.*', '').Trim())
    $ok = $null
}
if ($ok) { Ok ("{0} (at {1})" -f $ok.Trim(), $Baud) } else { Bad 'the erase failed at 460800 and at 115200'; Info 'Is the ESP''s RST still free? Try another USB cable or port'; Finish }

# ----- 5 write
Step 5 "write ESP-AT v2.3.0.0 on $Found"
$a = @('--port', $Found, '--baud', $Baud, 'write-flash') + $Opts      # the speed the erase worked at
foreach ($im in $Images) { $a += $im.Addr; $a += (Join-Path $Fw ($im.File -replace '/', '\')) }
$r = Esptool $a
$wrote = @($r.Lines | Where-Object { $_ -match '^Wrote ' })
$hash  = @($r.Lines | Where-Object { $_ -match 'Hash of data verified' })
foreach ($w in $wrote) { Info ($w -replace '\s+', ' ').Trim() }
if ($r.Code -eq 0 -and $hash.Count -eq $Images.Count) {
    Ok ("{0} of {0} files written and verified" -f $Images.Count)
    Info 'Now: put the TX and RX wires back (D7 to RC6, D8 to RC7)'
    Info 'Then: run ESP_AT_ConfigTool_18F27Q43 (the console, 115200): ready, AT -> OK, AT+GMR -> 2.3.0.0'
    Info 'Then join the network again: AT+CWMODE=1, AT+CWJAP="ssid","password"'
} else {
    Bad ("{0} of {1} files verified (exit {2}): {3}" -f $hash.Count, $Images.Count, $r.Code, (($r.Lines | Select-Object -Last 2) -join ' / '))
}
Finish
