# run-app.ps1
# Copies non-java resources to build\classes and runs the JavaFX application
param()

$root = Split-Path -Parent $MyInvocation.MyCommand.Definition
$srcRoot = Join-Path $root 'src'
$destRoot = Join-Path $root 'build\classes'

Write-Host "Copying non-Java resources from $srcRoot to $destRoot..."
Get-ChildItem -Path $srcRoot -Recurse -File | Where-Object { $_.Extension -ne '.java' } | ForEach-Object {
    $relative = $_.FullName.Substring($srcRoot.Length + 1)
    $dest = Join-Path $destRoot $relative
    $destDir = Split-Path $dest -Parent
    if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
    Copy-Item -Path $_.FullName -Destination $dest -Force
}

Write-Host "Compiling step already performed. Starting application..."

$java = 'java'
$javafxLib = Join-Path $root 'tools\javafx-sdk-20\lib'
# build classpath from all jars inside lib
$libJars = Get-ChildItem -Path (Join-Path $root 'lib') -Filter *.jar | ForEach-Object { Join-Path $root "lib\$($_.Name)" }
$classpath = "$destRoot;" + ($libJars -join ';')

# Add module exports needed by some ControlsFX versions to access internal JavaFX APIs
$extraExports = @('--add-exports', 'javafx.base/com.sun.javafx.event=ALL-UNNAMED')

$args = @('--module-path', $javafxLib, '--add-modules', 'javafx.controls,javafx.fxml') + $extraExports + @('-cp', $classpath, 'bankmanagement.BankManagement')

Write-Host "Java command: $java $($args -join ' ')"
Write-Host "--- Application output ---"
& $java @args
$exit = $LASTEXITCODE
Write-Host "--- Application exited with code $exit ---"
exit $exit
