#!/bin/bash

#git
git add *
git commit -am 'update'
git push

#regenera rss
bash genera-rss.sh > rss.xml

#desplega la web al servidor
# -h  human readable format
# -P  mostra progrés
# -vv incrementa verbositat
# -r  actua recursivament
rsync --rsync-path="sudo rsync" -hPvvr . debian@51.91.250.220:/var/www/html/lluis
