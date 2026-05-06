# Script pour pousser le code vers GitHub
# Execute ce script dans PowerShell

# Configuration - REMPLACE CES VALEURS
$GitHubUsername = "TON_USAGER"
$RepoName = "yango-platform"

Write-Host "=== Déploiement vers GitHub ===" -ForegroundColor Cyan

# Vérifier si git est installé
try {
    git --version | Out-Null
} catch {
    Write-Host "Erreur: Git n'est pas installé!" -ForegroundColor Red
    Write-Host "Télécharge Git: https://git-scm.com" -ForegroundColor Yellow
    exit 1
}

# Initialiser git si pas déjà fait
if (-not (Test-Path ".git")) {
    Write-Host "Initialisation de git..." -ForegroundColor Yellow
    git init
}

# Ajouter tous les fichiers
Write-Host "Ajout des fichiers..." -ForegroundColor Yellow
git add .

# Commit
Write-Host "Création du commit..." -ForegroundColor Yellow
git commit -m "Yango platform - taxi et livraison avec tracking temps reel"

# Configurer la branche main
git branch -M main

# Ajouter le remote
$remoteUrl = "https://github.com/$GitHubUsername/$RepoName.git"
Write-Host "Ajout du remote: $remoteUrl" -ForegroundColor Yellow

# Vérifier si remote existe déjà
$remotes = git remote -v
if ($remotes -match "origin") {
    Write-Host "Remote origin déjà existant" -ForegroundColor Yellow
} else {
    git remote add origin $remoteUrl
}

# Pousser vers GitHub
Write-Host " push vers GitHub..." -ForegroundColor Yellow
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "Succes! Code deploye sur GitHub!" -ForegroundColor Green
    Write-Host "URL: https://github.com/$GitHubUsername/$RepoName" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Prochaine etape: Deployer sur Railway" -ForegroundColor Yellow
    Write-Host "1. Va sur https://railway.app" -ForegroundColor White
    Write-Host "2. New Project > Deploy from GitHub" -ForegroundColor White
    Write-Host "3. Selectionne yango-platform" -ForegroundColor White
} else {
    Write-Host "Erreur lors du push vers GitHub" -ForegroundColor Red
}