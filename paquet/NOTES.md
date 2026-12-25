**Sauvegardes sur Proxmox Backup Server**

- Nouvelle page Sauvegardes : donnez l'adresse du Proxmox Backup Server, connectez-vous une fois, choisissez le datastore. Celetrics crée ses accès et teste une vraie sauvegarde et une vraie restauration.
- Chaque nuit, toutes les machines puis Celetrics lui-même, sans arrêt. 7 jours, 4 semaines et 6 mois sont gardés.
- Restauration à côté, sous un autre nom, ou à la place de la machine.
- Tout est chiffré avant l'envoi. Téléchargez la clé de récupération et gardez-la hors du serveur.
- Un numéro de machine ou de société n'est plus jamais réutilisé.

Mise à jour : `sudo apt install ./celetrics_0.4.0_amd64.deb`
