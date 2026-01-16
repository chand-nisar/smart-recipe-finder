import pandas as pd

# Charger le dataset (ajustez le chemin et le type de fichier si nécessaire)
file_path = "D:\\Users\\nisar\\Bureau\\dataset\\full_dataset.csv"
data = pd.read_csv(file_path)

# Extraire un échantillon aléatoire (par exemple, 100 recettes)
sample_data = data.sample(n=5000, random_state=42)

# Sauvegarder l'échantillon en tant que fichier plus léger
sample_data.to_csv("sample_recipes.csv", index=False)
