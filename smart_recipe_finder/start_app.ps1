# Script de démarrage complet de l'application
Write-Host "=== Smart Recipe Finder - Démarrage ===" -ForegroundColor Cyan
Write-Host ""

# Fonction pour démarrer le backend
function Start-Backend {
    Write-Host "Démarrage du Backend..." -ForegroundColor Green
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\backend'; .\start_backend.ps1"
}

# Fonction pour démarrer le frontend
function Start-Frontend {
    Write-Host "Démarrage du Frontend..." -ForegroundColor Green
    Start-Sleep -Seconds 3
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PSScriptRoot\frontend'; .\start_frontend.ps1"
}

# Vérifier si Python est installé
try {
    $pythonVersion = python --version
    Write-Host "Python détecté: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "ERREUR: Python n'est pas installé ou n'est pas dans le PATH" -ForegroundColor Red
    exit
}

Write-Host "`nLancement du Backend et du Frontend..." -ForegroundColor Yellow
Write-Host "Le Backend sera accessible sur: http://localhost:5000" -ForegroundColor Cyan
Write-Host "Le Frontend sera accessible sur: http://localhost:8501" -ForegroundColor Cyan
Write-Host ""

# Démarrer les deux services
Start-Backend
Start-Frontend

Write-Host "`n✅ Application démarrée avec succès!" -ForegroundColor Green
Write-Host "📝 Ouvrez votre navigateur sur http://localhost:8501" -ForegroundColor Yellow
Write-Host ""
Write-Host "Pour arrêter l'application:" -ForegroundColor Yellow
Write-Host "  - Fermez les fenêtres PowerShell du Backend et Frontend" -ForegroundColor Gray
Write-Host "  - Ou appuyez sur Ctrl+C dans chaque fenêtre" -ForegroundColor Gray
