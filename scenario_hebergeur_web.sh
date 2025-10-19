#!/bin/bash
echo "SCENARIO HEBERGEUR WEB"
echo "======================"

sudo groupadd client_web
for i in {1..3}; do
	sudo useradd -m -c "Client Web $i" -s /bin/bash -G client_web client$i
	echo "client$i:webpass$i" | sudo chpasswd

	sudo mkdir -p /var/www/client$i/{www,logs,backup,data}
	sudo mkdir -p /var/www/client$i/www/{html,cgi-bin,uploads}
	
	sudo chown -R client$i:client_web /var/www/client$i
	sudo chmod 755 /var/www/client$i
	sudo chmod 750 /var/www/client$i/www/cgi-bin
	sudo chmod 777 /var/www/client$i/www/uploads

	sudo dd if=/dev/zero of=/var/www/client$i/quota.img bs=1M count=100
	sudo mkfs.ext4 /var/www/client$i/quota.img
done

sudo useradd -m -c "Admin Web" -s /bin/bash admin_web
sudo usermod -aG client_web admin_web

echo "Scénarion3 cinfiguré !"
