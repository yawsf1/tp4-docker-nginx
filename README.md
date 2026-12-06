# Atelier 4 — Docker Fundamentals (image, conteneur, Dockerfile)

## 1. Contenu du projet

```text
tp4-docker-nginx/
├── index.html
├── Dockerfile
├── .dockerignore
└── README.md
```

`index.html` est une page statique. Le `Dockerfile` part de l'image officielle Nginx et
remplace la page par défaut par cette page personnalisée.

## 2. Dockerfile

```dockerfile
FROM nginx:1.27-alpine

LABEL org.opencontainers.image.title="tp-nginx" \
      org.opencontainers.image.description="Page statique du TP Docker" \
      org.opencontainers.image.version="v1"

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
```

| Instruction | Rôle |
| --- | --- |
| `FROM nginx:1.27-alpine` | Choisit l'image de base Nginx, version Alpine légère |
| `LABEL` | Ajoute des métadonnées à l'image |
| `COPY` | Copie la page locale dans le répertoire servi par Nginx |
| `EXPOSE 80` | Documente le port d'écoute du conteneur |

## 3. Commandes réalisées

### Vérification de Docker

```bash
docker --version
docker info --format '{{.ServerVersion}}'
docker images
docker ps
```

### Recherche et récupération d'une image

```bash
docker search nginx
docker pull nginx:alpine
docker images
```

### Cycle de vie d'un conteneur

```bash
docker run -d --name web1 nginx:alpine
docker ps
docker stop web1
docker ps -a
docker start web1
docker stop web1
docker rm web1
```

### Port mapping et logs

```bash
docker run -d --name web2 -p 8082:80 nginx:alpine
curl http://localhost:8082
docker logs web2
docker stop web2
docker rm web2
```

`-p 8082:80` signifie : port **8082** sur la machine hôte → port **80** dans le
conteneur. Le même service peut être exposé sur plusieurs ports de l'hôte.

### Construction de l'image personnalisée

```bash
docker build -t tp-nginx:v1 .
docker images | grep tp-nginx
docker run -d --name monsite -p 8081:80 tp-nginx:v1
curl http://localhost:8081
docker logs monsite
docker stop monsite
docker rm monsite
```

Résultat attendu : la page affiche « Bienvenue dans Docker » et « Premier Dockerfile ».

![Page servie par Nginx dans le conteneur](preuves/nginx-page.jpeg)

## 4. Preuves d'exécution

Les sorties de build, de lancement et de `curl` sont conservées dans
[`preuves/docker-tp.txt`](preuves/docker-tp.txt) ; la capture ci-dessus prouve le rendu
réel de la page servie par le conteneur Nginx.

## 5. Réponses aux questions

**Qu'est-ce qu'une image Docker ?**
Un modèle immuable et versionné contenant un système de fichiers et les instructions
nécessaires pour démarrer un conteneur. Une image n'est pas exécutable directement : elle
est instanciée sous forme de conteneur.

**Quel rôle joue Docker Hub ?**
C'est un registre public d'images. On y recherche et télécharge des images officielles
(`nginx`, `postgres`, etc.) ou communautaires.

**Différence entre image et conteneur ?**
L'image est le modèle ; le conteneur est une instance en cours d'exécution (ou arrêtée) de
ce modèle. Plusieurs conteneurs peuvent être créés à partir de la même image.

**Combien de conteneurs peut-on créer à partir d'une image ?**
Autant que nécessaire, tant que les ressources de la machine le permettent.

**À quoi servent les logs ?**
À comprendre ce qui se passe dans le conteneur : démarrage, requêtes reçues, erreurs. En
DevOps, ils servent au diagnostic et à l'observabilité. Il faut les consulter avant de
redémarrer pour identifier la cause d'un échec.

**Rôle de `FROM` et `COPY` ?**
`FROM` définit l'image de base ; `COPY` ajoute des fichiers du contexte de build dans
l'image.

**Qu'est-ce qu'un Dockerfile ?**
Un fichier texte décrivant, étape par étape, la construction d'une image Docker.

**Intérêt de `.dockerignore` ?**
Éviter d'envoyer au démon Docker des fichiers inutiles ou sensibles (`.git`, logs,
`node_modules`, etc.), ce qui accélère le build et réduit le contexte.

**Cache des couches ?**
Chaque instruction crée une couche. Docker réutilise une couche tant que l'instruction et
son contexte n'ont pas changé. Placer les fichiers les plus stables en premier (comme
`pom.xml` avant `src/`) maximise le cache.
