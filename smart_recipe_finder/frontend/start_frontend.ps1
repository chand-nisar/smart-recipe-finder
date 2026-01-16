# Script de démarrage du Frontend
Write-Host "=== Démarrage du Frontend Streamlit ===" -ForegroundColor Green

# Vérifier si les dépendances sont installées
Write-Host "Installation des dépendances..." -ForegroundColor Yellow
pip install -r requirements.txt

# Démarrer Streamlit
Write-Host "`nDémarrage de Streamlit sur http://localhost:8501" -ForegroundColor Green
Write-Host "Appuyez sur Ctrl+C pour arrêter le serveur" -ForegroundColor Yellow
streamlit run app.py
