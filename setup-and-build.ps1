param(
    [switch]$InstallAnt
)

Write-Host "Checking Java version..."
try {
    $java = & java -version 2>&1
    Write-Host ($java -join "`n")
} catch {
    Write-Host "Unable to run 'java -version'. Is Java on PATH?"
}

Write-Host "Checking Ant..."
$antCmd = Get-Command ant -ErrorAction SilentlyContinue
if ($antCmd) {
    $antVer = & ant -version 2>&1
    Write-Host "Ant found:`n" + ($antVer -join "`n")
    $antToUse = 'ant'
} else {
    # Check for a previously downloaded portable Ant in tools/
    $toolsDir = Join-Path $PSScriptRoot 'tools'
    $portableAnt = Get-ChildItem -Path $toolsDir -Filter 'apache-ant-*' -Directory -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($portableAnt) {
        $antHome = $portableAnt.FullName
        $antBin = Join-Path $antHome 'bin'
        Write-Host "Found portable Ant in $antHome"
        $antToUse = Join-Path $antBin 'ant.bat'
    } else {
        Write-Host "Ant not found on PATH."
        if (-not $InstallAnt) {
            Write-Host "If you want this script to download a portable Ant distribution, re-run with -InstallAnt"
            exit 1
        }
    }

    $antVersion = '1.10.14'
    $antUrl = "https://dlcdn.apache.org/ant/binaries/apache-ant-$antVersion-bin.zip"
    $dest = Join-Path $env:TEMP "apache-ant-$antVersion-bin.zip"
    $extractRoot = Join-Path $PSScriptRoot 'tools'
    $extractDir = Join-Path $extractRoot "apache-ant-$antVersion"

    Write-Host "Downloading Ant from $antUrl to $dest"
    try {
        Invoke-WebRequest -Uri $antUrl -OutFile $dest -UseBasicParsing -ErrorAction Stop
    } catch {
        Write-Host "Failed to download Ant from $antUrl.\nPlease install Ant manually from https://ant.apache.org/ and re-run the script.\nError: $_"
        exit 1
    }

    Write-Host "Extracting Ant to $extractRoot"
    Expand-Archive -Path $dest -DestinationPath $extractRoot -Force
    $antHome = $extractDir
    $antBin = Join-Path $antHome 'bin'

    Write-Host "Using portable Ant at $antHome"
    $env:ANT_HOME = $antHome
    $antToUse = Join-Path $antBin 'ant.bat'
}

Write-Host "Running Ant build..."
Push-Location $PSScriptRoot
try {
    if ($antToUse -eq 'ant') { & ant clean jar } else { & $antToUse clean jar }
} finally {
    Pop-Location
}
