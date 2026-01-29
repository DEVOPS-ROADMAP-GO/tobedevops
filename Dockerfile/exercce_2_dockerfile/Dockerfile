# Image de base Node 18 Alpine
FROM node:18-alpine

# Definir /app comme repertoire de travaille
WORKDIR /app

# Copier les fichiers de dependances d'abord (optimisation cache)
# Copier seulement package.json
COPY package.json ./

# Installe les dependances définies dans le package.json
RUN npm install

# Copie le code source apres l'installation des dependances
# Copier tous le reste
COPY . .

# Variable d'environnements
# defini PORT=3000 dans le container
ENV PORT=3000
ENV APP_NAME=docker-app

# Expose le port , Documente que l'app ecoute sur le port 3000
EXPOSE 3000

# Commande de démarage
CMD ["npm", "run", "start" ]
