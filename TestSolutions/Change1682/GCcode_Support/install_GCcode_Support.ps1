# install_GCcode_Support.ps1 - adds the ADC voltage-reference constants of GCBASIC build 1682 to a
# GC Studio installation's GCcode autocomplete and SynWrite list:
#   new  AD_REF_055, AD_REF_110, AD_REF_150, AD_REF_250, AD_REF_434
#   and the full AD_REF_* value-constant list in SynWrite's gcbasic.acp, each with its F1 Help link.
#   The AD_REF_1024 description (wrongly "AD_REF_256 for ATMegas") is corrected.
# Highlighting (GCB.tmLanguage.json) is not changed - the ADC reference value constants are not highlighted,
# matching how AD_REF_AVCC / AD_REF_256 / AD_REF_4096 etc. were already treated.
#
#   install_GCcode_Support.cmd [GC Studio folder] [-Force] [-WhatIf]    (the folder: C:\GCstudio by default)
#   e.g.  install_GCcode_Support.cmd "E:\GCstudio"
#
# It edits the installation's own files rather than copying the ones in this folder over them, so a newer
# or older GC Studio keeps everything else it has:
#   1 vscode\data\extensions\*GreatCowBasic*\dist\IntelliSenseGCB.json   the five new AD_REF_* entries
#   2 IntelliSense\GCBasic.json                                          the same (the older copy)
#   3 synwrite\data\autocomplete\gcbasic.acp                            the AD_REF_* list with Help links
# Each file changed is backed up first (<name>.bak_<date>). A file that already has the change is left
# alone. A file without the expected text is left alone and reported; with -Force it is replaced by this
# folder's copy (after the backup). -WhatIf reports what would be done and changes nothing.
param([string]$Target = 'C:\GCstudio', [switch]$Force, [switch]$WhatIf)
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
$utf8 = New-Object Text.UTF8Encoding($false)
$Target = $Target.TrimEnd('\')
if (-not (Test-Path (Join-Path $Target 'gcbasic'))) { Write-Host "Not a GC Studio folder (no gcbasic\ inside): $Target"; exit 1 }
$counts = @{ changed = 0; already = 0; skipped = 0; missing = 0 }

function Install-File([string]$path, [string]$shipped, [string]$marker, [object[]]$edits, [switch]$json) {
    $rel = $path.Substring($Target.Length + 1)
    if (-not (Test-Path $path)) { Write-Host "  missing   $rel"; $counts.missing++; return }
    $raw = [IO.File]::ReadAllText($path, $utf8)
    $crlf = $raw.Contains("`r`n")
    $text = $raw.Replace("`r`n", "`n")
    if ($text.Contains($marker)) { Write-Host "  already   $rel"; $counts.already++; return }
    $ok = $true
    foreach ($e in $edits) {
        $n = ([regex]::Matches($text, [regex]::Escape($e[0]))).Count
        if ($n -ne 1) { $ok = $false; break }
        $text = $text.Replace($e[0], $e[1])
    }
    if (-not $ok) {
        if (-not $Force) { Write-Host "  SKIPPED   $rel - not the expected text (another version): left as it is; -Force replaces it with this folder's copy"; $counts.skipped++; return }
        $text = [IO.File]::ReadAllText((Join-Path $here $shipped), $utf8).Replace("`r`n", "`n")
        Write-Host "  replaced  $rel - by this folder's $shipped (-Force)"
    }
    if ($json) { $null = ($text | ConvertFrom-Json) }
    if ($crlf) { $text = $text.Replace("`n", "`r`n") }
    if ($WhatIf) { Write-Host "  would change $rel"; return }
    Copy-Item $path "$path.bak_$stamp"
    [IO.File]::WriteAllText($path, $text, $utf8)
    Write-Host "  changed   $rel  (backup .bak_$stamp)"
    $counts.changed++
}

$jOld = @'
                "AD_REF_1024": {
                    "signature": "Analog/Digital Conversion",
                    "description": "AD_REF_256 for ATMegas",
                    "value": "6"
                },
'@
$jNew = @'
                "AD_REF_1024": {
                    "signature": "Analog/Digital Conversion",
                    "description": "1.024v internal reference source. LGT8F328P, AVR DA/DB/DD and tinyAVR 2-series",
                    "value": "6"
                },
                "AD_REF_055": {
                    "signature": "Analog/Digital Conversion",
                    "description": "0.55v internal reference source. tinyAVR 0/1-series and megaAVR 0-series",
                    "value": "7"
                },
                "AD_REF_110": {
                    "signature": "Analog/Digital Conversion",
                    "description": "1.1v internal reference source. tinyAVR 0/1-series and megaAVR 0-series",
                    "value": "8"
                },
                "AD_REF_150": {
                    "signature": "Analog/Digital Conversion",
                    "description": "1.5v internal reference source. tinyAVR 0/1-series and megaAVR 0-series",
                    "value": "9"
                },
                "AD_REF_250": {
                    "signature": "Analog/Digital Conversion",
                    "description": "2.5v internal reference source. tinyAVR 0/1-series, megaAVR 0-series, AVR DA/DB/DD and tinyAVR 2-series",
                    "value": "10"
                },
                "AD_REF_434": {
                    "signature": "Analog/Digital Conversion",
                    "description": "4.34v internal reference source. tinyAVR 0/1-series and megaAVR 0-series",
                    "value": "11"
                },
'@
$aOld = @'
-> AD_REF_SOURCE | \_analog_digital_conversion_overview.html
'@
$aNew = @'
-> AD_REF_SOURCE | \_analog_digital_conversion_overview.html
-> AD_REF_AVCC |#define AD_REF_SOURCE AD_REF_AVCC  (VCC supply, the default) | \_analog_digital_conversion_overview.html
-> AD_REF_AREF |#define AD_REF_SOURCE AD_REF_AREF  (external reference on the AREF / VREFA pin) | \_analog_digital_conversion_overview.html
-> AD_REF_256 |#define AD_REF_SOURCE AD_REF_256  (the chip's internal reference - ATmega and ATtiny) | \_analog_digital_conversion_overview.html
-> AD_REF_1024 |#define AD_REF_SOURCE AD_REF_1024  (1.024 V - LGT8F328P, AVR DA/DB/DD, tinyAVR 2) | \_analog_digital_conversion_overview.html
-> AD_REF_2048 |#define AD_REF_SOURCE AD_REF_2048  (2.048 V - LGT8F328P, AVR DA/DB/DD, tinyAVR 2) | \_analog_digital_conversion_overview.html
-> AD_REF_4096 |#define AD_REF_SOURCE AD_REF_4096  (4.096 V - LGT8F328P, AVR DA/DB/DD, tinyAVR 2) | \_analog_digital_conversion_overview.html
-> AD_REF_055 |#define AD_REF_SOURCE AD_REF_055  (0.55 V - tinyAVR 0/1, megaAVR 0) | \_analog_digital_conversion_overview.html
-> AD_REF_110 |#define AD_REF_SOURCE AD_REF_110  (1.1 V - tinyAVR 0/1, megaAVR 0) | \_analog_digital_conversion_overview.html
-> AD_REF_150 |#define AD_REF_SOURCE AD_REF_150  (1.5 V - tinyAVR 0/1, megaAVR 0) | \_analog_digital_conversion_overview.html
-> AD_REF_250 |#define AD_REF_SOURCE AD_REF_250  (2.5 V - tinyAVR 0/1/2, megaAVR 0, AVR DA/DB/DD) | \_analog_digital_conversion_overview.html
-> AD_REF_434 |#define AD_REF_SOURCE AD_REF_434  (4.34 V - tinyAVR 0/1, megaAVR 0) | \_analog_digital_conversion_overview.html
'@
$json = @(, @($jOld.Replace("`r`n", "`n"), $jNew.Replace("`r`n", "`n")))
$acp  = @(, @($aOld.Replace("`r`n", "`n"), $aNew.Replace("`r`n", "`n")))

Write-Host "GCcode support for the AD_REF_* ADC reference constants (build 1682) -> $Target$(if ($WhatIf) { '  (WhatIf: nothing is changed)' })"
$ext = @(Get-ChildItem (Join-Path $Target 'vscode\data\extensions') -Directory -ErrorAction SilentlyContinue | Where-Object { $_.Name -match 'greatcowbasic' })
if ($ext.Count -eq 0) { Write-Host '  missing   vscode\data\extensions\*GreatCowBasic* (GCcode extension not found)'; $counts.missing++ }
foreach ($e in $ext) {
    Install-File (Join-Path $e.FullName 'dist\IntelliSenseGCB.json') 'IntelliSenseGCB.json' '"AD_REF_434"' $json -json
}
Install-File (Join-Path $Target 'IntelliSense\GCBasic.json') 'GCBasic.json' '"AD_REF_434"' $json -json
Install-File (Join-Path $Target 'synwrite\data\autocomplete\gcbasic.acp') 'gcbasic.acp' '-> AD_REF_434 |' $acp
Write-Host ("Done: {0} changed, {1} already had it, {2} skipped, {3} missing. Restart GCcode / SynWrite to load the changes." -f $counts.changed, $counts.already, $counts.skipped, $counts.missing)
if ($counts.skipped -gt 0) { exit 2 }
