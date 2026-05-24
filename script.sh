#!/bin/bash
apt-get update
apt-get install nginx -y
echo "Hi Raahul Sharma" >/var/www/html/index.nginx-debian.html
