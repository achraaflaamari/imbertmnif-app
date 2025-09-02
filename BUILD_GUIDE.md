# Guide de Génération APK - ImbertMnif

## Méthode 1: Docker (Recommandée)

```bash
# Construire l'image Docker
docker build -t imbertmnif-builder .

# Générer l'APK
docker run -v $(pwd):/app imbertmnif-builder
```

## Méthode 2: GitHub Actions

1. Poussez le code sur GitHub
2. Les Actions GitHub compileront automatiquement l'APK
3. Téléchargez l'APK depuis les Artifacts

## Méthode 3: Environnement Local Ubuntu 20.04

### Prérequis système:
```bash
sudo apt update
sudo apt install -y git zip unzip openjdk-8-jdk python3 python3-pip
sudo apt install -y autoconf libtool pkg-config zlib1g-dev libncurses5-dev
sudo apt install -y libncursesw5-dev libtinfo5 cmake libffi-dev libssl-dev
```

### Installation buildozer:
```bash
python3 -m pip install --user buildozer cython
export PATH=$PATH:~/.local/bin
```

### Génération APK:
```bash
buildozer android debug
```

## Méthode 4: Utiliser un Service Cloud

### Replit/CodeSandbox:
- Uploadez le projet
- Utilisez un terminal Ubuntu
- Suivez les étapes de la méthode 3

## Fichiers de Sortie

L'APK sera généré dans:
- `bin/imbertmnifapp-0.1-arm64-v8a-debug.apk`

## Problèmes Courants

1. **Java Version**: Utilisez OpenJDK 8
2. **Python Version**: Utilisez Python 3.8-3.10
3. **Dépendances**: Simplifiez les requirements dans buildozer.spec
4. **Permissions**: Assurez-vous d'avoir les droits d'écriture

## Configuration Réseau

L'app se connecte à:
- API: http://192.168.1.210:5001
- MySQL: 192.168.1.210:3306

Modifiez ces adresses selon votre environnement de déploiement.
