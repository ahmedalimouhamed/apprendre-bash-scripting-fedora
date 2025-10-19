#!/bin/bash

echo "EXERCICE 2 - GESION DE CRISE"
echo "============================"

UTILISATEUR_SUPPRIME="alice"
NOUVEAU_PROPRIETAIRE="bob"

echo "Transfert de propriété des fichiers de $UTILISATEUR_SUPPRIMEE vers $NOUVEAU_PROPRIETAIRE"

FICHIERS_UTILISATEUR=$(find / -user $UTILISATEUR_SUPPRIME 2>/dev/null | head -20)

echo "Fichiers trouvés : "
echo "$FICHIERS_UTILISATEUR"

for fichier in $FICHIERS_UTILISATEUR; do
	if [ -e "$fichier" ]; then
		sudo chown $NOUVEAU_PROPRIETAIRE "$fichier"
		echo "Propriété changée : $fichier"
	fi
done

sudo usermod -L $UTILISATEUR_SUPPRIME
sudo chage -E0 $UTILISATEUR_SUPPRIME

echo "Compte $UTILISATEUR_SUPPRIME désactivé"
