# Script de démarrage du Backend
Write-Host "=== Démarrage du Backend Flask ===" -ForegroundColor Green

# Vérifier si les dépendances sont installées
Write-Host "Installation des dépendances..." -ForegroundColor Yellow
pip install -r requirements.txt

# Vérifier si la base de données ChromaDB existe
if (-Not (Test-Path "chroma_db")) {
    Write-Host "Base de données ChromaDB non trouvée. Génération..." -ForegroundColor Yellow
    python preprocess.py
}

# Démarrer le serveur Flask
Write-Host "`nDémarrage du serveur Flask sur http://localhost:5000" -ForegroundColor Green
Write-Host "Appuyez sur Ctrl+C pour arrêter le serveur" -ForegroundColor Yellow
python app.py
