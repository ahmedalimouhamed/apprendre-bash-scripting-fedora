#!/bin/bash
echo "EXERCICE 1 - AUDIT DE SECURITE"
echo "=============================="

echo "1. Fichiers SUID : "
find / -perm -4000 -type f 2>/dev/null

echo -e "\n2. Fichier modifiés dernière heure : "
find /entreprise -mmin -60 -type f 2>/dev/null

echo -e "\n3. Comptes sans mot de passe : "
sudo getent shadow | awk -F: '$2=="" {print $1}'

echo -e "\n4. Fichier accessibles en écriture à tous : "
find /entreprise -perm -o=w -type f 2>/dev/null

echo -e "\n5. Dernières connexions: "
last -10
