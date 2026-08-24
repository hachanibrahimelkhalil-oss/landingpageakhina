# AURA — version corrigée

## Erreur « Failed to fetch »
Cette version ne bloque plus la commande quand Supabase n'est pas configuré.

Le bouton **إرسال الطلب** enregistre toujours la commande dans `localStorage`, donc le fonctionnement local est immédiat, même en ouvrant `index.html` directement.

La commande apparaît ensuite dans `dashboard.html` sur le même navigateur/appareil.

## Synchronisation entre téléphones
Pour faire apparaître les commandes sur un autre téléphone/ordinateur, configure ensuite Supabase dans `config.js` avec une URL HTTPS et une clé publique. La synchronisation cloud est alors utilisée en complément.

## Démarrage
Ouvrir `index.html`, faire une commande, puis ouvrir `dashboard.html`.

## Dashboard sans code pour l'utilisateur
Le fichier `dashboard.html` s'ouvre directement, sans login ni mot de passe. Les commandes locales sont affichées et peuvent être filtrées et changées de statut.
