#!/bin/bash
##########################################
##########################################
#echo "Configurar acesso usuario ludgero"
#./create-user-ubuntu-ludgero.sh
##########################################
echo "Configurar acesso usuario marcio"
./create-user-ubuntu-marcio.sh
##########################################
echo "Configurar acesso usuario keite"
./create-user-ubuntu-keite.sh
##########################################
#echo "Configurar acesso usuario otoniel"
#./create-user-ubuntu-otoniel.sh
##########################################
echo "Configurar acesso usuario danfeijo"
./create-user-ubuntu-danfeijo.sh
##########################################
echo "Configurar acesso usuario dti"
./create-user-ubuntu-dti.sh
##########################################
./config-ubuntu.sh
