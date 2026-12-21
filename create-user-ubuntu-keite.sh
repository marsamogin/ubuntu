#!/bin/bash
echo "Criar usuario keite e diretorio home"
useradd -m keite
echo "Incluir keite no grupo sudo"
usermod -aG sudo keite
echo "Criar pasta .ssh no /home/keite"
mkdir /home/keite/.ssh
echo "Criar arquivo de autorizacao de acesso no /home/keite/.ssh"
touch /home/keite/.ssh/authorized_keys
echo "Mudar proprietario do /home/keite"
chown -R keite:keite /home/keite/.ssh
echo "Mudar permissoes e propriedade dos diretorios e arquivos criados dentro do /home/keite"
chmod 700 /home/keite/.ssh
chmod 600 /home/keite/.ssh/authorized_keys
chown -R keite:keite /home/keite
echo "Definir a SHELL do usuario"
sudo chsh -s /bin/bash keite
echo "Criar senha padrao para keite"
passwd keite
