# Services de Build APK en Ligne

## 1. GitHub Actions (Gratuit)
- Poussez votre code sur GitHub
- Le workflow `.github/workflows/build-apk.yml` est déjà configuré
- APK généré automatiquement dans les Artifacts

## 2. Buildbot.io
- Service spécialisé pour Kivy/KivyMD
- Upload votre projet
- Build automatique

## 3. CircleCI
- Configuration similaire à GitHub Actions
- 2000 minutes gratuites par mois

## 4. GitLab CI
- Alternative à GitHub Actions
- Runner gratuit disponible

## Instructions GitHub Actions:
1. Créez un repo GitHub
2. Uploadez tous les fichiers du projet
3. Push vers la branche main
4. L'Action se lance automatiquement
5. Téléchargez l'APK depuis "Actions" > "Artifacts"
