**Correction de la liaison avec Proxmox Backup Server**

- « missing permissions 'Datastore.Backup' » à la fin de la liaison : certaines versions de Proxmox Backup Server mettent quelques secondes à reconnaître un accès tout juste créé. Celetrics attend maintenant qu'il soit reconnu.
- La recherche du serveur, à la première étape, pouvait bloquer l'interface d'un Proxmox Backup Server 4.0.6 jusqu'au redémarrage de son service. Corrigé.
- Relier de nouveau fonctionne aussi après une sauvegarde coupée en cours de route.
- Message plus clair quand le Proxmox Backup Server coupe pendant une sauvegarde.

Mise à jour : `sudo apt install ./celetrics_0.4.1_amd64.deb`
