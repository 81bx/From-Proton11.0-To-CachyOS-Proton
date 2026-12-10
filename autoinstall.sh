#!/bin/bash

cd ~/.local/share/Steam/steamapps/common/
cd 'Proton 11.0'
wget https://github.com/81bx/From-Proton11.0-To-CachyOS-Proton/releases/download/Release/CachyOS-Proton.zip
unzip CachyOS-Proton.zip
rm CachyOS-Proton.zip

"cat"<<EOF
Installing is done!
Now prompting to shutdown Steam
EOF

while true; do
  echo "Are you sure to shutdown Steam? (type yes to shutdown Steam or put blank to no"
  read -p "if you don't have a Steam running) " name
  [ -n "$name" ] && break
  echo "Request shutdown Steam quitted" && exit
done
echo "Alright!" && pkill steam
