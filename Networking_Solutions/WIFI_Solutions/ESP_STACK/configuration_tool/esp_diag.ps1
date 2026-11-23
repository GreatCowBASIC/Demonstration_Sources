<#
esp_diag.ps1 - finds out why the ESP8266 (D1 mini) of the ESP_STACK board does not answer. Nothing is written to the
ESP. Run it with ESP_DIAG.cmd (double-click).

  ESP_DIAG [COMnn]

    COMnn   the D1 mini's own USB port. Without it every port is tried.

Steps:
  1  esptool: tools\esptool\esptool.exe
  2  the ESP: esptool chip-id - the chip answers its boot ROM, and its MAC
  3  the firmware in the ESP: esptool verify-flash - each file of ESP-WROOM-02-AT-V2.3.0.0 against the ESP's flash
  4  the start-up: the ESP is reset by the USB port and its start-up text (74880 bps, the D1 mini's TX) is shown and
     checked: the boot ROM, the second stage bootloader, the AT firmware

The ESP's RST must be free (the RST wire off, the PIC in reset, or ESP_AT_ConfigTool of 23/11/2026 or later running).
D7 and D8 may stay connected: nothing here uses them.

23/11/2026  First version
#>
$Args2 = @($args)
$ErrorActionPreference = 'Stop'
$Here = $PSScriptRoot
$Fw = Join-Path $Here 'ESP-WROOM-02-AT-V2.3.0.0'
$Port = ''
foreach ($a in $Args2) {
    if ($a -match '^(?i)COM\d+$') { $Port = $a.ToUpper() }
    elseif ($a) { Write-Host "Unknown argument: $a   (ESP_DIAG [COMnn])"; exit 2 }
}

$Steps = 4
$Pass = 0; $Fail = 0
function Step([int]$n, [string]$what) {
    Write-Progress -Activity 'ESP diagnosis' -Status "Step $n of $($script:Steps): $what" -PercentComplete ((($n - 1) / $script:Steps) * 100)
    Write-Host ''
    Write-Host ("[{0}/{1}] {2}" -f $n, $script:Steps, $what)
}
function Ok([string]$t)   { $script:Pass++; Write-Host "      OK    $t" -ForegroundColor Green }
function Bad([string]$t)  { $script:Fail++; Write-Host "      FAIL  $t" -ForegroundColor Red }
function Info([string]$t) { Write-Host "            $t" }
function Finish {
    Write-Progress -Activity 'ESP diagnosis' -Completed
    Write-Host ''
    $c = if ($script:Fail) { 'Red' } else { 'Green' }
    Write-Host ("RESULT: {0}   ({1} OK, {2} FAIL)" -f $(if ($script:Fail) { 'FAIL' } else { 'PASS' }), $script:Pass, $script:Fail) -ForegroundColor $c
    exit $(if ($script:Fail) { 1 } else { 0 })
}
function Esptool([string[]]$a) {
    $prev = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    $out = & $script:Exe @a 2>&1 | ForEach-Object { "$_" }
    $code = $LASTEXITCODE; $ErrorActionPreference = $prev
    [pscustomobject]@{ Code = $code; Lines = @($out) }
}

# ----- 1 esptool
Step 1 'esptool'
$Exe = Join-Path $Here 'tools\esptool\esptool.exe'
if (-not (Test-Path $Exe)) { Bad "not found: $Exe"; Finish }
$v = Esptool @('version')
if ($v.Code -ne 0) { Bad "$Exe does not run"; Finish }
Ok ("esptool {0}" -f ($v.Lines | Where-Object { $_ -match '^\d+\.\d+' } | Select-Object -First 1))

# ----- 2 the ESP
Step 2 'the ESP (its boot ROM, through the D1 mini''s USB)'
$ports = if ($Port) { @($Port) } else { @([IO.Ports.SerialPort]::GetPortNames() | Sort-Object { [int]($_ -replace '\D', '') } -Unique) }
$Found = $null
foreach ($p in $ports) {
    Write-Host ("            {0,-6} " -f $p) -NoNewline
    $r = Esptool @('--port', $p, 'chip-id')
    $chip = ($r.Lines | Where-Object { $_ -match 'Chip type:|Chip is' } | Select-Object -First 1)
    $mac  = ($r.Lines | Where-Object { $_ -match '^MAC:' } | Select-Object -First 1)
    if ($r.Code -eq 0 -and $chip) {
        Write-Host ("{0}  MAC {1}" -f ($chip -replace '.*:\s*', ''), ($mac -replace '^MAC:\s*', ''))
        $Found = $p; break
    }
    $why = ($r.Lines | Where-Object { $_ -match 'error|denied|busy|No serial data|Invalid head' } | Select-Object -First 1)
    Write-Host ("no ESP ({0})" -f (($why -replace '^.*A fatal error occurred:\s*', '') -replace '\s+', ' '))
}
if (-not $Found) {
    Bad 'no ESP found'
    Info 'Invalid head of packet: the ESP started its firmware instead of its bootloader - its RST or D3 (GPIO0) is held'
    Info 'No serial data received: not the ESP''s port, or its RST is held high (take the RST wire off, or hold the PIC in reset)'
    Info 'Busy: a terminal has the port open - close it'
    Finish
}
Ok "the ESP is on $Found"

# ----- 3 the firmware in the ESP
Step 3 'the firmware in the ESP (verify-flash: the ESP''s flash against each file)'
$tok = (Get-Content (Join-Path $Fw 'download.config') -Raw).Trim() -split '\s+'
$Opts = @(); $Images = @()
for ($i = 0; $i -lt $tok.Count; $i++) {
    if ($tok[$i] -like '--*') { $Opts += ($tok[$i] -replace '_', '-'); $Opts += $tok[$i + 1]; $i++ }
    else { $Images += [pscustomobject]@{ Addr = $tok[$i]; File = $tok[$i + 1] }; $i++ }
}
$Images = @($Images | Sort-Object { [Convert]::ToInt32(($_.Addr -replace '^0x', ''), 16) })
$good = 0
foreach ($im in $Images) {
    $r = Esptool (@('--port', $Found, '--baud', '115200', 'verify-flash') + $Opts + @($im.Addr, (Join-Path $Fw ($im.File -replace '/', '\'))))
    if ($r.Code -eq 0 -and ($r.Lines -match 'verify OK|digest matched')) { $good++; Info ("{0,-9} same       {1}" -f $im.Addr, $im.File) }
    else {
        $why = ($r.Lines | Where-Object { $_ -match 'differ|FAILED|error' } | Select-Object -First 1)
        Info ("{0,-9} DIFFERENT  {1}   {2}" -f $im.Addr, $im.File, ($why -replace '^.*A fatal error occurred:\s*', '').Trim())
    }
}
if ($good -eq $Images.Count) { Ok "all $good files are in the ESP as they should be" }
else { Bad ("{0} of {1} files differ: flash the firmware again (FLASH_ESP_AT.cmd)" -f ($Images.Count - $good), $Images.Count) }

# ----- 4 the start-up
Step 4 'the start-up (the ESP reset by the USB port, its start-up text at 74880 bps)'
$sp = New-Object IO.Ports.SerialPort $Found, 74880, 'None', 8, 'One'
$sp.ReadTimeout = 50
try { $sp.Open() } catch { Bad "cannot open $Found ($($_.Exception.Message))"; Finish }
$sp.DtrEnable = $false; $sp.RtsEnable = $true      # RTS: the ESP's RST low (the D1 mini's reset circuit)
Start-Sleep -Milliseconds 100
$sp.DiscardInBuffer()
$sp.RtsEnable = $false                             # released: the ESP starts from its flash (D3 / GPIO0 high)
$buf = New-Object System.Collections.Generic.List[byte]
$t = [Diagnostics.Stopwatch]::StartNew()
while ($t.ElapsedMilliseconds -lt 4000) {
    $n = $sp.BytesToRead
    if ($n) { $b = New-Object byte[] $n; [void]$sp.Read($b, 0, $n); $buf.AddRange($b) } else { Start-Sleep -Milliseconds 20 }
}
$sp.Close()
$text = -join ($buf | ForEach-Object { if ($_ -eq 10 -or ($_ -ge 32 -and $_ -lt 127)) { [char]$_ } elseif ($_ -eq 13) { '' } else { '.' } })
$lines = @($text -split "`n" | Where-Object { $_.Trim() })
Info ("{0} bytes in 4 s:" -f $buf.Count)
foreach ($l in $lines | Select-Object -First 60) { Write-Host "            | $l" -ForegroundColor DarkCyan }
if ($lines.Count -gt 60) { Info "| ... ($($lines.Count - 60) more lines)" }

$rom   = $text -match 'ets Jan|rst cause'
$boot2 = $text -match 'boot:|2nd stage|bootloader'
$app   = $text -match 'Loaded app|esp-at|AT version|main_task|cpu_start|app_main'
$errs  = @($lines | Where-Object { $_ -match '^E \(|invalid|error|fail|abort|panic|exception|wdt' })
Info ''
if ($buf.Count -eq 0) { Bad 'nothing at all: the ESP did not reset, or does not run (its RST held, or no power)' }
else {
    if ($rom)   { Ok 'the boot ROM starts (ets ..., rst cause)' } else { Bad 'no boot ROM text: is this the D1 mini''s port?' }
    if ($text -match 'csum 0x') { Ok 'the boot ROM loaded the bootloader (csum line) and started it' }
    elseif ($rom) { Bad 'the boot ROM did not finish loading the bootloader (no csum line)' }
    if ($boot2) { Info 'the bootloader prints on this port' }
    else { Info 'nothing after csum: normal for ESP-AT on the ESP8266 - after the ROM, its text goes to D4 (GPIO2), not here' }
    if ($app)   { Ok 'the AT firmware is loaded' }
    foreach ($e in $errs) { Bad "start-up error: $e" }
}
Info ''
Info 'Next, if AT gets no answer: a USB-TTL adapter (3.3 V) straight on the ESP, its GND to G, at 115200:'
Info '  adapter RX on D4 (GPIO2), then reset the ESP: the AT firmware''s start-up text shows if it runs'
Info '  adapter RX on D8 and TX on D7 (the PIC''s wires off), send AT + CR LF: OK means the ESP is fine, and the fault is'
Info '  between D7 / D8 and the PIC (wires, the 2.2k on D8, or the PIC''s UART2 on RC6 / RC7)'
Finish
