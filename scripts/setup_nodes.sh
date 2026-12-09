#!/bin/bash
# Скрипт готує керовані вузли: мережу, образ, три контейнери та імена в /etc/hosts
# Запускати з кореня репозиторію (де лежить папка docker/): bash scripts/setup_nodes.sh

# Створює окрему Docker-мережу, в якій контейнери бачать один одного
docker network create ansible-net

# Збирає образ ansible-node:22.04 з Dockerfile, що лежить у папці docker/
docker build -t ansible-node:22.04 docker/

# Запускає три контейнери з цього образу: lb01, app01, app02
# -d: у фоновому режимі, --name: ім'я контейнера, --hostname: ім'я всередині контейнера,
# --network: підключити до мережі ansible-net
for h in lb01 app01 app02; do
  docker run -d --name $h --hostname $h --network ansible-net ansible-node:22.04
done

# Додає кожен контейнер у /etc/hosts, щоб керуючий вузол звертався до них за іменами
for h in lb01 app01 app02; do
  # Дізнається IP-адресу контейнера, яку Docker видав у мережі ansible-net
  ip=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' $h)
  # Дописує рядок "IP ім'я" в кінець /etc/hosts (tee -a додає, а не перезаписує; sudo потрібен для прав)
  echo "$ip $h" | sudo tee -a /etc/hosts
done
