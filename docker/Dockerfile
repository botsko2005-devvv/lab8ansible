# Базовий образ: чиста Ubuntu 22.04
FROM ubuntu:22.04

# Вимикає інтерактивні запитання під час встановлення пакетів (інакше збірка зависне)
ENV DEBIAN_FRONTEND=noninteractive

# Оновлює список пакетів і встановлює:
#  - openssh-server: SSH-сервер, щоб Ansible міг підключатися до вузла
#  - python3: Ansible запускає свої модулі на вузлі через Python
#  - sudo: потрібен для become: true у playbook
# mkdir створює папку, яку sshd потребує для роботи
RUN apt-get update && apt-get install -y openssh-server python3 sudo \
    && mkdir -p /var/run/sshd

# Задає root пароль "root", щоб один раз скопіювати SSH-ключ (ssh-copy-id)
# sed змінює налаштування sshd: дозволяє вхід під root (PermitRootLogin yes)
RUN echo 'root:root' | chpasswd \
    && sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config

# Документує, що контейнер слухає SSH-порт 22
EXPOSE 22

# Запускає SSH-сервер на передньому плані (-D), щоб контейнер не завершувався
CMD ["/usr/sbin/sshd", "-D"]
