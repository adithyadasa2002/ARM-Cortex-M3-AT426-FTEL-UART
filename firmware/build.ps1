$ErrorActionPreference = "Stop"
$sw = $PSScriptRoot

function Find-Gcc {
    $cmd = Get-Command arm-none-eabi-gcc -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $roots = @(
        "C:\Program Files (x86)\Arm GNU Toolchain arm-none-eabi",
        "C:\Program Files\Arm GNU Toolchain arm-none-eabi",
        "C:\Program Files (x86)\GNU Arm Embedded Toolchain"
    )
    foreach ($root in $roots) {
        if (Test-Path $root) {
            $hit = Get-ChildItem $root -Recurse -Filter arm-none-eabi-gcc.exe -ErrorAction SilentlyContinue |
                Select-Object -First 1
            if ($hit) { return $hit.FullName }
        }
    }
    throw "arm-none-eabi-gcc not found. Install Arm.GnuArmEmbeddedToolchain."
}

$gcc = Find-Gcc
$binDir = Split-Path $gcc
$objcopy = Join-Path $binDir "arm-none-eabi-objcopy.exe"
$objdump = Join-Path $binDir "arm-none-eabi-objdump.exe"
$elf = Join-Path $sw "firmware.elf"
$bin = Join-Path $sw "firmware.bin"
$lst = Join-Path $sw "firmware.lst"
$mem = Join-Path $sw "firmware.mem"

& $gcc -mcpu=cortex-m3 -mthumb -Os -ffreestanding -nostdlib -nostartfiles -Wall `
    "-Wl,-Map=$(Join-Path $sw 'firmware.map')" `
    -T (Join-Path $sw "link.ld") `
    -o $elf (Join-Path $sw "startup.S") (Join-Path $sw "main.c")
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $objcopy -O binary $elf $bin
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

& $objdump -d $elf | Out-File -Encoding ascii $lst
python (Join-Path $sw "hex2mem.py") $bin $mem
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
Write-Host "firmware image ready: $mem"
