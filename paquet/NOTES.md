**Mises à jour depuis le panel**

- Nouvelle page Mises à jour : Celetrics cherche les nouvelles versions tout seul et les installe quand vous cliquez sur « Mettre à jour ».
- Avant : Celetrics se sauvegarde sur votre Proxmox Backup Server. Sans sauvegarde réussie, rien n'est installé.
- Pendant : le paquet est comparé à celui qui a été publié. Vos machines continuent de tourner.
- Après : tout est contrôlé. En cas de problème ou de coupure de courant, la version et les données d'avant sont remises.
- Aussi en ligne de commande : `sudo celetrics mise-a-jour`.

Mise à jour : `sudo apt install ./celetrics_0.5.0_amd64.deb`
