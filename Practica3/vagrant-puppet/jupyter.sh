#!/bin/bash
echo "actualizando paquetes"
sudo apt-get update -y

echo "instalando python3 y pip"
sudo apt-get install -y python3 python3-pip

echo "instalando jupyter"
sudo pip3 install jupyter

echo "generando configuracion de jupyter"
su - vagrant -c "jupyter notebook --generate-config"

echo "configurando jupyter para aceptar conexiones externas sin token"
cat <<EOF >> /home/vagrant/.jupyter/jupyter_notebook_config.py
c.NotebookApp.ip = '0.0.0.0'
c.NotebookApp.open_browser = False
c.NotebookApp.port = 8888
c.NotebookApp.token = ''
c.NotebookApp.password = ''
EOF

echo "arrancando jupyter en segundo plano"
su - vagrant -c "nohup jupyter notebook --no-browser > /home/vagrant/jupyter.log 2>&1 &"
