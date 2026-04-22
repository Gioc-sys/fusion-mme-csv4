# Script de lancement automatique pour FusionMMECSV
# Ce script débloque et lance l'EXE sans droits admin

$exePath = Join-Path $PSScriptRoot "FusionMMECSV.exe"

Write-Host "=================================="
Write-Host "Fusion MME CSV - Lancement"
Write-Host "=================================="
Write-Host ""

# Vérifier que l'EXE existe
if (-not (Test-Path $exePath)) {
    Write-Host "ERREUR: FusionMMECSV.exe non trouvé dans ce dossier" -ForegroundColor Red
    Write-Host "Assurez-vous que ce script est dans le même dossier que l'EXE" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host "Déblocage de l'EXE..." -ForegroundColor Cyan

try {
    # Débloquer le fichier
    Unblock-File -Path $exePath -ErrorAction Stop
    Write-Host "✓ EXE débloqué" -ForegroundColor Green
} catch {
    Write-Host "⚠ Attention: Impossible de débloquer (permissions limitées)" -ForegroundColor Yellow
    Write-Host "  L'application va quand même essayer de démarrer..." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Lancement de l'application..." -ForegroundColor Cyan

try {
    # Lancer l'EXE
    Start-Process -FilePath $exePath -ErrorAction Stop
    Write-Host "✓ Application lancée!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Le navigateur devrait s'ouvrir automatiquement" -ForegroundColor Green
    Write-Host "Si rien ne se passe, ouvrez manuellement: http://127.0.0.1:5001/" -ForegroundColor Yellow
} catch {
    Write-Host "✗ Erreur au lancement" -ForegroundColor Red
    Write-Host "Erreur: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "Essayez de :" -ForegroundColor Yellow
    Write-Host "1. Clic droit sur FusionMMECSV.exe → Propriétés → Débloquer" -ForegroundColor Yellow
    Write-Host "2. Ou contactez votre service IT" -ForegroundColor Yellow
    pause
    exit 1
}

Write-Host ""
Write-Host "Vous pouvez fermer cette fenêtre" -ForegroundColor Cyan
Start-Sleep -Seconds 3
