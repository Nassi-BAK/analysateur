# Image de base Python
FROM python:3.11-slim

# Définir le répertoire de travail
WORKDIR /app

# Copier les fichiers de dépendances
COPY requirements.txt .

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code source
COPY . .

# Exposer le port Streamlit
EXPOSE 8501

# Variables d'environnement
ENV APP_TITLE="Analyseur de Texte IA"
ENV APP_VERSION="1.0.0"

# Commande de démarrage Streamlit
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
