$base = "$env:LOCALAPPDATA\web"
$bin = "$base\bin"

New-Item $bin -ItemType Directory -Force | Out-Null

Invoke-WebRequest `
    -Uri "https://raw.githubusercontent.com/Bluescratch7545/website-preset/main/web.ps1" `
    -OutFile "$bin/web.ps1"


Set-Content "$bin/web.cmd" '@echo off
pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0web.ps1" %*'

[Environment]::SetEnvironmentVariable(
    "PATH",
    "$bin;" + [Environment]::GetEnvironmentVariable("PATH", "User"),
    "User"
)

Write-Host "`n✅ PowerShell Command: `"web`" installed successfully"
Write-Host "Restart your terminal for PATH changes to take effect."
Write-Host "Run 'web info' to get started." -ForegroundColor Cyan