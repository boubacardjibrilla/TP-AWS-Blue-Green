#!/bin/bash
# ------------------------------------------------------------------
# SCRIPT DE DÉPLOIEMENT - ENVIRONNEMENT BLUE (V1 APPLICATION)
# ------------------------------------------------------------------

# 1. Mise à jour du système et installation des paquets
dnf update -y
dnf install -y httpd git

# 2. Démarrage et activation d'Apache
systemctl enable httpd
systemctl start httpd

# 3. Nettoyage de l'espace temporaire et récupération du code V1
cd /tmp
rm -rf aws-site_Tp
git clone https://github.com/boubacardjibrilla/aws-site_Tp.git

# 4. Déploiement des fichiers dans le répertoire web
rm -rf /var/www/html/*
cp -r /tmp/aws-site_Tp/* /var/www/html/

# 5. Configuration des permissions (Sécurité et accès Apache)
chown -R apache:apache /var/www/html/
chmod -R 755 /var/www/html/

# 6. Redémarrage du serveur pour appliquer les changements
systemctl restart httpd
