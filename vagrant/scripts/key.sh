#!/bin/bash
if [ ! -f "/home/vagrant/.ssh/id_ed25519" ]; then
    ssh-keygen -t ed25519 -N "" -f /home/vagrant/.ssh/id_ed25519
fi
cp /home/vagrant/.ssh/id_ed25519.pub /vagrant/control.pub

cat <<SSHEOF > /home/vagrant/.ssh/config
Host *
  StrictHostKeyChecking no
  UserKnownHostsFile=/dev/null
SSHEOF

chown -R vagrant:vagrant /home/vagrant/.ssh/
