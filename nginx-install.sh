#!/bin/bash

For Installing nginx
sudo apt-get update

sudo apt-get install nginx -y

sudo systemctl start nginx

sudo systemctl enable nginx

echo "<h1>Hello This is my first automation of nginx install</h1>" | sudo tee /var/www/html/index.html



