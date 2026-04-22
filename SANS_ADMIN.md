# 🛡️ Solutions Windows Defender SANS Droits Administrateur

## 🎯 Problème

Vous n'avez pas les droits administrateur donc vous ne pouvez pas cliquer sur "Exécuter quand même".

---

## ✅ Solution 1 : Utiliser PowerShell (RECOMMANDÉ)

### Étape 1 : Ouvrir PowerShell

```
Windows + R
Taper: powershell
Entrée
```

### Étape 2 : Débloquer l'EXE

```powershell
Unblock-File -Path "C:\chemin\vers\FusionMMECSV.exe"
```

**Remplacer le chemin par le vrai chemin du fichier**

### Étape 3 : Lancer l'EXE

```powershell
Start-Process "C:\chemin\vers\FusionMMECSV.exe"
```

**✅ L'application démarre sans avertissement !**

---

## ✅ Solution 2 : Propriétés du Fichier

### Étape 1 : Clic droit sur l'EXE

```
Clic droit sur FusionMMECSV.exe
→ Propriétés
```

### Étape 2 : Débloquer

```
Onglet "Général"
→ En bas : "Sécurité"
→ ☑ Débloquer
→ Appliquer
→ OK
```

### Étape 3 : Double-cliquer

```
Double-clic sur FusionMMECSV.exe
✅ Ça marche !
```

---

## ✅ Solution 3 : Télécharger depuis le ZIP

**Windows bloque moins les fichiers extraits d'un ZIP**

### Sur GitHub :

Au lieu de télécharger juste l'EXE, téléchargez :
```
FusionMMECSV-Portable.zip
```

Puis :
1. Extraire le ZIP
2. Double-cliquer sur l'EXE extrait
3. ✅ Moins de chances d'être bloqué

---

## ✅ Solution 4 : Utiliser un Dossier "Approuvé"

Certains dossiers sont moins surveillés par Windows Defender :

1. Créer un dossier dans : `C:\Users\VotreNom\AppData\Local\Programs\`
2. Y copier FusionMMECSV.exe
3. Lancer depuis là
4. ✅ Moins de restrictions

---

## ✅ Solution 5 : Demander à l'IT

Si rien ne fonctionne, demandez à votre service IT de :

1. Ajouter FusionMMECSV.exe dans la liste blanche de Windows Defender
2. Ou vous donner les droits temporairement pour l'exécuter une fois

Une fois lancé une première fois, Windows s'en souvient.

---

## 🎯 Récapitulatif Rapide

**Sans droits admin, dans l'ordre de préférence :**

1. **PowerShell** `Unblock-File` (le plus efficace)
2. **Propriétés** → Débloquer
3. **ZIP Portable** (moins suspect)
4. **Dossier AppData** (moins surveillé)
5. **Demander à l'IT** (dernier recours)

---

## 💡 Script PowerShell Automatique

Créez un fichier `launch.ps1` :

```powershell
# Débloquer et lancer FusionMMECSV
$exePath = "$PSScriptRoot\FusionMMECSV.exe"

# Débloquer
Unblock-File -Path $exePath

# Lancer
Start-Process $exePath
```

Puis :
1. Clic droit sur `launch.ps1`
2. Exécuter avec PowerShell
3. ✅ Ça lance l'EXE

---

**Ces solutions fonctionnent SANS droits administrateur !**
