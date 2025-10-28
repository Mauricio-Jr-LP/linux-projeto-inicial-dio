#!/bin/bash

echo "Iniciando Infra..."

echo "Criando Grupos..."
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC
echo "Grupos Criados"

echo "Criando Diretorios..."
mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec
echo "Diretorios Criados"

echo "Definindo permissões dos diretorios..."
chmod 777 /publico

chown root:GRP_ADM /adm
chmod 770 /adm

chown root:GRP_SEC /sec
chmod 770 /sec
echo "Permissões Cadastradas"

echo "Criando usuarios..."
useradd mau -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_ADM
useradd linne -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_VEN
useradd anya -m -s /bin/bash -p $(openssl passwd -1 Senha123) -G GRP_SEC
echo "Usuário criados"

echo "Fim Infra"
