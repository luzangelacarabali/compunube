#!/bin/bash
set -e

echo "instalando lxd via snap"
sudo snap install lxd

echo "inicializando lxd con configuracion automatica"
sudo lxd init --auto

echo "creando contenedor ubuntu llamado websrv"
sudo lxc launch ubuntu:22.04 websrv

echo "esperando a que el contenedor tenga red"
sleep 15

echo "actualizando paquetes dentro del contenedor"
sudo lxc exec websrv -- apt-get update -y

echo "instalando nginx dentro del contenedor"
sudo lxc exec websrv -- apt-get install -y nginx

echo "copiando index.html personalizado al contenedor"
sudo lxc file push /vagrant/index.html websrv/var/www/html/index.html

echo "reiniciando nginx dentro del contenedor"
sudo lxc exec websrv -- systemctl restart nginx

echo "exponiendo el puerto 80 del contenedor en el puerto 8080 del host"
sudo lxc config device add websrv myport80 proxy listen=tcp:0.0.0.0:8080 connect=tcp:127.0.0.1:80
