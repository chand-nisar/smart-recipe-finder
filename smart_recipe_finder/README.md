# Smart Recipe Finder 🥦

Application intelligente de recherche de recettes alimentée par l'IA qui explore plus de 20 000 recettes.

## Structure du Projet

```
smart_recipe_finder/
├── backend/                 # API Flask
│   ├── app.py              # Application principale
│   ├── search.py           # Recherche avec ChromaDB
│   ├── generate_response.py # Génération de réponses IA
│   ├── preprocess.py       # Prétraitement des données
│   ├── requirements.txt    # Dépendances Python
│   ├── Procfile           # Configuration pour déploiement
│   └── chroma_db/         # Base de données vectorielle
├── frontend/               # Interface Streamlit
│   ├── app.py             # Application Streamlit
│   ├── requirements.txt   # Dépendances Python
│   └── assets/            # Ressources statiques
└── sample_recipes.csv     # Données des recettes

```

## Installation Locale

### Backend
```bash
cd backend
pip install -r requirements.txt
python app.py
```

### Frontend
```bash
cd frontend
pip install -r requirements.txt
streamlit run app.py
```

## Déploiement

Consultez [DEPLOYMENT.md](DEPLOYMENT.md) pour les instructions détaillées de déploiement sur :
- Render
- Streamlit Cloud
- Azure

## Variables d'Environnement

### Backend (.env)
```
PORT=5000
CHROMA_DB_PATH=./chroma_db
OPENAI_API_KEY=your_api_key_here
```

### Frontend (.env)
```
BACKEND_URL=http://localhost:5000/search
```

## Technologies Utilisées

- **Backend** : Flask, ChromaDB, Sentence Transformers
- **Frontend** : Streamlit
- **IA** : OpenAI GPT, Embeddings vectoriels
- **Base de données** : ChromaDB (vectorielle)

## Fonctionnalités

✅ Recherche sémantique de recettes  
✅ Recommandations personnalisées par IA  
✅ Plus de 20 000 recettes  
✅ Liens vers tutoriels vidéo  
✅ Interface utilisateur intuitive  

## Licence

MIT
