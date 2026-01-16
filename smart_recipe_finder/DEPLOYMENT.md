# Guide de Déploiement - Smart Recipe Finder

## Architecture du Projet
- **Backend** : API Flask (Port 5000) - recherche de recettes avec ChromaDB
- **Frontend** : Interface Streamlit - interface utilisateur

## Option 1 : Déploiement sur Render (RECOMMANDÉ)

### A. Déployer le Backend

1. **Préparer le dépôt Git**
   ```bash
   cd c:\Users\nizar\Desktop\smart_recipe_finder\smart_recipe_finder
   git init
   git add .
   git commit -m "Initial commit"
   ```

2. **Créer un compte sur [Render.com](https://render.com)**

3. **Déployer le Backend Flask**
   - Cliquez sur "New +" → "Web Service"
   - Connectez votre dépôt GitHub
   - Configurez :
     - **Name** : `smart-recipe-backend`
     - **Root Directory** : `backend`
     - **Environment** : `Python 3`
     - **Build Command** : `pip install -r requirements.txt`
     - **Start Command** : `gunicorn app:app --bind 0.0.0.0:$PORT`
   
4. **Variables d'environnement (Backend)**
   - `PORT` : `5000`
   - `CHROMA_DB_PATH` : `./chroma_db`
   - `OPENAI_API_KEY` : Votre clé API OpenAI

5. **Copier l'URL du backend** (ex: `https://smart-recipe-backend.onrender.com`)

### B. Déployer le Frontend

1. **Déployer le Frontend Streamlit**
   - Sur Render, cliquez sur "New +" → "Web Service"
   - Connectez le même dépôt
   - Configurez :
     - **Name** : `smart-recipe-frontend`
     - **Root Directory** : `frontend`
     - **Environment** : `Python 3`
     - **Build Command** : `pip install -r requirements.txt`
     - **Start Command** : `streamlit run app.py --server.port=$PORT --server.address=0.0.0.0`

2. **Variables d'environnement (Frontend)**
   - `BACKEND_URL` : `https://smart-recipe-backend.onrender.com/search`

### C. Important : ChromaDB
⚠️ **Problème potentiel** : ChromaDB nécessite des données persistantes. Sur Render gratuit, les fichiers peuvent être supprimés.

**Solutions** :
1. **Utiliser Render Disk** (payant) pour la persistance
2. **Pré-charger la base au démarrage** - Modifier `preprocess.py` pour vérifier et recréer la DB
3. **Utiliser une base de données cloud** comme MongoDB Atlas ou Azure Cosmos DB

---

## Option 2 : Déploiement sur Streamlit Cloud (Frontend Only)

Si vous voulez seulement déployer le frontend Streamlit :

1. Aller sur [share.streamlit.io](https://share.streamlit.io)
2. Connectez votre GitHub
3. Sélectionnez votre dépôt
4. Spécifiez le fichier : `frontend/app.py`
5. Ajoutez les secrets (variables d'environnement)

⚠️ Vous devrez toujours héberger le backend séparément (Render, Heroku, etc.)

---

## Option 3 : Déploiement sur Azure (RECOMMANDÉ pour Production)

### A. Backend sur Azure App Service

```bash
# Installer Azure CLI
# Créer une Web App
az webapp up --name smart-recipe-backend --resource-group myResourceGroup --runtime "PYTHON:3.11" --sku B1

# Configurer les variables d'environnement
az webapp config appsettings set --name smart-recipe-backend --resource-group myResourceGroup --settings CHROMA_DB_PATH="./chroma_db" OPENAI_API_KEY="your_key"
```

### B. Frontend sur Azure Static Web Apps
```bash
az staticwebapp create --name smart-recipe-frontend --resource-group myResourceGroup --source https://github.com/your-username/your-repo --branch main --app-location "frontend" --api-location "" --output-location ""
```

### C. Base de données ChromaDB → Azure Cosmos DB (RECOMMANDÉ)
Pour une solution production, migrez vers Azure Cosmos DB :
- Support natif de la recherche vectorielle
- Haute disponibilité
- Scalabilité automatique

---

## Vérifications Avant Déploiement

✅ **Checklist** :
- [ ] Fichier `.env.example` créé (ne pas commit `.env` avec vos clés)
- [ ] `requirements.txt` complet pour backend et frontend
- [ ] `Procfile` pour le backend
- [ ] ChromaDB data présente dans `backend/chroma_db/`
- [ ] Tester localement avant le déploiement

---

## Test Local Avant Déploiement

### Backend
```bash
cd backend
pip install -r requirements.txt
python app.py
```
Testez : http://localhost:5000/search

### Frontend
```bash
cd frontend
pip install -r requirements.txt
streamlit run app.py
```
Testez : http://localhost:8501

---

## Problèmes Courants

### 1. Erreur 500 lors du démarrage
- Vérifiez les logs : Variables d'environnement manquantes
- Assurez-vous que ChromaDB est initialisé

### 2. Frontend ne se connecte pas au Backend
- Vérifiez la variable `BACKEND_URL`
- Activez CORS dans le backend (déjà ajouté dans requirements.txt)

### 3. ChromaDB vide après déploiement
- Re-exécutez `preprocess.py` pour charger les données
- Utilisez un stockage persistant (Render Disk, Azure Storage)

---

## Ressources
- [Render Documentation](https://render.com/docs)
- [Streamlit Cloud](https://docs.streamlit.io/streamlit-community-cloud)
- [Azure App Service](https://learn.microsoft.com/azure/app-service/)
- [Azure Cosmos DB Vector Search](https://learn.microsoft.com/azure/cosmos-db/vector-search)

---

## Support
Pour toute question, consultez les logs de votre service de déploiement.
