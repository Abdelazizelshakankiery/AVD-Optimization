$downloadPath = "C:\Temp"
if (-not (Test-Path -Path $downloadPath)) {
    New-Item -ItemType Directory -Path $downloadPath
}

# Download the AVD Optimization Tool
$zipUrl = "https://github.com/The-Virtual-Desktop-Team/Virtual-Desktop-Optimization-Tool/archive/refs/heads/main.zip"
$zipFile = Join-Path -Path $downloadPath -ChildPath "VDOT.zip"
Invoke-WebRequest -Uri $zipUrl -OutFile $zipFile

# Unzip the contents
$extractPath = Join-Path -Path $downloadPath -ChildPath "VDOT"
Expand-Archive -Path $zipFile -DestinationPath $extractPath -Force

# Navigate to the script directory
$scriptPath = Join-Path -Path $extractPath -ChildPath "Virtual-Desktop-Optimization-Tool-main"
Set-Location -Path $scriptPath

# Run the optimization script
# You can customize the -Optimizations and -AdvancedOptimizations parameters as needed.
# Use 'All' to apply all standard optimizations.
.\Windows_VDOT.ps1 -Optimizations All -AdvancedOptimizations All -AcceptEula -Verbose