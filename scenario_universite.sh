#!/bin/bash

echo "Scénario - UNIVERSITE"
echo "======================"

sudo groupadd etudiants
sudo groupadd professeurs
sudo groupadd administration

for i in {1..5}; do
	sudo useradd -m -c "Etudiant $i" -s /bin/bash -G etudiants etudiant$i
	echo "etudiant$i:passetud$i" | sudo chpasswd
done

sudo useradd -m -c "Prof. Dupont" -s /bin/bash -G professeurs,administration prof_dupont
sudo useradd -m -c "Prof. Martin" -s /bin/bash -G professeurs prof_martin

sudo mkdir -p /universite/{cours,examens,notes,recherche,public}
sudo mkdir -p /universite/cours/{informatique,mathematique,physique}

sudo chown prof_dupont:professeurs /universite/cours
sudo chmod 2750 /universite/cours

sudo chown root:administration /universite/examens
sudo chmod 750 /universite/examens

sudo chown root:administration /universite/notes
sudo chmod 640 /universite/notes

sudo chown prof_martin:professeurs /universite/recherche
sudo chmod 2775 /universite/recherche

echo "Scénario 2 configuré"
