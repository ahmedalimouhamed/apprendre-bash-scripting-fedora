#!/bin/bash

echo "=== AUDIT DES UTILISATEURS ET GROUPES ==="
echo -e "\nUtilisateurs connectés : "
w

echo -e "\n Liste des utilisateurs : "
cut -d: -f1 /etc/passwd

echo -e "\n Groupe système:"
getent group | cut -d: -f1 | sort

echo -e "\nUtilisateurs avec accès sudo : "
getent group wheel sudo | cut -d: -f4

echo -e "\nInformations détaillées : "
echo "UID 0 (root): $(getent passwd 0)"
echo "GID 0 (root): $(getent group 0)"
