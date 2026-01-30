#!/bin/bash


sudo apt-get update
sudo apt-get upgrade -y
sudo apt-get install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx 


echo "System has been updated and NGINX has been installed"
