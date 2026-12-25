#!/bin/sh
# Installe Celetrics sur Debian 13. À placer à côté du fichier .deb, puis : sudo sh installer.sh
# Ne partitionne aucun disque et ne change pas un Incus déjà configuré.
# Réseau privé des machines : RESEAU=10.10.20.1/24 pour en choisir un autre.
set -eu
RESEAU=${RESEAU:-10.10.10.1/24}
erreur() { echo "Erreur : $*" >&2; exit 1; }

[ "$(id -u)" = 0 ] || erreur "lancez ce script avec sudo"
. /etc/os-release
[ "$ID" = debian ] && [ "$VERSION_ID" = 13 ] || erreur "Debian 13 est nécessaire, ce système est $PRETTY_NAME"
[ "$(dpkg --print-architecture)" = amd64 ] || erreur "seule l'architecture amd64 est prise en charge"
cd "$(dirname "$0")"
set -- celetrics_*_amd64.deb
[ $# = 1 ] && [ -f "$1" ] || erreur "placez un seul fichier celetrics_VERSION_amd64.deb à côté de ce script"
paquet=$1
export DEBIAN_FRONTEND=noninteractive

if ! dpkg -s incus >/dev/null 2>&1; then
	echo "Installation d'Incus"
	apt-get update -q
	if ! apt-cache policy | grep -q trixie-backports; then
		cat >/etc/apt/sources.list.d/celetrics-backports.sources <<FIN
Types: deb
URIs: http://deb.debian.org/debian
Suites: trixie-backports
Components: main
Signed-By: /usr/share/keyrings/debian-archive-keyring.gpg
FIN
		apt-get update -q
	fi
	apt-get install -y -q -t trixie-backports incus qemu-system-x86 ovmf skopeo umoci btrfs-progs
fi

if ! incus storage show local >/dev/null 2>&1; then
	if command -v zpool >/dev/null && zpool list celetrics >/dev/null 2>&1; then
		echo "Stockage : pool ZFS celetrics"
		incus storage create local zfs source=celetrics/incus
	else
		libre=$(df --output=avail -BG /var/lib | tail -1 | tr -dc 0-9)
		taille=$((libre * 7 / 10))
		[ "$taille" -ge 10 ] || erreur "pas assez de place sur le disque"
		echo "Stockage : fichier de $taille Go sur le disque du système (pour un essai ; préférez ZFS en production)"
		incus storage create local btrfs size="${taille}GiB"
	fi
fi
if ! incus network show vmbr0 >/dev/null 2>&1; then
	echo "Réseau privé : $RESEAU"
	incus network create vmbr0 ipv4.address="$RESEAU" ipv4.nat=true ipv6.address=none
fi

apt-get install -y -q "./$paquet"
i=0
until celetrics capacite 2>/dev/null | grep -q Total; do
	i=$((i + 1))
	[ $i -lt 30 ] || erreur "les services ne répondent pas : journalctl -u celetrics -u celetrics-agent"
	sleep 1
done
echo
celetrics version
echo
# Échoue si un administrateur existe déjà : c'est alors une mise à jour, rien à installer.
celetrics installation 2>/dev/null || echo "Mise à jour faite. L'interface est sur le port 9443."
