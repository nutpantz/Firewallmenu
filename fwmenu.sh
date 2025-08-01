#!/bin/bash
# Purpose: Demonstrate usage of select and case with toggleable flags to indicate choices
# 2013-05-10 - Dennis Williamson
var="   " #setting var variable
var2="you have not checked status, so check status"
echo "$var" #displaying var variable on terminal

choice () {
    local choice=$1
    if [[ ${opts[choice]} ]] # toggle
    then
        opts[choice]=
    else
        opts[choice]=+
    fi
}

PS3='Please enter your choice: '

while :
do
    clear
    echo "$var"
    echo "$var2"
    options=("firewallup ${opts[1]}" "firewallreset ${opts[2]}" "firewallstat ${opts[3]}" "firewalldisable ${opts[4]}" "Done")
    select opt in "${options[@]}"
    do
        case $opt in
            "firewallup ${opts[1]}")
                choice 1
                echo "firewall going up"
sudo ufw --force reset
#sudo ufw allow out on tun0 from any to any  pia is seperate
#
echo "deny all in-out"
sudo ufw default deny incoming
sudo ufw default deny outgoing
#ssh
echo "ssh in"
sudo ufw allow from 192.168.0.0/24 to any port 22
sudo ufw allow from 192.168.2.0/24 to any port 22
sudo ufw allow from 192.168.1.0/24 to any port 22
#vnc
echo "vnc in"
sudo ufw allow from 192.168.0.0/24 to any port 5900
sudo ufw allow from 192.168.2.0/24 to any port 5900
sudo ufw allow from 192.168.0.0/24 to any port 5901
sudo ufw allow from 192.168.2.0/24 to any port 5901
sudo ufw allow from 192.168.1.0/24 to any port 5900
sudo ufw allow from 192.168.1.0/24 to any port 5901

#radicale  http://dlcdnet.asus.com/pub/ASUS/LiveUpdate/Release/Wireless/Discovery.zip
echo "radicale in"
sudo ufw allow from 192.168.0.0/24 to any port 5232 
sudo ufw allow from 192.168.1.0/24 to any port 5232
#radicle
#sudo ufw allow from 192.168.0.0/24 to any port 5232
#sudo ufw allow from 192.168.2.0/24 to any port 5232
#webdav
echo "webdav in"
sudo ufw allow from 192.168.0.0/24 to any port 8585
sudo ufw allow from 192.168.1.0/24 to any port 8585
#qbit
echo "qbit in"
sudo ufw allow from 192.168.0.0/24 to any port 8080
sudo ufw allow from 192.168.1.0/24 to any port 8080
#
echo "dns in"
sudo ufw allow dns
#
#tun0
echo "tun0"
sudo ufw allow out on tun0 from any to any

echo "turning it all on"
sudo ufw enable
var="firewall on pirate ready"
echo; read -rsn1 -p "Press any key to continue . . ."
######################################
                break
                ;;
            "firewallreset ${opts[2]}")
                choice 2
                sudo ufw --force reset
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw enable
var="firewall reset to default"
echo " firewall reset"
echo; read -rsn1 -p "Press any key to continue . . ."
#############################################
                break
                ;;
            "firewallstat ${opts[3]}")
                choice 3
                sudo ufw status
                echo; read -rsn1 -p "Press any key to continue . . ."
                var2="firewall status checked"
                break
                ;;
            "firewalldisable ${opts[4]}")
                choice 4
                sudo ufw disable
                echo; read -rsn1 -p "Press any key to continue . . ."
                var="firewall disabled"
                break
                ;;
            "Option 5 ${opts[5]}")
                choice 5
                echo "its number 5"
                break
                ;;
            "Done")
                break 2
                ;;
            *) printf '%s\n' 'invalid option';;
        esac
    done
done

printf '%s\n' 'Options chosen:'
for opt in "${!opts[@]}"
do
    if [[ ${opts[opt]} ]]
    then
        printf '%s\n' "Option $opt"
    fi
done
