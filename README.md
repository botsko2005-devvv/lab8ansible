# Лабораторна робота №8. Автоматизація з Ansible

ІК-41, Боцко І.В.

Налаштування балансира nginx (lb01) та двох веб-серверів Apache (app01, app02)
за допомогою Ansible. Керуючий вузол: VM Vagrant (Ubuntu 24.04).
Керовані вузли: контейнери Docker.

## Запуск
1. `vagrant up && vagrant ssh`
2. Встановити Ansible та Docker у VM.
3. `bash scripts/setup_nodes.sh`
4. `ssh-keygen -t rsa`, потім для кожного вузла: `ssh-copy-id root@lb01` (так само app01, app02; пароль: root)
5. `cd ansiblework`
6. `ansible -m ping all`
7. `ansible-playbook playbooks/webserver.yml`
8. `ansible-playbook playbooks/loadbalancer.yml`
9. `for i in 1 2 3 4; do curl -s http://lb01; done` (відповіді чергуються: Server 1 / Server 2)
