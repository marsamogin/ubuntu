#!/bin/bash
echo "Desativar o Firewall:"
sudo systemctl disable ufw && sudo systemctl stop ufw
echo "Atualizar os repositórios e pacotes:"
sudo apt update -y && sudo apt upgrade -y
echo "Instalar os pacotes que mais usamos:"
sudo apt install mailutils build-essential rsync bind9-utils cmake automake net-tools postfix s-nail zip chrony lynx lsof -y
echo "Baixar os scripts usados por nos do Github:"
git clone https://github.com/marsamogin/linux
echo "Copiar arquivos prontos de config. para destino"
mv -f ./linux/chrony.conf /etc
mv -f ./linux/*.sh .
mv -f /root/shell/ubuntu/main.cf-ubuntu /etc/postfix/main.cf
echo "Definir o nome do host no arquivo do Postfix"
sed -i "s/trocar/$(hostname)/g" /etc/postfix/main.cf
echo "Habilitar os servicos postfix da maquina"
systemctl enable postfix
echo "Ajustar a configuracao do sshd_config"
sed -i "s/#PubkeyAuthentication no/PubkeyAuthentication yes/g" /etc/ssh/sshd_config
sed -i "s/#PasswordAuthentication yes/PasswordAuthentication no/g" /etc/ssh/sshd_config
echo "ssh_pwauth: false" | sudo tee /etc/cloud/cloud.cfg.d/99-disable-ssh-pwauth.cfg
sudo sed -i 's/PasswordAuthentication yes/PasswordAuthentication no/g' /etc/ssh/sshd_config.d/*.conf
grep -q "Match Address 143.106.103.39" /etc/ssh/sshd_config || sudo sed -i '$a\
\
# Libera senha apenas para o IP do servidor Ansible\
Match Address 143.106.103.39\
    PasswordAuthentication yes' /etc/ssh/sshd_config
echo "Fim do script"
