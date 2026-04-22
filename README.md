# Fusion MME CSV

Application pour fusionner des fichiers MME et ajouter des voies CSV.

## 🚀 Télécharger

1. Aller dans **Actions**
2. Cliquer sur le dernier workflow vert ✅
3. Télécharger **FusionMMECSV-Portable** (recommandé)
4. Extraire le ZIP
5. Voir ci-dessous pour lancer

## 🛡️ Lancer SANS Droits Administrateur

### Méthode 1 : Script PowerShell (Recommandé)

```powershell
1. Télécharger launch.ps1 (dans ce repository)
2. Le placer dans le même dossier que FusionMMECSV.exe
3. Clic droit sur launch.ps1 → Exécuter avec PowerShell
```

### Méthode 2 : Débloquer Manuellement

```
1. Clic droit sur FusionMMECSV.exe
2. Propriétés → Onglet Général
3. En bas : ☑ Débloquer
4. Appliquer → OK
5. Double-clic sur l'EXE
```

### Méthode 3 : PowerShell Direct

```powershell
Unblock-File -Path ".\FusionMMECSV.exe"
Start-Process ".\FusionMMECSV.exe"
```

📖 **Guide complet : [SANS_ADMIN.md](SANS_ADMIN.md)**

## 📋 Fonctionnalités

- **Ajout de Voie MME/CSV** : Ajouter des voies CSV
- **Fusion de MME** : Fusionner plusieurs fichiers MME
- Conservation de l'arborescence
- Interface web automatique

## 👤 Auteur

Made by R.Pichard
