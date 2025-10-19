echo "-------Migration de projet-------"
echo "================================="

PROJET_SOURCE="/entreprise/projects/frontend"
PROJET_DESTINATION="/backup/migration/frontend_$(date +%Ym%d)"

echo "1. Création de l'archive..."
sudo mkdir -p /backup/migration
sudo tar -czf "$PROJET_DESTINATION.tar.gz" -C $(dirname $PROJET_SOURCE) $(basename $PROJET_SOURCE)

echo "2. Vérification de l'intégrité..."
sudo tar -tzf "$PROJET_DESTINATION.tar.gz" > /dev/null

if [ $? -eq 0 ]; then
	echo "Archive valide"
else
	echo "Archive corrompue"
	exit 1
fi

echo "3. Extraction de test..."
sudo tar -xzf "$PROJET_DESTINATION.tar.gz" -C /tmp


echo "4. Audit des prmissions:"
sudo find /tmp/$(basename $PROJET_SOURCE) -printf "%m %u %g %p\n" | head -10

echo "Migration préparée : $PROJET_DESTINATION.tar.gz"
