#!/bin/bash
# Run on a Linux VM (Ubuntu/Debian, or WSL Ubuntu), never on a live server.
# Run from inside the configure-apache-server folder.

sudo apt update                              # refresh package list
sudo apt install -y apache2                  # install Apache
sudo systemctl start apache2                 # start the service (WSL: sudo service apache2 start)
systemctl status apache2 --no-pager          # check it is active (running)

sudo cp site1/index.html /var/www/html/index.html   # serve my own page
curl localhost                                       # shows my page

sudo mkdir -p /var/www/site2                         # folder for second site
sudo cp site2/index.html /var/www/site2/index.html
sudo cp site2.conf /etc/apache2/sites-available/site2.conf   # virtual host file
sudo a2ensite site2.conf                             # enable the virtual host
echo "127.0.0.1 site2.local" | sudo tee -a /etc/hosts        # point the name to this machine

sudo apache2ctl configtest                           # should say Syntax OK
sudo systemctl reload apache2                        # apply changes (WSL: sudo service apache2 reload)
curl http://site2.local                              # shows the second site
