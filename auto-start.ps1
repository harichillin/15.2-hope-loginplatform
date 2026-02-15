# Authentication Platform Auto-Start Script
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Authentication Platform - Auto Setup" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if Node.js is installed
function Test-NodeJS {
    $nodePaths = @(
        "node",
        "$env:ProgramFiles\nodejs\node.exe",
        "${env:ProgramFiles(x86)}\nodejs\node.exe",
        "$env:LOCALAPPDATA\Programs\nodejs\node.exe"
    )
    
    foreach ($path in $nodePaths) {
        if ($path -eq "node") {
            $cmd = Get-Command node -ErrorAction SilentlyContinue
            if ($cmd) {
                $version = node --version 2>$null
                if ($version) {
                    Write-Host "✓ Node.js found: $version" -ForegroundColor Green
                    return $true
                }
            }
        } else {
            if (Test-Path $path) {
                $version = & $path --version 2>$null
                if ($version) {
                    Write-Host "✓ Node.js found at: $path" -ForegroundColor Green
                    Write-Host "  Version: $version" -ForegroundColor Green
                    # Add to PATH for this session
                    $env:Path = "$(Split-Path $path);$env:Path"
                    return $true
                }
            }
        }
    }
    return $false
}

# Check for Node.js
Write-Host "Checking for Node.js..." -ForegroundColor Yellow
if (-not (Test-NodeJS)) {
    Write-Host ""
    Write-Host "✗ Node.js is not installed or not in PATH" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Node.js:" -ForegroundColor Yellow
    Write-Host "  1. Go to: https://nodejs.org/" -ForegroundColor White
    Write-Host "  2. Download the LTS version" -ForegroundColor White
    Write-Host "  3. Run the installer" -ForegroundColor White
    Write-Host "  4. Make sure to check 'Add to PATH' during installation" -ForegroundColor White
    Write-Host "  5. Restart your terminal and run this script again" -ForegroundColor White
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

Write-Host ""

# Check if dependencies are installed
Write-Host "Checking dependencies..." -ForegroundColor Yellow
if (-not (Test-Path "node_modules")) {
    Write-Host "Installing dependencies..." -ForegroundColor Yellow
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host ""
        Write-Host "✗ Failed to install dependencies" -ForegroundColor Red
        Write-Host "Press any key to exit..."
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
    Write-Host "✓ Dependencies installed successfully" -ForegroundColor Green
} else {
    Write-Host "✓ Dependencies already installed" -ForegroundColor Green
}

Write-Host ""

# Start the server
Write-Host "Starting server..." -ForegroundColor Yellow
Write-Host "Server will be available at: http://localhost:3000" -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Yellow
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

node server.js
