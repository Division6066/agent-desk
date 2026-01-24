# ============================================================
#  AGENT LAUNCHER - Pick your tool!
# ============================================================

Clear-Host
Write-Host ""
Write-Host "  " -ForegroundColor Cyan
Write-Host "             AGENT LAUNCHER MENU             " -ForegroundColor Cyan
Write-Host "  " -ForegroundColor Cyan
Write-Host ""
Write-Host "  [1]  UFO          - Windows UI Automation" -ForegroundColor Yellow
Write-Host "  [2]  Web-UI       - Browser Automation" -ForegroundColor Green
Write-Host "  [3]  Interpreter  - Code Execution Agent" -ForegroundColor Magenta
Write-Host "  [Q]  Quit" -ForegroundColor Red
Write-Host ""

$choice = Read-Host "Pick a number (1-3) or Q to quit"

switch ($choice) {
    "1" {
        Write-Host "`nStarting UFO..." -ForegroundColor Yellow
        Set-Location C:\agents\UFO
        & .\.venv\Scripts\Activate.ps1
        python -m ufo
    }
    "2" {
        Write-Host "`nStarting browser-use Web-UI..." -ForegroundColor Green
        Write-Host "Open http://127.0.0.1:7788 in your browser`n" -ForegroundColor Cyan
        Set-Location C:\agents\web-ui
        & .\.venv\Scripts\Activate.ps1
        python webui.py --ip 127.0.0.1 --port 7788
    }
    "3" {
        Write-Host "`nStarting Open Interpreter..." -ForegroundColor Magenta
        Set-Location C:\agents\open-interpreter
        & .\.venv\Scripts\Activate.ps1
        interpreter
    }
    "Q" { Write-Host "Bye!" -ForegroundColor Red; exit }
    "q" { Write-Host "Bye!" -ForegroundColor Red; exit }
    default { Write-Host "Invalid choice. Run again!" -ForegroundColor Red }
}
