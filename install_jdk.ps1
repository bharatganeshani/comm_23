# Run as Administrator
# Install Microsoft OpenJDK 17 via winget
winget install Microsoft.OpenJDK.17

# Set JAVA_HOME (adjust path if installed elsewhere)
$javaHome = "C:\Program Files\Microsoft\jdk-17.0.12.7"
[Environment]::SetEnvironmentVariable("JAVA_HOME", $javaHome, "Machine")
[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "Machine") + ";$javaHome\bin", "Machine")

Write-Host "Done. Restart terminal and run: java -version"