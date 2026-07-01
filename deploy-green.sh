#!/bin/bash
# ------------------------------------------------------------------
# SCRIPT DE DÉPLOIEMENT - ENVIRONNEMENT GREEN (V2 APPLICATION)
# ------------------------------------------------------------------

# 1. Mise à jour du système et installation des paquets
dnf update -y
dnf install -y httpd git

# 2. Démarrage et activation d'Apache
systemctl enable httpd
systemctl start httpd

# 3. Nettoyage de l'espace temporaire et récupération du code V2
cd /tmp
rm -rf AMI-Niger
git clone https://github.com/boubacardjibrilla/AMI-Niger.git

# 4. Déploiement des fichiers du projet AMI_Project
rm -rf /var/www/html/*
cp -r /tmp/AMI-Niger/AMI_Project/* /var/www/html/

# 5. Configuration des permissions
chown -R apache:apache /var/www/html/
chmod -R 755 /var/www/html/

# 6. Redémarrage du serveur
systemctl restart httpd
