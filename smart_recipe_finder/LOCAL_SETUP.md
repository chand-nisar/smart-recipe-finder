# Guide de Démarrage Local - Smart Recipe Finder

## 🚀 Démarrage Rapide

### Option 1 : Script Automatique (RECOMMANDÉ)

Double-cliquez sur `start_app.ps1` ou exécutez :
```powershell
.\start_app.ps1
```

Cela lancera automatiquement :
- Backend Flask sur http://localhost:5000
- Frontend Streamlit sur http://localhost:8501

### Option 2 : Démarrage Manuel

#### 1. Terminal Backend
```powershell
cd backend
pip install -r requirements.txt
python app.py
```

#### 2. Terminal Frontend (nouvelle fenêtre)
```powershell
cd frontend
pip install -r requirements.txt
streamlit run app.py
```

## ⚙️ Configuration

### Backend (.env)
Le fichier `backend/.env` contient :
```
PORT=5000
CHROMA_DB_PATH=./chroma_db
OPENAI_API_KEY=votre_cle_api_openai_ici
```

**Important** : Remplacez `votre_cle_api_openai_ici` par votre vraie clé API OpenAI

### Frontend (.env)
Le fichier `frontend/.env` contient :
```
BACKEND_URL=http://127.0.0.1:5000/search
```

## 📋 Prérequis

- Python 3.9 ou supérieur
- pip (gestionnaire de paquets Python)

### Vérifier Python
```powershell
python --version
```

### Vérifier pip
```powershell
pip --version
```

## 🔧 Génération de la Base de Données ChromaDB

Si c'est la première fois que vous lancez l'application :

```powershell
cd backend
python preprocess.py
```

Cela créera le dossier `chroma_db/` avec les embeddings des recettes.

## 🌐 Accès à l'Application

Une fois lancée :
- **Frontend (Interface utilisateur)** : http://localhost:8501
- **Backend (API)** : http://localhost:5000

## 🛑 Arrêter l'Application

- Appuyez sur `Ctrl+C` dans chaque terminal
- Ou fermez les fenêtres PowerShell

## ❌ Résolution de Problèmes

### Erreur : "Module not found"
```powershell
cd backend
pip install -r requirements.txt

cd ../frontend
pip install -r requirements.txt
```

### Erreur : "Port already in use"
Un autre programme utilise le port. Changez le port dans `.env` :
```
PORT=5001
```

### Erreur : "ChromaDB not found"
```powershell
cd backend
python preprocess.py
```

### Erreur : "Cannot connect to backend"
Vérifiez que :
1. Le backend est démarré (http://localhost:5000)
2. `BACKEND_URL` dans `frontend/.env` est correct

### Erreur : "OpenAI API Error"
Vérifiez votre clé API OpenAI dans `backend/.env`

## 📝 Structure des Fichiers

```
smart_recipe_finder/
├── start_app.ps1           # Script de démarrage automatique
├── backend/
│   ├── .env               # Configuration backend
│   ├── start_backend.ps1  # Script backend
│   ├── app.py             # Serveur Flask
│   ├── preprocess.py      # Génération DB
│   └── requirements.txt   # Dépendances
└── frontend/
    ├── .env               # Configuration frontend
    ├── start_frontend.ps1 # Script frontend
    ├── app.py             # Interface Streamlit
    └── requirements.txt   # Dépendances
```

## 🎯 Flux de Travail

1. **Première utilisation** :
   - Configurer les clés API dans `backend/.env`
   - Générer la base de données : `python backend/preprocess.py`
   - Lancer l'app : `.\start_app.ps1`

2. **Utilisations suivantes** :
   - Simplement lancer : `.\start_app.ps1`

## 💡 Conseils

- Gardez les deux terminaux (backend et frontend) ouverts
- Si vous modifiez le code backend, redémarrez le serveur Flask
- Streamlit se recharge automatiquement quand vous modifiez le frontend

## 📞 Support

Pour toute question ou problème, vérifiez les logs dans les terminaux.
