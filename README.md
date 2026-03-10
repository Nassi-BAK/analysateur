# Application IA - Déploiement

Application Flask pour le déploiement d'un modèle d'intelligence artificielle.

## Structure du projet

```
app-ia-deploiement/
├── app.py              # Application principale
├── requirements.txt    # Dépendances Python
├── .env               # Variables secrètes (local uniquement)
├── .gitignore         # Fichiers à ignorer par Git
├── Dockerfile         # Configuration Docker
├── docker-compose.yml # Orchestration Docker
└── README.md          # Documentation
```

## Installation locale

1. Créer un environnement virtuel :
```bash
python -m venv venv
source venv/bin/activate  # Linux/Mac
venv\Scripts\activate     # Windows
```

2. Installer les dépendances :
```bash
pip install -r requirements.txt
```

3. Configurer les variables d'environnement :
```bash
cp .env.example .env
# Modifier .env avec vos valeurs
```

4. Lancer l'application :
```bash
python app.py
```

## Déploiement avec Docker

1. Construire l'image :
```bash
docker-compose build
```

2. Lancer le conteneur :
```bash
docker-compose up -d
```

3. Arrêter le conteneur :
```bash
docker-compose down
```

## Endpoints API

| Méthode | Endpoint   | Description                    |
|---------|------------|--------------------------------|
| GET     | /          | Page d'accueil                 |
| GET     | /health    | Vérification de santé          |
| POST    | /predict   | Endpoint de prédiction IA      |

## Variables d'environnement

| Variable  | Description              | Défaut       |
|-----------|--------------------------|--------------|
| API_KEY   | Clé API secrète         | default_key  |
| DEBUG     | Mode debug              | False        |
| PORT      | Port de l'application   | 5000         |

## Licence

MIT
